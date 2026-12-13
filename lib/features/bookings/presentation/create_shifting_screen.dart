import 'package:customer_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../catalog/data/catalog_repository.dart';
import '../../home/bloc/customer_cubits.dart';
import '../data/customer_bookings_repository.dart';
import 'widgets/coupon_input_row.dart';
import 'widgets/fare_summary_card.dart';

class CreateShiftingScreen extends StatefulWidget {
  const CreateShiftingScreen({super.key, this.initialType = 'HOME_SHIFTING'});

  final String initialType;

  @override
  State<CreateShiftingScreen> createState() => _CreateShiftingScreenState();
}

class _CreateShiftingScreenState extends State<CreateShiftingScreen> {
  late String _bookingType;
  String? _cityId;
  String? _categoryId;
  String? _pickupAddressId;
  String? _dropAddressId;
  String? _vehicleTypeId;

  DateTime _scheduledAt = DateTime.now().add(const Duration(days: 1));
  final _distanceCtrl = TextEditingController(text: '10');
  final _couponCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();

  int _pickupFloor = 0;
  bool _pickupHasElevator = false;
  int _dropFloor = 0;
  bool _dropHasElevator = false;
  int _helpersCount = 2;

  final Map<String, ({int qty, bool packing, bool dismantling})> _inventorySelection = {};

