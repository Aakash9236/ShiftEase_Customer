import 'package:customer_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../catalog/data/catalog_repository.dart';
import '../../home/bloc/customer_cubits.dart';
import '../data/customer_bookings_repository.dart';
import 'widgets/coupon_input_row.dart';
import 'widgets/fare_summary_card.dart';

class CreateHomeServiceScreen extends StatefulWidget {
  const CreateHomeServiceScreen({
    super.key,
    this.initialCategoryId,
    this.initialServiceId,
  });

  final String? initialCategoryId;
  final String? initialServiceId;

  @override
  State<CreateHomeServiceScreen> createState() => _CreateHomeServiceScreenState();
}

class _CreateHomeServiceScreenState extends State<CreateHomeServiceScreen> {
  String? _cityId;
  String? _categoryId;
  String? _addressId;
  DateTime _scheduledAt = DateTime.now().add(const Duration(hours: 2));
  final Map<String, int> _quantities = <String, int>{};
  final _couponCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();

  List<ServiceItemModel> _services = const [];
  bool _loadingServices = false;
  Object? _servicesError;
  FareEstimateModel? _estimate;
  bool _estimating = false;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _categoryId = widget.initialCategoryId;
    if (widget.initialServiceId != null) {
      _quantities[widget.initialServiceId!] = 1;
    }
    Future.microtask(_bootstrap);
  }

  Future<void> _bootstrap() async {
    final homeCubit = context.read<HomeCatalogCubit>();
    if (homeCubit.state.cities.isEmpty) {
      await homeCubit.loadAll();
    }
    if (!mounted) return;
    final st = homeCubit.state;
    _cityId ??= st.selectedCityId ?? (st.cities.isNotEmpty ? st.cities.first.id : null);
    _categoryId ??= st.categories.isNotEmpty ? st.categories.first.id : null;
    if (_addressId == null && st.addresses.isNotEmpty) {
      _addressId =
          (st.addresses.where((a) => a.isDefault).firstOrNull ?? st.addresses.first).id;
    }
    setState(() {});
    await _fetchServices();
  }

  Future<void> _fetchServices() async {
    setState(() {
      _loadingServices = true;
      _servicesError = null;
    });
    try {
      final list = await context.read<CatalogRepository>().getServices(
            categoryId: _categoryId,
            cityId: _cityId,
          );
      if (mounted) {
        setState(() {
          _services = list;
          _loadingServices = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _servicesError = e;
          _loadingServices = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _couponCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickSchedule() async {
    final now = DateTime.now();
    final pickedDate = await showDatePicker(
      context: context,
      firstDate: now,
      lastDate: now.add(const Duration(days: 60)),
      initialDate: _scheduledAt,
    );
    if (pickedDate == null || !mounted) return;
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_scheduledAt),
    );
    if (pickedTime == null || !mounted) return;
    setState(() {
      _scheduledAt = DateTime(
        pickedDate.year,
        pickedDate.month,
        pickedDate.day,
        pickedTime.hour,
        pickedTime.minute,
      );
    });
  }

  Future<void> _estimateFare() async {
    if (_cityId == null || _categoryId == null || _quantities.isEmpty) {
      AppFeedback.showInfo(
        context,
        'Select city, category, and at least 1 service item.',
      );
      return;
    }
    setState(() => _estimating = true);
    try {
      final est = await context.read<CatalogRepository>().estimateFare(
            bookingType: 'HOME_SERVICE',
            cityId: _cityId!,
            serviceCategoryId: _categoryId!,
            items: _quantities.entries
                .map((e) => {'serviceId': e.key, 'quantity': e.value})
                .toList(),
            couponCode: _couponCtrl.text,
          );
      if (mounted) setState(() => _estimate = est);
    } catch (e) {
      if (mounted) AppFeedback.showError(context, e);
    } finally {
      if (mounted) setState(() => _estimating = false);
    }
  }

  Future<void> _bookNow() async {
    if (_submitting) return;
    if (_cityId == null ||
        _categoryId == null ||
        _addressId == null ||
        _quantities.isEmpty) {
      AppFeedback.showInfo(
        context,
        'Please select at least 1 service item and a service address.',
      );
      return;
    }

    setState(() => _submitting = true);
    try {
      final booking =
          await context.read<CustomerBookingsRepository>().createHomeServiceBooking(
                serviceCategoryId: _categoryId!,
                cityId: _cityId!,
                scheduledAt: _scheduledAt,
                pickupAddressId: _addressId!,
                items: _quantities.entries
                    .map((e) => {'serviceId': e.key, 'quantity': e.value})
                    .toList(),
                couponCode: _couponCtrl.text,
                specialInstructions: _notesCtrl.text,
              );
      if (!mounted) return;
      context.read<BookingsListCubit>().load(page: 1);
      context.read<HomeCatalogCubit>().loadAll();
      AppFeedback.showSuccess(context, 'Booking ${booking.bookingNumber} created!');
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
    final categories = homeState.categories;
    final addresses = homeState.addresses;

    return Scaffold(
      appBar: AppBar(
        leading: AppBackButton(fallbackRouteCallback: () => context.go('/home')),
        title: const Text('Book Home Service'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              StaggeredEntrance(
                index: 0,
                child: AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SectionHeader(
                        title: '1. Location & Category',
                        icon: Icons.location_on_outlined,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      if (cities.isNotEmpty)
                        DropdownButtonFormField<String>(
                          key: ValueKey('hs-city-${_cityId ?? ''}'),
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
                          onChanged: (v) {
                            setState(() {
                              _cityId = v;
                              _estimate = null;
                            });
                            _fetchServices();
                          },
                        ),
                      const SizedBox(height: AppSpacing.sm),
                      if (categories.isNotEmpty)
                        DropdownButtonFormField<String>(
                          key: ValueKey('hs-cat-${_categoryId ?? ''}'),
                          initialValue: categories.any((cat) => cat.id == _categoryId)
                              ? _categoryId
                              : null,
                          decoration: const InputDecoration(
                            labelText: 'Service Category',
                            prefixIcon: Icon(Icons.category_outlined, size: 20),
                          ),
                          items: categories
                              .map((cat) => DropdownMenuItem(
                                    value: cat.id,
                                    child: Text(cat.categoryName),
                                  ))
                              .toList(),
                          onChanged: (v) {
                            setState(() {
                              _categoryId = v;
                              _quantities.clear();
                              _estimate = null;
                            });
                            _fetchServices();
                          },
                        ),
                      const SizedBox(height: AppSpacing.sm),
                      if (addresses.isNotEmpty)
                        DropdownButtonFormField<String>(
                          key: ValueKey('hs-addr-${_addressId ?? ''}'),
                          initialValue: addresses.any((a) => a.id == _addressId)
                              ? _addressId
                              : null,
                          decoration: const InputDecoration(
                            labelText: 'Service Address',
                            prefixIcon: Icon(Icons.home_outlined, size: 20),
                          ),
                          items: addresses
                              .map((a) => DropdownMenuItem(
                                    value: a.id,
                                    child: Text('${a.addressType}: ${a.addressLine1}'),
                                  ))
                              .toList(),
                          onChanged: (v) => setState(() => _addressId = v),
                        )
                      else
                        AppButton(
                          label: 'Add Service Address',
                          icon: Icons.add_location_alt_outlined,
                          variant: AppButtonVariant.secondary,
                          onPressed: () async {
                            final picked =
                                await context.push<UserAddressModel>('/addresses?select=true');
                            if (!context.mounted) return;
                            await context.read<HomeCatalogCubit>().loadAll();
                            if (picked != null && mounted) {
                              setState(() => _addressId = picked.id);
                            }
                          },
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              StaggeredEntrance(
                index: 1,
                child: AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SectionHeader(
                        title: '2. Select Services',
                        icon: Icons.handyman_outlined,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      if (_loadingServices)
                        const LoadingShimmerList(itemCount: 2, itemHeight: 68)
                      else if (_servicesError != null)
                        ErrorRetryView(error: _servicesError!, onRetry: _fetchServices)
                      else if (_services.isEmpty)
                        const Text('No active services found in this category.')
                      else
                        Column(
                          children: _services.map((s) {
                            final qty = _quantities[s.id] ?? 0;
                            final rc = s.rateCards.firstOrNull;
                            final price =
                                rc != null ? rc.baseServiceCharge + rc.visitingCharge : null;
                            return ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: Container(
                                padding: const EdgeInsets.all(9),
                                decoration: BoxDecoration(
                                  color: c.primary.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Icon(
                                  Icons.build_circle_outlined,
                                  color: c.primary,
                                  size: 20,
                                ),
                              ),
                              title: Text(s.serviceName),
                              subtitle: Text(
                                price != null
                                    ? '${AppFormatters.currency(price)} â€¢ ${s.durationMinutes} min'
                                    : '${s.durationMinutes} min',
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    onPressed: qty > 0
                                        ? () => setState(() {
                                              if (qty == 1) {
                                                _quantities.remove(s.id);
                                              } else {
                                                _quantities[s.id] = qty - 1;
                                              }
                                              _estimate = null;
                                            })
                                        : null,
                                    icon: const Icon(Icons.remove_circle_outline),
                                  ),
                                  Text('$qty', style: Theme.of(context).textTheme.titleSmall),
                                  IconButton(
                                    onPressed: () => setState(() {
                                      _quantities[s.id] = qty + 1;
                                      _estimate = null;
                                    }),
                                    icon: Icon(Icons.add_circle_outline, color: c.primary),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              StaggeredEntrance(
                index: 2,
                child: AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SectionHeader(
                        title: '3. Schedule, Promo & Notes',
                        icon: Icons.event_available_rounded,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Icon(Icons.calendar_today_outlined, color: c.primary),
                        title: const Text('Scheduled Time'),
                        subtitle: Text(
                          AppFormatters.dateTime(_scheduledAt.toIso8601String()),
                        ),
                        trailing:
                            TextButton(onPressed: _pickSchedule, child: const Text('Change')),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      CouponInputRow(
                        controller: _couponCtrl,
                        label: 'Coupon Code (Optional)',
                        estimateLabel: 'Calculate',
                        estimating: _estimating,
                        onEstimate: _estimateFare,
                        resolveOrderAmount: () {
                          if (_estimate != null) {
                            return _estimate!.totalFare +
                                _estimate!.discountAmount -
                                _estimate!.taxesAndFees;
                          }
                          var total = 0.0;
                          for (final entry in _quantities.entries) {
                            final svc = _services
                                .where((s) => s.id == entry.key)
                                .firstOrNull;
                            final rc = svc?.rateCards.firstOrNull;
                            if (rc != null) {
                              total += (rc.baseServiceCharge + rc.visitingCharge) *
                                  entry.value;
                            }
                          }
                          return total;
                        },
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      AppTextField(
                        controller: _notesCtrl,
                        label: 'Special Instructions (Optional)',
                        maxLines: 2,
                        maxLength: 1000,
                      ),
                    ],
                  ),
                ),
              ),
              if (_estimate != null) ...[
                const SizedBox(height: AppSpacing.md),
                FareSummaryCard.fromEstimate(_estimate!),
              ],
              const SizedBox(height: AppSpacing.lg),
              AppButton(
                label: _estimate != null
                    ? 'Confirm Booking (${AppFormatters.currency(_estimate!.totalFare)})'
                    : 'Confirm Booking',
                icon: Icons.check_circle_outline_rounded,
                isLoading: _submitting,
                onPressed: _bookNow,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
