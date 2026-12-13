import 'package:customer_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/customer_cubits.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  final _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final state = context.watch<HomeCatalogCubit>().state;
    final unreadCount =
        context.watch<NotificationsCubit>().state.meta.unreadCount ?? 0;
    final defaultAddr = state.defaultAddress;
    final filteredServices = state.filteredServices;

    return SafeArea(
      child: RefreshIndicator(
        onRefresh: () => context.read<HomeCatalogCubit>().loadAll(),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.sm,
                AppSpacing.md,
                AppSpacing.xl,
              ),
              children: [
                // Structured Top Bar Card (Location + City + Notification Bell)
                StaggeredEntrance(
                  index: 0,
                  child: AppCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: 10,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: () async {
                              await context.push('/addresses');
                              if (context.mounted) {
                                context.read<HomeCatalogCubit>().loadAll();
                              }
                            },
                            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                            child: Row(
                              children: [
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    gradient: AppGradients.primary,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Icon(
                                    Icons.location_on_rounded,
                                    size: 20,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Text(
                                            defaultAddr != null
                                                ? defaultAddr.addressType
                                                : 'Set Address',
                                            style: Theme.of(context).textTheme.labelMedium,
                                          ),
                                          const SizedBox(width: 4),
                                          Icon(
                                            Icons.keyboard_arrow_down_rounded,
                                            size: 16,
                                            color: c.primary,
                                          ),
                                        ],
                                      ),
                                      Text(
                                        defaultAddr != null
                                            ? '${defaultAddr.addressLine1}, ${defaultAddr.postalCode}'
                                            : 'Tap to add service / pickup address',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: Theme.of(context).textTheme.bodySmall,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        if (state.cities.isNotEmpty)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                              color: c.background,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: c.border),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: state.selectedCityId,
                                isDense: true,
                                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                                icon: Icon(
                                  Icons.expand_more_rounded,
                                  size: 18,
                                  color: c.primary,
                                ),
                                items: state.cities
                                    .map(
                                      (ct) => DropdownMenuItem(
                                        value: ct.id,
                                        child: Text(
                                          ct.cityName,
                                          style: const TextStyle(
                                            fontSize: 12.5,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    )
                                    .toList(),
                                onChanged: (val) =>
                                    context.read<HomeCatalogCubit>().selectCity(val),
                              ),
                            ),
                          ),
                        const SizedBox(width: 6),
                        IconButton(
                          tooltip: 'Notifications',
                          onPressed: () =>
                              context.read<CustomerNavCubit>().selectTab(2),
                          icon: Badge(
                            isLabelVisible: unreadCount > 0,
                            label: Text('$unreadCount'),
                            child: Icon(Icons.notifications_outlined, color: c.icon),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: AppSpacing.md),

                // Search Bar Card
                StaggeredEntrance(
                  index: 1,
                  child: AppTextField(
                    controller: _searchCtrl,
                    label: 'Search services',
                    hint: 'AC repair, electrician, plumbing, shifting...',
                    prefixIcon: Icons.search_rounded,
                    suffix: state.searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear_rounded, size: 18),
                            onPressed: () {
                              _searchCtrl.clear();
                              context.read<HomeCatalogCubit>().setSearchQuery('');
                            },
                          )
                        : null,
                    onChanged: (v) =>
                        context.read<HomeCatalogCubit>().setSearchQuery(v),
                  ),
                ),

                const SizedBox(height: AppSpacing.md),

                // Signature CTA Banner / Active Order Live Card
                StaggeredEntrance(
                  index: 2,
                  child: state.activeBooking != null
                      ? AppCard(
                          gradient: AppGradients.primary,
                          borderColor: Colors.transparent,
                          onTap: () =>
                              context.push('/bookings/${state.activeBooking!.id}'),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(
                                  Icons.local_shipping_rounded,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Active Order â€¢ ${state.activeBooking!.bookingNumber}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall
                                          ?.copyWith(color: Colors.white),
                                    ),
                                    Text(
                                      AppFormatters.humanStatus(
                                          state.activeBooking!.bookingType),
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                            color: Colors.white.withValues(alpha: 0.88),
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                              StatusBadge(
                                status: state.activeBooking!.bookingStatus,
                                compact: true,
                                onGradient: true,
                              ),
                              const SizedBox(width: 4),
                              const Icon(Icons.chevron_right_rounded, color: Colors.white),
                            ],
                          ),
                        )
                      : AppCard(
                          gradient: AppGradients.primary,
                          borderColor: Colors.transparent,
                          onTap: () => context.push('/book/home-service'),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withValues(alpha: 0.2),
                                        borderRadius:
                                            BorderRadius.circular(AppSpacing.radiusXl),
                                      ),
                                      child: const Text(
                                        'WELCOME20 â€¢ Instant Quote',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      'Verified Pros at Your Doorstep',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium
                                          ?.copyWith(color: Colors.white),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      'Book repairs, shifting crews & vehicles with transparent pricing.',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                            color: Colors.white.withValues(alpha: 0.9),
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: const Icon(
                                  Icons.arrow_forward_rounded,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                ),

                const SizedBox(height: AppSpacing.lg),

                // Primary Booking Workflows
                const SectionHeader(
                  title: 'Book by Service Mode',
                  icon: Icons.apps_rounded,
                ),
                const SizedBox(height: AppSpacing.sm),
                LayoutBuilder(
                  builder: (ctx, constraints) {
                    final wide = constraints.maxWidth >= 600;
                    final cards = [
                      _ModeTile(
                        icon: Icons.home_repair_service_outlined,
                        title: 'Home Services',
                        subtitle: 'Hourly or fixed-rate repairs & upkeep',
                        badge: 'Popular',
                        color: c.primary,
                        onTap: () => context.push('/book/home-service'),
                      ),
                      _ModeTile(
                        icon: Icons.moving_rounded,
                        title: 'House & Office Shifting',
                        subtitle: 'Inventory, packing & floor helpers',
                        badge: 'Full Crew',
                        color: c.secondary,
                        onTap: () => context.push('/book/shifting?type=HOME_SHIFTING'),
                      ),
                      _ModeTile(
                        icon: Icons.local_shipping_outlined,
                        title: 'Vehicle Rental',
                        subtitle: 'Commercial mini-trucks & transport vans',
                        badge: 'Express',
                        color: c.accent,
                        onTap: () => context.push('/book/vehicle-rental'),
                      ),
                    ];

                    if (wide) {
                      return Row(
                        children: [
                          for (int i = 0; i < cards.length; i++) ...[
                            Expanded(child: cards[i]),
                            if (i < cards.length - 1) const SizedBox(width: AppSpacing.sm),
                          ],
                        ],
                      );
                    }
                    return Column(
                      children: [
                        for (int i = 0; i < cards.length; i++) ...[
                          StaggeredEntrance(index: i, child: cards[i]),
                          if (i < cards.length - 1) const SizedBox(height: AppSpacing.xs),
                        ],
                      ],
                    );
                  },
                ),

                const SizedBox(height: AppSpacing.lg),

                // Categories Filter Chips
                SectionHeader(
                  title: 'Categories',
                  icon: Icons.category_outlined,
                  iconColor: c.secondary,
                  count: state.categories.isNotEmpty ? state.categories.length : null,
                ),
                const SizedBox(height: AppSpacing.xs),
                if (state.loading && state.categories.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: LinearProgressIndicator(),
                  )
                else
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: AppSpacing.xs),
                          child: ChoiceChip(
                            avatar: const Icon(Icons.grid_view_rounded, size: 16),
                            label: const Text('All'),
                            selected: state.selectedCategoryId == null,
                            onSelected: (_) =>
                                context.read<HomeCatalogCubit>().selectCategory(null),
                          ),
                        ),
                        ...state.categories.map(
                          (cat) => Padding(
                            padding: const EdgeInsets.only(right: AppSpacing.xs),
                            child: ChoiceChip(
                              avatar: const Icon(Icons.handyman_outlined, size: 16),
                              label: Text(cat.categoryName),
                              selected: state.selectedCategoryId == cat.id,
                              onSelected: (_) =>
                                  context.read<HomeCatalogCubit>().selectCategory(cat.id),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                const SizedBox(height: AppSpacing.lg),

                // Available Services Rich Card List
                SectionHeader(
                  title: 'Available Services',
                  icon: Icons.build_circle_outlined,
                  count: filteredServices.length,
                  actionLabel: 'Book Multiple',
                  onAction: () => context.push('/book/home-service'),
                ),
                const SizedBox(height: AppSpacing.xs),
                if (state.loading || state.loadingServices)
                  const LoadingShimmerList(itemCount: 3, itemHeight: 88)
                else if (state.error != null && state.services.isEmpty)
                  ErrorRetryView(
                    error: state.error!,
                    onRetry: () => context.read<HomeCatalogCubit>().loadAll(),
                  )
                else if (filteredServices.isEmpty)
                  EmptyStateView(
                    icon: Icons.design_services_outlined,
                    title: 'No Matching Services',
                    subtitle: 'Try clearing your search or choosing a different category.',
                    actionLabel: state.searchQuery.isNotEmpty ? 'Clear Search' : null,
                    onAction: state.searchQuery.isNotEmpty
                        ? () {
                            _searchCtrl.clear();
                            context.read<HomeCatalogCubit>().setSearchQuery('');
                          }
                        : null,
                  )
                else
                  Column(
                    children: [
                      for (int i = 0; i < filteredServices.length; i++) ...[
                        _ServiceItemCard(
                          service: filteredServices[i],
                          index: i,
                          onTap: () => context.push(
                            '/book/home-service?categoryId=${filteredServices[i].serviceCategoryId}&serviceId=${filteredServices[i].id}',
                          ),
                        ),
                        if (i < filteredServices.length - 1)
                          const SizedBox(height: AppSpacing.xs),
                      ],
                    ],
                  ),

                if (defaultAddr != null) ...[
                  const SizedBox(height: AppSpacing.lg),
                  SectionHeader(
                    title: 'Online Partners Near You',
                    icon: Icons.verified_user_outlined,
                    iconColor: c.success,
                    count: state.nearbyPartners.length,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  if (state.nearbyPartners.isEmpty)
                    const AppCard(
                      child: Row(
                        children: [
                          Icon(Icons.radar_rounded),
                          SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Text(
                              'No partners online nearby right now. Dispatch searches automatically when you book.',
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    Column(
                      children: state.nearbyPartners
                          .map(
                            (p) => Padding(
                              padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                              child: AppCard(
                                child: Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(9),
                                      decoration: BoxDecoration(
                                        color: c.success.withValues(alpha: 0.12),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Icon(
                                        Icons.verified_user_rounded,
                                        color: c.success,
                                        size: 20,
                                      ),
                                    ),
                                    const SizedBox(width: AppSpacing.sm),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            p.businessName,
                                            style: Theme.of(context).textTheme.titleSmall,
                                          ),
                                          Text(
                                            'Ready for instant dispatch',
                                            style: Theme.of(context).textTheme.bodySmall,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 5,
                                      ),
                                      decoration: BoxDecoration(
                                        color: c.background,
                                        borderRadius:
                                            BorderRadius.circular(AppSpacing.radiusXl),
                                        border: Border.all(color: c.border),
                                      ),
                                      child: Text(
                                        '${p.distanceKm.toStringAsFixed(1)} km',
                                        style: Theme.of(context).textTheme.labelMedium,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ModeTile extends StatelessWidget {
  const _ModeTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String badge;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return AppCard(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        title,
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                      ),
                      child: Text(
                        badge,
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: color,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          const SizedBox(width: 6),
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: c.background,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.arrow_forward_ios_rounded, size: 13, color: c.icon),
          ),
        ],
      ),
    );
  }
}

class _ServiceItemCard extends StatelessWidget {
  const _ServiceItemCard({
    required this.service,
    required this.index,
    required this.onTap,
  });

  final ServiceItemModel service;
  final int index;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final rateCard = service.rateCards.firstOrNull;
    final displayPrice =
        rateCard != null ? rateCard.baseServiceCharge + rateCard.visitingCharge : null;

    return StaggeredEntrance(
      index: index,
      child: AppCard(
        onTap: onTap,
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: c.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              ),
              child: Icon(Icons.handyman_outlined, color: c.primary, size: 24),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    service.serviceName,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          service.category?.categoryName ?? 'Home Service',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(Icons.schedule_rounded, size: 13, color: c.disabled),
                      const SizedBox(width: 3),
                      Text(
                        '${service.durationMinutes}m',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (displayPrice != null)
                  Text(
                    AppFormatters.currency(displayPrice),
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: c.primary,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: c.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                  ),
                  child: Text(
                    'Book',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: c.primary,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
