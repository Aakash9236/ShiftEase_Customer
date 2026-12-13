import 'package:customer_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../home/bloc/customer_cubits.dart';

class AddressesScreen extends StatefulWidget {
  const AddressesScreen({super.key, this.selectMode = false});

  final bool selectMode;

  @override
  State<AddressesScreen> createState() => _AddressesScreenState();
}

class _AddressesScreenState extends State<AddressesScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) context.read<CustomerProfileCubit>().refreshAddresses();
    });
  }

  IconData _addressIcon(String type) {
    switch (type.toUpperCase()) {
      case 'HOME':
        return Icons.home_rounded;
      case 'WORK':
        return Icons.work_rounded;
      default:
        return Icons.place_rounded;
    }
  }

  Future<void> _openAddressSheet([UserAddressModel? existing]) async {
    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (_) => _AddressFormSheet(existing: existing),
    );
    if (saved == true && mounted) {
      await context.read<CustomerProfileCubit>().load();
      if (mounted) context.read<HomeCatalogCubit>().loadAll();
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final state = context.watch<CustomerProfileCubit>().state;
    final items = state.addresses;

    return Scaffold(
      appBar: AppBar(
        leading: AppBackButton(fallbackRouteCallback: () => context.go('/home')),
        title: Text(widget.selectMode ? 'Choose Address' : 'Saved Addresses'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openAddressSheet(),
        icon: const Icon(Icons.add_location_alt_outlined),
        label: const Text('Add Address'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
          child: state.loading && items.isEmpty
              ? const LoadingShimmerList()
              : state.error != null && items.isEmpty
                  ? ErrorRetryView(
                      error: state.error!,
                      onRetry: () => context.read<CustomerProfileCubit>().load(),
                    )
                  : items.isEmpty
                      ? EmptyStateView(
                          icon: Icons.location_off_outlined,
                          title: 'No Addresses Saved',
                          subtitle:
                              'Add a home, work, or pickup address to schedule bookings.',
                          actionLabel: 'Add New Address',
                          onAction: () => _openAddressSheet(),
                        )
                      : RefreshIndicator(
                          onRefresh: () =>
                              context.read<CustomerProfileCubit>().load(),
                          child: ListView.separated(
                            padding: const EdgeInsets.fromLTRB(
                              AppSpacing.md,
                              AppSpacing.md,
                              AppSpacing.md,
                              96,
                            ),
                            itemCount: items.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: AppSpacing.sm),
                            itemBuilder: (ctx, i) {
                              final addr = items[i];
                              final tone =
                                  StatusBadge.colorForStatus(ctx, addr.addressType);
                              return StaggeredEntrance(
                                index: i,
                                child: AppCard(
                                  onTap:
                                      widget.selectMode ? () => ctx.pop(addr) : null,
                                  borderColor: addr.isDefault ? c.primary : null,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.all(8),
                                            decoration: BoxDecoration(
                                              color: tone.withValues(alpha: 0.12),
                                              borderRadius: BorderRadius.circular(10),
                                            ),
                                            child: Icon(
                                              _addressIcon(addr.addressType),
                                              size: 18,
                                              color: tone,
                                            ),
                                          ),
                                          const SizedBox(width: AppSpacing.xs),
                                          StatusBadge(
                                            status: addr.addressType,
                                            compact: true,
                                          ),
                                          if (addr.isDefault) ...[
                                            const SizedBox(width: AppSpacing.xs),
                                            const StatusBadge(
                                              status: 'ACTIVE',
                                              customLabel: 'Default',
                                              compact: true,
                                            ),
                                          ],
                                          const Spacer(),
                                          if (!addr.isDefault && !widget.selectMode)
                                            TextButton(
                                              onPressed: () async {
                                                try {
                                                  await context
                                                      .read<CoreServices>()
                                                      .locationsRepository
                                                      .setDefaultAddress(addr.id);
                                                  if (ctx.mounted) {
                                                    await ctx
                                                        .read<CustomerProfileCubit>()
                                                        .load();
                                                  }
                                                  if (ctx.mounted) {
                                                    ctx
                                                        .read<HomeCatalogCubit>()
                                                        .loadAll();
                                                    AppFeedback.showSuccess(
                                                      ctx,
                                                      'Default address updated.',
                                                    );
                                                  }
                                                } catch (e) {
                                                  if (ctx.mounted) {
                                                    AppFeedback.showError(ctx, e);
                                                  }
                                                }
                                              },
                                              child: const Text('Set Default'),
                                            ),
                                          if (!widget.selectMode)
                                            IconButton(
                                              tooltip: 'Edit Address',
                                              icon: const Icon(Icons.edit_outlined),
                                              onPressed: () => _openAddressSheet(addr),
                                            ),
                                          if (!widget.selectMode)
                                            IconButton(
                                              icon: Icon(
                                                Icons.delete_outline,
                                                color: c.danger,
                                              ),
                                              onPressed: () async {
                                                final ok =
                                                    await AppFeedback.showConfirmDialog(
                                                  ctx,
                                                  title: 'Delete Address?',
                                                  message:
                                                      'Addresses tied to historical orders cannot be deleted.',
                                                  confirmLabel: 'Delete',
                                                  isDanger: true,
                                                );
                                                if (!ok || !ctx.mounted) return;
                                                try {
                                                  await ctx
                                                      .read<CoreServices>()
                                                      .locationsRepository
                                                      .deleteAddress(addr.id);
                                                  if (ctx.mounted) {
                                                    await ctx
                                                        .read<CustomerProfileCubit>()
                                                        .load();
                                                  }
                                                  if (ctx.mounted) {
                                                    ctx
                                                        .read<HomeCatalogCubit>()
                                                        .loadAll();
                                                    AppFeedback.showSuccess(
                                                      ctx,
                                                      'Address removed.',
                                                    );
                                                  }
                                                } catch (e) {
                                                  if (ctx.mounted) {
                                                    AppFeedback.showError(ctx, e);
                                                  }
                                                }
                                              },
                                            ),
                                        ],
                                      ),
                                      const SizedBox(height: AppSpacing.xs),
                                      Text(
                                        addr.addressLine1,
                                        style: Theme.of(ctx).textTheme.titleSmall,
                                      ),
                                      if (addr.addressLine2 != null &&
                                          addr.addressLine2!.isNotEmpty)
                                        Text(
                                          addr.addressLine2!,
                                          style: Theme.of(ctx).textTheme.bodyMedium,
                                        ),
                                      const SizedBox(height: 4),
                                      Text(
                                        '${addr.areaName ?? ''} ${addr.cityName ?? ''} • PIN ${addr.postalCode}'
                                            .trim(),
                                        style: Theme.of(ctx).textTheme.bodySmall,
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
        ),
      ),
    );
  }
}

class _AddressFormSheet extends StatefulWidget {
  const _AddressFormSheet({this.existing});

  final UserAddressModel? existing;

  @override
  State<_AddressFormSheet> createState() => _AddressFormSheetState();
}

class _AddressFormSheetState extends State<_AddressFormSheet> {
  final _formKey = GlobalKey<FormState>();
  final _line1Ctrl = TextEditingController();
  final _line2Ctrl = TextEditingController();
  final _landmarkCtrl = TextEditingController();
  final _pinCtrl = TextEditingController();
  final _latCtrl = TextEditingController(text: '12.9716');
  final _lngCtrl = TextEditingController(text: '77.5946');

  String _addressType = 'HOME';
  String? _cityId;
  String? _areaId;
  List<AreaModel> _areas = const [];
  bool _isDefault = true;
  bool _saving = false;
  bool _didInitCity = false;

  bool get _isEditing => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    if (e != null) {
      _addressType = e.addressType;
      _cityId = e.cityId;
      _areaId = e.areaId;
      _isDefault = e.isDefault;
      _line1Ctrl.text = e.addressLine1;
      _line2Ctrl.text = e.addressLine2 ?? '';
      _landmarkCtrl.text = e.landmark ?? '';
      _pinCtrl.text = e.postalCode;
      _latCtrl.text = e.latitude.toString();
      _lngCtrl.text = e.longitude.toString();
      _didInitCity = true;
      Future.microtask(() {
        if (mounted && _cityId != null) _loadAreas(_cityId!, preferredAreaId: e.areaId);
      });
    }
  }

  @override
  void dispose() {
    _line1Ctrl.dispose();
    _line2Ctrl.dispose();
    _landmarkCtrl.dispose();
    _pinCtrl.dispose();
    _latCtrl.dispose();
    _lngCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadAreas(String cityId, {String? preferredAreaId}) async {
    try {
      final list =
          await context.read<CoreServices>().locationsRepository.getCityAreas(cityId);
      if (!mounted) return;
      setState(() {
        _areas = list;
        if (preferredAreaId != null && list.any((a) => a.id == preferredAreaId)) {
          _areaId = preferredAreaId;
        } else {
          _areaId = list.isNotEmpty ? list.first.id : null;
        }
        if (list.isNotEmpty &&
            _pinCtrl.text.isEmpty &&
            list.first.postalCode != null) {
          _pinCtrl.text = list.first.postalCode!;
        }
      });
    } catch (_) {}
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false) || _cityId == null || _saving) {
      return;
    }
    setState(() => _saving = true);
    try {
      final repo = context.read<CoreServices>().locationsRepository;
      if (_isEditing) {
        final line2 = _line2Ctrl.text.trim();
        final landmark = _landmarkCtrl.text.trim();
        await repo.updateAddress(widget.existing!.id, {
          'cityId': _cityId!,
          'areaId': _areaId,
          'addressType': _addressType,
          'addressLine1': _line1Ctrl.text.trim(),
          'addressLine2': line2.isEmpty ? null : line2,
          'landmark': landmark.isEmpty ? null : landmark,
          'postalCode': _pinCtrl.text.trim(),
          'latitude': double.parse(_latCtrl.text.trim()),
          'longitude': double.parse(_lngCtrl.text.trim()),
          'isDefault': _isDefault,
        });
      } else {
        await repo.createAddress(
          cityId: _cityId!,
          areaId: _areaId,
          addressType: _addressType,
          addressLine1: _line1Ctrl.text,
          addressLine2: _line2Ctrl.text,
          landmark: _landmarkCtrl.text,
          postalCode: _pinCtrl.text,
          latitude: double.parse(_latCtrl.text.trim()),
          longitude: double.parse(_lngCtrl.text.trim()),
          isDefault: _isDefault,
        );
      }
      if (!mounted) return;
      Navigator.of(context).pop(true);
    } catch (e) {
      if (mounted) AppFeedback.showError(context, e);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cities = context.watch<HomeCatalogCubit>().state.cities;
    if (!_didInitCity && _cityId == null && cities.isNotEmpty) {
      _didInitCity = true;
      _cityId = cities.first.id;
      Future.microtask(() => _loadAreas(_cityId!));
    }

    return Padding(
      padding: EdgeInsets.only(
        left: AppSpacing.lg,
        right: AppSpacing.lg,
        top: AppSpacing.lg,
        bottom: MediaQuery.viewInsetsOf(context).bottom + AppSpacing.lg,
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _isEditing ? 'Edit Address' : 'New Address',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: AppSpacing.md),
              DropdownButtonFormField<String>(
                key: ValueKey('addr-type-$_addressType'),
                initialValue: _addressType,
                decoration: const InputDecoration(
                  labelText: 'Address Type',
                  prefixIcon: Icon(Icons.label_outline_rounded, size: 20),
                ),
                items: const [
                  DropdownMenuItem(value: 'HOME', child: Text('Home')),
                  DropdownMenuItem(value: 'WORK', child: Text('Work')),
                  DropdownMenuItem(value: 'OTHER', child: Text('Other')),
                ],
                onChanged: (v) => setState(() => _addressType = v ?? 'HOME'),
              ),
              const SizedBox(height: AppSpacing.sm),
              if (cities.isNotEmpty)
                DropdownButtonFormField<String>(
                  key: ValueKey('addr-city-${_cityId ?? ''}'),
                  initialValue: cities.any((ct) => ct.id == _cityId)
                      ? _cityId
                      : null,
                  decoration: const InputDecoration(
                    labelText: 'City',
                    prefixIcon: Icon(Icons.location_city_rounded, size: 20),
                  ),
                  items: cities
                      .map((ct) => DropdownMenuItem(value: ct.id, child: Text(ct.cityName)))
                      .toList(),
                  onChanged: (val) {
                    setState(() {
                      _cityId = val;
                      _areas = const [];
                      _areaId = null;
                    });
                    if (val != null) _loadAreas(val);
                  },
                ),
              if (_areas.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.sm),
                DropdownButtonFormField<String>(
                  key: ValueKey('addr-area-${_areaId ?? ''}'),
                  initialValue: _areas.any((a) => a.id == _areaId)
                      ? _areaId
                      : null,
                  decoration: const InputDecoration(
                    labelText: 'Locality / Area',
                    prefixIcon: Icon(Icons.map_outlined, size: 20),
                  ),
                  items: _areas
                      .map((a) => DropdownMenuItem(value: a.id, child: Text(a.areaName)))
                      .toList(),
                  onChanged: (val) => setState(() => _areaId = val),
                ),
              ],
              const SizedBox(height: AppSpacing.sm),
              AppTextField(
                controller: _line1Ctrl,
                label: 'House / Street Address',
                prefixIcon: Icons.home_outlined,
                validator: (v) => AppValidators.requiredText(
                  v,
                  label: 'Address line 1',
                  minLength: 3,
                  maxLength: 255,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              AppTextField(
                controller: _line2Ctrl,
                label: 'Apartment / Floor (Optional)',
                prefixIcon: Icons.apartment_outlined,
              ),
              const SizedBox(height: AppSpacing.sm),
              AppTextField(
                controller: _landmarkCtrl,
                label: 'Landmark (Optional)',
                prefixIcon: Icons.pin_drop_outlined,
              ),
              const SizedBox(height: AppSpacing.sm),
              AppTextField(
                controller: _pinCtrl,
                label: 'Postal PIN Code',
                prefixIcon: Icons.local_post_office_outlined,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(6),
                ],
                validator: AppValidators.postalCode,
              ),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Expanded(
                    child: AppTextField(
                      controller: _latCtrl,
                      label: 'Latitude',
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true, signed: true),
                      validator: (v) => AppValidators.coordinate(v, isLatitude: true),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: AppTextField(
                      controller: _lngCtrl,
                      label: 'Longitude',
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true, signed: true),
                      validator: (v) => AppValidators.coordinate(v, isLatitude: false),
                    ),
                  ),
                ],
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Set as default address'),
                value: _isDefault,
                onChanged: (v) => setState(() => _isDefault = v),
              ),
              const SizedBox(height: AppSpacing.sm),
              AppButton(
                label: _isEditing ? 'Update Address' : 'Save Address',
                icon: Icons.check_rounded,
                isLoading: _saving,
                onPressed: _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
