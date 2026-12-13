import 'package:customer_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../home/bloc/customer_cubits.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const NotificationsTab();
  }
}

class NotificationsTab extends StatelessWidget {
  const NotificationsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final state = context.watch<NotificationsCubit>().state;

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
        title: Builder(
          builder: (context) {
            final unread = state.meta.unreadCount ?? 0;
            return Row(
              children: [
                const Text('Notifications'),
                if (unread > 0) ...[
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: c.danger.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                    ),
                    child: Text(
                      '$unread new',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: c.danger,
                      ),
                    ),
                  ),
                ],
              ],
            );
          },
        ),
        actions: [
          TextButton.icon(
            onPressed: () async {
              try {
                await context.read<NotificationsCubit>().markAllRead();
              } catch (e) {
                if (context.mounted) AppFeedback.showError(context, e);
              }
            },
            icon: const Icon(Icons.done_all_rounded, size: 17),
            label: const Text('Read All'),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
          child: state.loading
              ? const LoadingShimmerList()
              : state.error != null
                  ? ErrorRetryView(
                      error: state.error!,
                      onRetry: () => context.read<NotificationsCubit>().load(),
                    )
                  : state.items.isEmpty
                      ? const EmptyStateView(
                          icon: Icons.notifications_none_rounded,
                          title: 'All Caught Up',
                          subtitle:
                              'Booking confirmations, partner alerts, and offers will appear here.',
                        )
                      : RefreshIndicator(
                          onRefresh: () => context.read<NotificationsCubit>().load(),
                          child: ListView.separated(
                            padding: const EdgeInsets.all(AppSpacing.md),
                            itemCount: state.items.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: AppSpacing.xs),
                            itemBuilder: (ctx, i) {
                              final n = state.items[i];
                              return StaggeredEntrance(
                                index: i,
                                child: AppCard(
                                  backgroundColor: n.isRead
                                      ? null
                                      : c.primary.withValues(alpha: 0.05),
                                  borderColor: n.isRead
                                      ? null
                                      : c.primary.withValues(alpha: 0.35),
                                  onTap: () async {
                                    if (!n.isRead) {
                                      await context
                                          .read<NotificationsCubit>()
                                          .markRead(n.id);
                                    }
                                    if (n.bookingId != null && ctx.mounted) {
                                      ctx.push('/bookings/${n.bookingId}');
                                    }
                                  },
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                          color: (n.isRead ? c.icon : c.primary)
                                              .withValues(alpha: 0.1),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Icon(
                                          n.isRead
                                              ? Icons.notifications_outlined
                                              : Icons.notifications_active_rounded,
                                          size: 20,
                                          color: n.isRead ? c.icon : c.primary,
                                        ),
                                      ),
                                      const SizedBox(width: AppSpacing.sm),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: Text(
                                                    n.title,
                                                    style: Theme.of(ctx)
                                                        .textTheme
                                                        .titleSmall,
                                                  ),
                                                ),
                                                if (!n.isRead)
                                                  Container(
                                                    width: 8,
                                                    height: 8,
                                                    decoration: BoxDecoration(
                                                      color: c.primary,
                                                      shape: BoxShape.circle,
                                                    ),
                                                  ),
                                              ],
                                            ),
                                            const SizedBox(height: 3),
                                            Text(
                                              n.message,
                                              style:
                                                  Theme.of(ctx).textTheme.bodyMedium,
                                            ),
                                            const SizedBox(height: 6),
                                            Row(
                                              children: [
                                                Icon(
                                                  Icons.access_time_rounded,
                                                  size: 13,
                                                  color: c.disabled,
                                                ),
                                                const SizedBox(width: 4),
                                                Text(
                                                  AppFormatters.dateTime(n.createdAt),
                                                  style: Theme.of(ctx)
                                                      .textTheme
                                                      .labelSmall,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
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
