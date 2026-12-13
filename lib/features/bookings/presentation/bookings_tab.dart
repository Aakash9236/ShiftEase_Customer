import 'package:customer_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../home/bloc/customer_cubits.dart';

class BookingsTab extends StatelessWidget {
  const BookingsTab({super.key});

  static const _statuses = <String?>[
    null,
    'REQUESTED',
    'SEARCHING_PARTNER',
    'ASSIGNED',
    'ACCEPTED',
    'PARTNER_ON_THE_WAY',
    'ARRIVED',
    'IN_PROGRESS',
    'COMPLETED',
    'CANCELLED',
  ];

  IconData _bookingIcon(String bookingType) {
    if (bookingType.contains('SHIFT')) return Icons.moving_rounded;
    if (bookingType.contains('VEHICLE') || bookingType.contains('RENTAL')) {
      return Icons.local_shipping_rounded;
    }
    return Icons.home_repair_service_rounded;
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final state = context.watch<BookingsListCubit>().state;

    return Scaffold(
      appBar: AppBar(
        leading: AppBackButton(
          onPressed: () {
            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            } else {
              context.read<CustomerNavCubit>().selectTab(0);
            }
          },
        ),
        title: Row(
          children: [
            const Text('My Bookings'),
            const SizedBox(width: 8),
            if (state.meta.total > 0)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: c.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                ),
                child: Text(
                  '${state.meta.total}',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: c.primary,
                  ),
                ),
              ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Refresh Orders',
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () => context.read<BookingsListCubit>().load(),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                color: c.surface,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.md,
                    AppSpacing.xs,
                    AppSpacing.md,
                    AppSpacing.sm,
                  ),
                  child: Row(
                    children: _statuses.map((st) {
                      return Padding(
                        padding: const EdgeInsets.only(right: AppSpacing.xs),
                        child: ChoiceChip(
                          label: Text(st == null ? 'All' : AppFormatters.humanStatus(st)),
                          selected: state.statusFilter == st,
                          onSelected: (_) => context.read<BookingsListCubit>().load(
                                page: 1,
                                statusFilter: st,
                                updateStatus: true,
                              ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
              const Divider(height: 1),
              Expanded(
                child: state.loading
                    ? const LoadingShimmerList()
                    : state.error != null
                        ? ErrorRetryView(
                            error: state.error!,
                            onRetry: () => context.read<BookingsListCubit>().load(),
                          )
                        : state.items.isEmpty
                            ? EmptyStateView(
                                icon: Icons.receipt_long_outlined,
                                title: 'No Bookings Found',
                                subtitle: state.statusFilter != null
                                    ? 'No orders match this status filter.'
                                    : 'Book a home service, shifting crew, or vehicle to see your orders here.',
                                actionLabel: 'Book a Service',
                                onAction: () => context.push('/book/home-service'),
                              )
                            : RefreshIndicator(
                                onRefresh: () =>
                                    context.read<BookingsListCubit>().load(),
                                child: ListView.separated(
                                  padding: const EdgeInsets.all(AppSpacing.md),
                                  itemCount: state.items.length +
                                      (state.meta.totalPages > 1 ? 1 : 0),
                                  separatorBuilder: (_, _) =>
                                      const SizedBox(height: AppSpacing.sm),
                                  itemBuilder: (ctx, i) {
                                    if (i >= state.items.length) {
                                      return AppCard(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: AppSpacing.md,
                                          vertical: AppSpacing.xs,
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            TextButton.icon(
                                              onPressed: state.page > 1
                                                  ? () => context
                                                      .read<BookingsListCubit>()
                                                      .load(page: state.page - 1)
                                                  : null,
                                              icon: const Icon(Icons.chevron_left_rounded),
                                              label: const Text('Previous'),
                                            ),
                                            Text(
                                              'Page ${state.page} of ${state.meta.totalPages}',
                                              style: Theme.of(ctx).textTheme.labelMedium,
                                            ),
                                            TextButton.icon(
                                              onPressed: state.meta.hasNextPage
                                                  ? () => context
                                                      .read<BookingsListCubit>()
                                                      .load(page: state.page + 1)
                                                  : null,
                                              icon: const Icon(Icons.chevron_right_rounded),
                                              label: const Text('Next'),
                                            ),
                                          ],
                                        ),
                                      );
                                    }

                                    final b = state.items[i];
                                    final tone =
                                        StatusBadge.colorForStatus(ctx, b.bookingStatus);
                                    return StaggeredEntrance(
                                      index: i,
                                      child: AppCard(
                                        onTap: () =>
                                            context.push('/bookings/${b.id}'),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Container(
                                                  padding: const EdgeInsets.all(10),
                                                  decoration: BoxDecoration(
                                                    color: tone.withValues(alpha: 0.12),
                                                    borderRadius:
                                                        BorderRadius.circular(12),
                                                  ),
                                                  child: Icon(
                                                    _bookingIcon(b.bookingType),
                                                    color: tone,
                                                    size: 20,
                                                  ),
                                                ),
                                                const SizedBox(width: AppSpacing.sm),
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.start,
                                                    children: [
                                                      Text(
                                                        b.bookingNumber,
                                                        style: Theme.of(ctx)
                                                            .textTheme
                                                            .titleSmall,
                                                      ),
                                                      Text(
                                                        AppFormatters.humanStatus(
                                                            b.bookingType),
                                                        style: Theme.of(ctx)
                                                            .textTheme
                                                            .bodySmall,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                StatusBadge(
                                                  status: b.bookingStatus,
                                                  compact: true,
                                                ),
                                              ],
                                            ),
                                            const Padding(
                                              padding: EdgeInsets.symmetric(
                                                  vertical: AppSpacing.xs),
                                              child: Divider(),
                                            ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceBetween,
                                              children: [
                                                Row(
                                                  children: [
                                                    Icon(
                                                      Icons.calendar_today_outlined,
                                                      size: 14,
                                                      color: c.icon,
                                                    ),
                                                    const SizedBox(width: 6),
                                                    Text(
                                                      AppFormatters.dateTime(
                                                          b.scheduledAt),
                                                      style: Theme.of(ctx)
                                                          .textTheme
                                                          .bodySmall,
                                                    ),
                                                  ],
                                                ),
                                                Row(
                                                  children: [
                                                    if (b.fareBreakdown != null)
                                                      Text(
                                                        AppFormatters.currency(
                                                            b.fareBreakdown!.totalFare),
                                                        style: Theme.of(ctx)
                                                            .textTheme
                                                            .titleSmall
                                                            ?.copyWith(
                                                              color: c.primary,
                                                              fontWeight: FontWeight.w700,
                                                            ),
                                                      ),
                                                    const SizedBox(width: 4),
                                                    Icon(
                                                      Icons.chevron_right_rounded,
                                                      size: 18,
                                                      color: c.disabled,
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
