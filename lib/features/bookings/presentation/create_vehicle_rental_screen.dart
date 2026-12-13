import 'package:customer_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../catalog/data/catalog_repository.dart';
import '../../home/bloc/customer_cubits.dart';
import '../data/customer_bookings_repository.dart';
import 'widgets/coupon_input_row.dart';
import 'widgets/fare_summary_card.dart';

class CreateVehicleRentalScreen extends StatefulWidget {
  const CreateVehicleRentalScreen({super.key});

  @override
  State<CreateVehicleRentalScreen> createState() => _CreateVehicleRentalScreenState();
}

class _CreateVehicleRentalScreenState extends State<CreateVehicleRentalScreen> {
  String? _cityId;
  String? _categoryId;
  String? _pickupAddressId;
  String? _dropAddressId;
  String? _vehicleTypeId;

  DateTime _scheduledAt = DateTime.now().add(const Duration(hours: 2));
  final _distanceCtrl = TextEditingController(text: '15');
  final _durationCtrl = TextEditingController(text: '120');
  final _couponCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();

  List<VehicleTypeModel> _vehicles = const [];
  FareEstimateModel? _estimate;
  bool _estimating = false;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(_bootstrap);
  }

  Future<void> _bootstrap() async {
    final homeCubit = context.read<HomeCatalogCubit>();
    if (homeCubit.state.cities.isEmpty) {
      await homeCubit.loadAll();
    }
    if (!mounted) return;
    final vehs = await context
        .read<CatalogRepository>()
        .getVehicleTypes()
        .catchError((_) => const <VehicleTypeModel>[]);
    if (!mounted) return;
    final st = homeCubit.state;
    _cityId ??= st.selectedCityId ?? (st.cities.isNotEmpty ? st.cities.first.id : null);
    if (_pickupAddressId == null && st.addresses.isNotEmpty) {
      _pickupAddressId =
          (st.addresses.where((a) => a.isDefault).firstOrNull ?? st.addresses.first).id;
    }
    _vehicleTypeId ??= vehs.isNotEmpty ? vehs.first.id : null;
    final selectedVehicle = vehs.where((v) => v.id == _vehicleTypeId).firstOrNull;
    _categoryId = selectedVehicle?.serviceCategoryId ??
        _categoryId ??
        (st.categories.isNotEmpty ? st.categories.first.id : null);
    setState(() {
      _vehicles = vehs;
    });
  }

  @override
  void dispose() {
    _distanceCtrl.dispose();
    _durationCtrl.dispose();
    _couponCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _estimateFare() async {
    if (_cityId == null || _categoryId == null) return;
    final dist = double.tryParse(_distanceCtrl.text.trim()) ?? 10;
    setState(() => _estimating = true);
    try {
      final est = await context.read<CatalogRepository>().estimateFare(
            bookingType: 'VEHICLE_RENTAL',
            cityId: _cityId!,
            serviceCategoryId: _categoryId!,
            vehicleTypeId: _vehicleTypeId,
            distanceKm: dist,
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
        _vehicleTypeId == null) {
      AppFeedback.showInfo(context, 'Select city, pickup address, and vehicle type.');
      return;
    }

    final dist = double.tryParse(_distanceCtrl.text.trim()) ?? 10;
    final mins = int.tryParse(_durationCtrl.text.trim()) ?? 120;
    setState(() => _submitting = true);
    try {
      final booking =
          await context.read<CustomerBookingsRepository>().createVehicleRentalBooking(
                serviceCategoryId: _categoryId!,
                cityId: _cityId!,
                scheduledAt: _scheduledAt,
                pickupAddressId: _pickupAddressId!,
                dropAddressId: _dropAddressId,
                vehicleTypeId: _vehicleTypeId!,
                distanceKm: dist,
                estimatedDurationMinutes: mins,
                specialInstructions: _notesCtrl.text,
                couponCode: _couponCtrl.text,
              );
      if (!mounted) return;
      context.read<BookingsListCubit>().load(page: 1);
      context.read<HomeCatalogCubit>().loadAll();
      AppFeedback.showSuccess(
        context,
        'Rental booking ${booking.bookingNumber} created!',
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
        title: const Text('Vehicle Rental'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SectionHeader(
                      title: 'Vehicle & Trip Details',
                      icon: Icons.local_shipping_outlined,
                      iconColor: c.accent,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    if (cities.isNotEmpty)
                      DropdownButtonFormField<String>(
                        key: ValueKey('vr-city-${_cityId ?? ''}'),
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
                    if (_vehicles.isNotEmpty)
                      DropdownButtonFormField<String>(
                        key: ValueKey('vr-veh-${_vehicleTypeId ?? ''}'),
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
                                    '${v.typeName} (${v.capacityKg.toStringAsFixed(0)} kg)',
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
                    const SizedBox(height: AppSpacing.sm),
                    if (addresses.isNotEmpty) ...[
                      DropdownButtonFormField<String>(
                        key: ValueKey('vr-pick-${_pickupAddressId ?? ''}'),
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
                      DropdownButtonFormField<String?>(
                        key: ValueKey('vr-drop-${_dropAddressId ?? 'none'}'),
                        initialValue: (_dropAddressId == null ||
                                addresses.any((a) => a.id == _dropAddressId))
                            ? _dropAddressId
                            : null,
                        decoration: const InputDecoration(
                          labelText: 'Drop Address (Optional)',
                          prefixIcon: Icon(Icons.flag_outlined, size: 20),
                        ),
                        items: [
                          const DropdownMenuItem<String?>(
                            value: null,
                            child: Text('None / Round trip'),
                          ),
                          ...addresses.map(
                            (a) => DropdownMenuItem<String?>(
                              value: a.id,
                              child: Text('${a.addressType}: ${a.addressLine1}'),
                            ),
                          ),
                        ],
                        onChanged: (v) => setState(() => _dropAddressId = v),
                      ),
                    ] else
                      AppButton(
                        label: 'Add Pickup Address',
                        icon: Icons.add_location_alt_outlined,
                        variant: AppButtonVariant.secondary,
                        onPressed: () async {
                          await context.push('/addresses');
                          if (context.mounted) await _bootstrap();
                        },
                      ),
                    const SizedBox(height: AppSpacing.sm),
                    Row(
                      children: [
                        Expanded(
                          child: AppTextField(
                            controller: _distanceCtrl,
                            label: 'Distance (km)',
                            keyboardType:
                                const TextInputType.numberWithOptions(decimal: true),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: AppTextField(
                            controller: _durationCtrl,
                            label: 'Duration (mins)',
                            keyboardType: TextInputType.number,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.schedule_outlined, color: c.primary),
                      title: const Text('Pickup Time'),
                      subtitle: Text(
                        AppFormatters.dateTime(_scheduledAt.toIso8601String()),
                      ),
                      trailing: TextButton(
                        onPressed: () async {
                          final now = DateTime.now();
                          final d = await showDatePicker(
                            context: context,
                            firstDate: now,
                            lastDate: now.add(const Duration(days: 60)),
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
                      label: 'Coupon Code',
                      estimateLabel: 'Estimate',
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
                        final dist = double.tryParse(_distanceCtrl.text.trim()) ?? 10;
                        return vt != null ? vt.baseFare + (vt.perKmRate * dist) : 500;
                      },
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    AppTextField(
                      controller: _notesCtrl,
                      label: 'Instructions (Optional)',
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
                label: 'Confirm Vehicle Rental',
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