  List<VehicleTypeModel> _vehicles = const [];
  List<InventoryCategoryModel> _inventoryCats = const [];
  bool _loadingCatalog = true;
  Object? _catalogError;
  FareEstimateModel? _estimate;
  bool _estimating = false;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _bookingType =
        widget.initialType == 'OFFICE_SHIFTING' ? 'OFFICE_SHIFTING' : 'HOME_SHIFTING';
    Future.microtask(_bootstrap);
  }

  Future<void> _bootstrap() async {
    setState(() {
      _loadingCatalog = true;
      _catalogError = null;
    });
    try {
      final homeCubit = context.read<HomeCatalogCubit>();
      if (homeCubit.state.cities.isEmpty) {
        await homeCubit.loadAll();
      }
      if (!mounted) return;
      final catalogRepo = context.read<CatalogRepository>();
      final results = await Future.wait([
        catalogRepo.getVehicleTypes(),
        catalogRepo.getShiftingInventory(),
      ]);
      if (!mounted) return;

      final st = homeCubit.state;
      _cityId ??=
          st.selectedCityId ?? (st.cities.isNotEmpty ? st.cities.first.id : null);
      if (_pickupAddressId == null && st.addresses.isNotEmpty) {
        _pickupAddressId =
            (st.addresses.where((a) => a.isDefault).firstOrNull ?? st.addresses.first)
                .id;
      }
      if (_dropAddressId == null && st.addresses.length >= 2) {
        _dropAddressId = st.addresses[1].id;
      } else if (_dropAddressId == null && st.addresses.isNotEmpty) {
        _dropAddressId = st.addresses.first.id;
      }

      final vehs = results[0] as List<VehicleTypeModel>;
      final inv = results[1] as List<InventoryCategoryModel>;
      _vehicleTypeId ??= vehs.isNotEmpty ? vehs.first.id : null;
      final selectedVehicle = vehs.where((v) => v.id == _vehicleTypeId).firstOrNull;
      if (_categoryId == null) {
        _categoryId = selectedVehicle?.serviceCategoryId ??
            (st.categories.isNotEmpty
                ? (st.categories
                            .where((cat) => cat.categoryCode.contains('SHIFT'))
                            .firstOrNull ??
                        st.categories.first)
                    .id
                : null);
      }

      setState(() {
        _vehicles = vehs;
        _inventoryCats = inv;
        _loadingCatalog = false;
      });
    } catch (e) {
      if (mounted) {
        setState(() {
          _catalogError = e;
          _loadingCatalog = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _distanceCtrl.dispose();
    _couponCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> _buildInventoryPayload() {
    return _inventorySelection.entries
        .where((e) => e.value.qty > 0)
        .map((e) => {
              'inventoryItemId': e.key,
              'quantity': e.value.qty,
              'needsPacking': e.value.packing,
              'needsDismantling': e.value.dismantling,
            })
        .toList();
  }

  Future<void> _estimateFare() async {
    if (_cityId == null || _categoryId == null) return;
    final dist = double.tryParse(_distanceCtrl.text.trim()) ?? 5;
    setState(() => _estimating = true);
    try {
      final est = await context.read<CatalogRepository>().estimateFare(
            bookingType: _bookingType,
            cityId: _cityId!,
            serviceCategoryId: _categoryId!,
            vehicleTypeId: _vehicleTypeId,
            distanceKm: dist,
            inventoryItems: _buildInventoryPayload(),
            helpersCount: _helpersCount,
            pickupFloor: _pickupFloor,
            dropFloor: _dropFloor,
            pickupHasElevator: _pickupHasElevator,
            dropHasElevator: _dropHasElevator,
            couponCode: _couponCtrl.text,
          );
      if (mounted) setState(() => _estimate = est);
    } catch (e) {
      if (mounted) AppFeedback.showError(context, e);
    } finally {
      if (mounted) setState(() => _estimating = false);
    }
  }

  Future<void> _submit() async {
    if (_submitting) return;
    if (_cityId == null ||
        _categoryId == null ||
        _pickupAddressId == null ||
        _dropAddressId == null ||
        _vehicleTypeId == null) {
      AppFeedback.showInfo(
        context,
        'Select city, pickup & drop addresses, and a shifting vehicle type.',
      );
      return;
    }

    final dist = double.tryParse(_distanceCtrl.text.trim()) ?? 5;
    setState(() => _submitting = true);
    try {
      final booking =
          await context.read<CustomerBookingsRepository>().createShiftingBooking(
                bookingType: _bookingType,
                serviceCategoryId: _categoryId!,
                cityId: _cityId!,
                scheduledAt: _scheduledAt,
                pickupAddressId: _pickupAddressId!,
                dropAddressId: _dropAddressId!,
                vehicleTypeId: _vehicleTypeId!,
                distanceKm: dist,
                inventoryItems: _buildInventoryPayload(),
                laborDetails: {
                  'pickupFloor': _pickupFloor,
                  'pickupHasElevator': _pickupHasElevator,
                  'dropFloor': _dropFloor,
                  'dropHasElevator': _dropHasElevator,
                  'helpersCountRequested': _helpersCount,
                },
                specialInstructions: _notesCtrl.text,
                couponCode: _couponCtrl.text,
              );
      if (!mounted) return;
      context.read<BookingsListCubit>().load(page: 1);
      context.read<HomeCatalogCubit>().loadAll();
      AppFeedback.showSuccess(
        context,
        'Shifting booking ${booking.bookingNumber} created!',
      );
      context.go('/bookings/${booking.id}/pay');
    } catch (e) {
      if (mounted) AppFeedback.showError(context, e);
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final homeState = context.watch<HomeCatalogCubit>().state;
    final cities = homeState.cities;
    final addresses = homeState.addresses;

    return Scaffold(
      appBar: AppBar(
        leading: AppBackButton(fallbackRouteCallback: () => context.go('/home')),
        title: const Text('Schedule Shifting'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(
                    value: 'HOME_SHIFTING',
                    icon: Icon(Icons.home_outlined, size: 17),
                    label: Text('Home Shifting'),
                  ),
                  ButtonSegment(
                    value: 'OFFICE_SHIFTING',
                    icon: Icon(Icons.business_outlined, size: 17),
                    label: Text('Office Shifting'),
                  ),
                ],
                selected: {_bookingType},
                onSelectionChanged: (s) => setState(() {
                  _bookingType = s.first;
                  _estimate = null;
                }),
              ),
              const SizedBox(height: AppSpacing.md),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionHeader(
                      title: 'Route & Vehicle',
                      icon: Icons.local_shipping_outlined,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    if (cities.isNotEmpty)
                      DropdownButtonFormField<String>(
                        key: ValueKey('sh-city-${_cityId ?? ''}'),
                        initialValue: cities.any((ct) => ct.id == _cityId)
                            ? _cityId
                            : null,
                        decoration: const InputDecoration(
                          labelText: 'City',
                          prefixIcon: Icon(Icons.location_city_rounded, size: 20),
                        ),
                        items: cities
                            .map((ct) => DropdownMenuItem(
                                  value: ct.id,
                                  child: Text(ct.cityName),
                                ))
                            .toList(),
                        onChanged: (v) => setState(() {
                          _cityId = v;
                          _estimate = null;
                        }),
                      ),
                    const SizedBox(height: AppSpacing.sm),
                    if (addresses.isNotEmpty) ...[
                      DropdownButtonFormField<String>(
                        key: ValueKey('sh-pick-${_pickupAddressId ?? ''}'),
                        initialValue: addresses.any((a) => a.id == _pickupAddressId)
                            ? _pickupAddressId
                            : null,
                        decoration: const InputDecoration(
                          labelText: 'Pickup Address',
                          prefixIcon: Icon(Icons.my_location_rounded, size: 20),
                        ),
                        items: addresses
                            .map((a) => DropdownMenuItem(
                                  value: a.id,
                                  child: Text('${a.addressType}: ${a.addressLine1}'),
                                ))
                            .toList(),
                        onChanged: (v) => setState(() => _pickupAddressId = v),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      DropdownButtonFormField<String>(
                        key: ValueKey('sh-drop-${_dropAddressId ?? ''}'),
                        initialValue: addresses.any((a) => a.id == _dropAddressId)
                            ? _dropAddressId
                            : null,
                        decoration: const InputDecoration(
                          labelText: 'Drop Address',
                          prefixIcon: Icon(Icons.flag_outlined, size: 20),
                        ),
                        items: addresses
                            .map((a) => DropdownMenuItem(
                                  value: a.id,
                                  child: Text('${a.addressType}: ${a.addressLine1}'),
                                ))
                            .toList(),
                        onChanged: (v) => setState(() => _dropAddressId = v),
                      ),
                    ] else
                      AppButton(
                        label: 'Add Pickup & Drop Address',
                        icon: Icons.add_location_alt_outlined,
                        variant: AppButtonVariant.secondary,
                        onPressed: () async {
                          await context.push('/addresses');
                          if (context.mounted) {
                            await _bootstrap();
                          }
                        },
                      ),
                    const SizedBox(height: AppSpacing.sm),
                    AppTextField(
                      controller: _distanceCtrl,
                      label: 'Estimated Distance (km)',
                      prefixIcon: Icons.route_outlined,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      onChanged: (_) => _estimate = null,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    if (_vehicles.isNotEmpty)
                      DropdownButtonFormField<String>(
                        key: ValueKey('sh-veh-${_vehicleTypeId ?? ''}'),
                        initialValue: _vehicles.any((v) => v.id == _vehicleTypeId)
                            ? _vehicleTypeId
                            : null,
                        decoration: const InputDecoration(
                          labelText: 'Vehicle Type',
                          prefixIcon: Icon(Icons.fire_truck_outlined, size: 20),
                        ),
                        items: _vehicles
                            .map((v) => DropdownMenuItem(
                                  value: v.id,
                                  child: Text(
                                    '${v.typeName} (${v.capacityKg.toStringAsFixed(0)} kg • ${AppFormatters.currency(v.baseFare)} base)',
                                  ),
                                ))
                            .toList(),
                        onChanged: (v) => setState(() {
                          _vehicleTypeId = v;
                          final selectedVehicle =
                              _vehicles.where((vt) => vt.id == v).firstOrNull;
                          if (selectedVehicle != null) {
                            _categoryId = selectedVehicle.serviceCategoryId;
                          }
                          _estimate = null;
                        }),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SectionHeader(
                      title: 'Floor & Helper Requirements',
                      icon: Icons.groups_2_outlined,
                      iconColor: c.secondary,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    _CounterRow(
                      label: 'Helpers Needed',
                      value: _helpersCount,
                      min: 0,
                      max: 20,
                      onChanged: (v) => setState(() {
                        _helpersCount = v;
                        _estimate = null;
                      }),
                    ),
                    _CounterRow(
                      label: 'Pickup Floor',
                      value: _pickupFloor,
                      min: 0,
                      max: 50,
                      onChanged: (v) => setState(() {
                        _pickupFloor = v;
                        _estimate = null;
                      }),
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Elevator available at Pickup'),
                      value: _pickupHasElevator,
                      onChanged: (v) => setState(() {
                        _pickupHasElevator = v;
                        _estimate = null;
                      }),
                    ),
                    _CounterRow(
                      label: 'Drop Floor',
                      value: _dropFloor,
                      min: 0,
                      max: 50,
                      onChanged: (v) => setState(() {
                        _dropFloor = v;
                        _estimate = null;
                      }),
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Elevator available at Drop'),
                      value: _dropHasElevator,
                      onChanged: (v) => setState(() {
                        _dropHasElevator = v;
                        _estimate = null;
                      }),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionHeader(
                      title: 'Inventory Checklist',
                      icon: Icons.inventory_2_outlined,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    if (_loadingCatalog)
                      const LoadingShimmerList(itemCount: 2, itemHeight: 60)
                    else if (_catalogError != null)
                      ErrorRetryView(error: _catalogError!, onRetry: _bootstrap)
                    else
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: _inventoryCats.map((cat) {
                          return ExpansionTile(
                            tilePadding: EdgeInsets.zero,
                            title: Text(cat.categoryName),
                            children: cat.items.map((item) {
                              final sel = _inventorySelection[item.id] ??
                                  (qty: 0, packing: true, dismantling: false);
                              return ListTile(
                                contentPadding: EdgeInsets.zero,
                                title: Text(item.itemName),
                                subtitle: Text(
                                  '${item.estimatedVolumeCuft} cuft â€¢ Packing ${AppFormatters.currency(item.basePackingCharge)}',
                                ),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      onPressed: sel.qty > 0
                                          ? () => setState(() {
                                                _inventorySelection[item.id] = (
                                                  qty: sel.qty - 1,
                                                  packing: sel.packing,
                                                  dismantling: sel.dismantling,
                                                );
                                                _estimate = null;
                                              })
                                          : null,
                                      icon: const Icon(Icons.remove_circle_outline),
                                    ),
                                    Text('${sel.qty}'),
                                    IconButton(
                                      onPressed: () => setState(() {
                                        _inventorySelection[item.id] = (
                                          qty: sel.qty + 1,
                                          packing: sel.packing,
                                          dismantling: sel.dismantling,
                                        );
                                        _estimate = null;
                                      }),
                                      icon: Icon(
                                        Icons.add_circle_outline,
                                        color: c.primary,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                          );
                        }).toList(),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppCard(
                child: Column(
                  children: [
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.event_outlined, color: c.primary),
                      title: const Text('Move Date & Time'),
                      subtitle: Text(
                        AppFormatters.dateTime(_scheduledAt.toIso8601String()),
                      ),
                      trailing: TextButton(
                        onPressed: () async {
                          final now = DateTime.now();
                          final d = await showDatePicker(
                            context: context,
                            firstDate: now,
                            lastDate: now.add(const Duration(days: 90)),
                            initialDate: _scheduledAt,
                          );
                          if (d != null && context.mounted) {
                            final t = await showTimePicker(
                              context: context,
                              initialTime: TimeOfDay.fromDateTime(_scheduledAt),
                            );
                            if (t != null && mounted) {
                              setState(() {
                                _scheduledAt = DateTime(
                                  d.year,
                                  d.month,
                                  d.day,
                                  t.hour,
                                  t.minute,
                                );
                              });
                            }
                          }
                        },
                        child: const Text('Change'),
                      ),
                    ),
                    CouponInputRow(
                      controller: _couponCtrl,
                      label: 'Promo Coupon (Optional)',
                      estimateLabel: 'Get Estimate',
                      estimating: _estimating,
                      onEstimate: _estimateFare,
                      resolveOrderAmount: () {
                        if (_estimate != null) {
                          return _estimate!.totalFare +
                              _estimate!.discountAmount -
                              _estimate!.taxesAndFees;
                        }
                        final vt =
                            _vehicles.where((v) => v.id == _vehicleTypeId).firstOrNull;
                        final dist = double.tryParse(_distanceCtrl.text.trim()) ?? 5;
                        return vt != null ? vt.baseFare + (vt.perKmRate * dist) : 1000;
                      },
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    AppTextField(
                      controller: _notesCtrl,
                      label: 'Instructions for Movers (Optional)',
                      maxLines: 2,
                    ),
                  ],
                ),
              ),
              if (_estimate != null) ...[
                const SizedBox(height: AppSpacing.md),
                FareSummaryCard.fromEstimate(_estimate!),
              ],
              const SizedBox(height: AppSpacing.lg),
              AppButton(
                label: _estimate != null
                    ? 'Confirm Shifting (${AppFormatters.currency(_estimate!.totalFare)})'
                    : 'Confirm Shifting Booking',
                icon: Icons.check_circle_outline_rounded,
                isLoading: _submitting,
                onPressed: _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CounterRow extends StatelessWidget {
  const _CounterRow({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
  });

  final String label;
  final int value;
  final int min;
  final int max;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label),
        Row(
          children: [
            IconButton(
              onPressed: value > min ? () => onChanged(value - 1) : null,
              icon: const Icon(Icons.remove_circle_outline),
            ),
            Text('$value', style: Theme.of(context).textTheme.titleSmall),
            IconButton(
              onPressed: value < max ? () => onChanged(value + 1) : null,
              icon: Icon(
                Icons.add_circle_outline,
                color: value < max ? context.colors.primary : null,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
