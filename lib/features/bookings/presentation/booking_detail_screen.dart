import 'dart:async';

import 'package:customer_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../home/bloc/customer_cubits.dart';
import '../../notifications/data/notifications_reviews_repository.dart';
import '../../payments/data/customer_payments_repository.dart';
import '../data/customer_bookings_repository.dart';
import 'widgets/fare_summary_card.dart';
import 'widgets/rating_bar.dart';

class BookingDetailScreen extends StatefulWidget {
  const BookingDetailScreen({super.key, required this.bookingId});

  final String bookingId;

  @override
  State<BookingDetailScreen> createState() => _BookingDetailScreenState();
}

class _BookingDetailScreenState extends State<BookingDetailScreen> {
  StreamSubscription<SocketBookingStatusEvent>? _sub;
  BookingModel? _booking;
  List<PaymentModel> _payments = const [];
  List<ReviewModel> _reviews = const [];
  Object? _error;
  bool _loading = true;
  bool _cancelling = false;

  static const _cancellable = {
    'REQUESTED',
    'SEARCHING_PARTNER',
    'ASSIGNED',
    'ACCEPTED',
    'PARTNER_ON_THE_WAY',
  };

  @override
  void initState() {
    super.initState();
    final socket = context.read<CoreServices>().socketService;
    socket.joinBookingRoom(widget.bookingId);
    _sub = socket.bookingStatusStream.listen((evt) {
      if (evt.bookingId == widget.bookingId && mounted) {
        _loadAll();
      }
    });
    _loadAll();
  }

  Future<void> _loadAll() async {
    setState(() {
      _loading = _booking == null;
      _error = null;
    });
    try {
      final bookingsRepo = context.read<CustomerBookingsRepository>();
      final paymentsRepo = context.read<CustomerPaymentsRepository>();
      final reviewsRepo = context.read<NotificationsReviewsRepository>();

      final b = await bookingsRepo.getBookingById(widget.bookingId);
      final pays = await paymentsRepo
          .getBookingPayments(widget.bookingId)
          .catchError((_) => const <PaymentModel>[]);
      final revs = await reviewsRepo
          .getBookingReviews(widget.bookingId)
          .catchError((_) => const <ReviewModel>[]);

      if (mounted) {
        setState(() {
          _booking = b;
          _payments = pays;
          _reviews = revs;
          _loading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e;
          _loading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _sub?.cancel();
    context.read<CoreServices>().socketService.leaveBookingRoom(widget.bookingId);
    super.dispose();
  }

  Future<void> _cancelBooking() async {
    final reason = await AppFeedback.showReasonBottomSheet(
      context,
      title: 'Cancel Booking',
      subtitle: 'Tell us why you need to cancel this booking.',
      label: 'Cancellation Reason',
      submitLabel: 'Cancel Booking',
      minLength: 3,
    );
    if (reason == null || !mounted) return;

    setState(() => _cancelling = true);
    try {
      await context
          .read<CustomerBookingsRepository>()
          .cancelBooking(widget.bookingId, reason);
      if (mounted) {
        context.read<BookingsListCubit>().load(page: 1);
        context.read<HomeCatalogCubit>().loadAll();
        await _loadAll();
      }
      if (mounted) AppFeedback.showSuccess(context, 'Booking cancelled.');
    } catch (e) {
      if (mounted) AppFeedback.showError(context, e);
    } finally {
      if (mounted) setState(() => _cancelling = false);
    }
  }

  Future<void> _openReviewDialog(BookingModel booking) async {
    final saved = await showDialog<bool>(
      context: context,
      builder: (_) => _ReviewDialogContent(bookingId: booking.id),
    );
    if (saved == true && mounted) {
      await _loadAll();
      if (mounted) AppFeedback.showSuccess(context, 'Thank you for your review!');
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return Scaffold(
      appBar: AppBar(
        leading: AppBackButton(fallbackRouteCallback: () => context.go('/home')),
        title: const Text('Booking Details'),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            icon: const Icon(Icons.refresh_rounded),
            onPressed: _loadAll,
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
          child: _loading
              ? const LoadingShimmerList()
              : _error != null || _booking == null
                  ? ErrorRetryView(
                      error: _error ?? 'Booking not found',
                      onRetry: _loadAll,
                    )
                  : Builder(
                      builder: (context) {
                        final b = _booking!;
                        final hasCapturedPayment =
                            _payments.any((p) => p.paymentStatus == 'CAPTURED');
                        final canTrack = {
                          'ACCEPTED',
                          'PARTNER_ON_THE_WAY',
                          'ARRIVED',
                          'IN_PROGRESS',
                        }.contains(b.bookingStatus);
                        final canCancel = _cancellable.contains(b.bookingStatus);
                        final canReview = b.bookingStatus == 'COMPLETED';

                        return RefreshIndicator(
                          onRefresh: _loadAll,
                          child: ListView(
                            padding: const EdgeInsets.all(AppSpacing.md),
                            children: [
                              StaggeredEntrance(
                                index: 0,
                                child: AppCard(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              b.bookingNumber,
                                              style:
                                                  Theme.of(context).textTheme.titleLarge,
                                            ),
                                          ),
                                          StatusBadge(status: b.bookingStatus),
                                        ],
                                      ),
                                      const SizedBox(height: AppSpacing.xs),
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.category_outlined,
                                            size: 16,
                                            color: c.primary,
                                          ),
                                          const SizedBox(width: 6),
                                          Text(
                                            AppFormatters.humanStatus(b.bookingType),
                                            style:
                                                Theme.of(context).textTheme.bodyMedium,
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 6),
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.schedule_rounded,
                                            size: 16,
                                            color: c.icon,
                                          ),
                                          const SizedBox(width: 6),
                                          Text(
                                            'Scheduled: ${AppFormatters.dateTime(b.scheduledAt)}',
                                            style:
                                                Theme.of(context).textTheme.bodySmall,
                                          ),
                                        ],
                                      ),
                                      if (b.specialInstructions != null &&
                                          b.specialInstructions!.isNotEmpty) ...[
                                        const SizedBox(height: AppSpacing.sm),
                                        Container(
                                          width: double.infinity,
                                          padding: const EdgeInsets.all(10),
                                          decoration: BoxDecoration(
                                            color: c.background,
                                            borderRadius: BorderRadius.circular(10),
                                          ),
                                          child: Text(
                                            'Note: ${b.specialInstructions}',
                                            style:
                                                Theme.of(context).textTheme.bodyMedium,
                                          ),
                                        ),
                                      ],
                                      if (b.cancellationReason != null &&
                                          b.cancellationReason!.isNotEmpty) ...[
                                        const SizedBox(height: AppSpacing.sm),
                                        Text(
                                          'Cancellation reason: ${b.cancellationReason}',
                                          style:
                                              TextStyle(color: c.danger, fontSize: 13),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(height: AppSpacing.md),

                              // Action Buttons Wrap
                              Wrap(
                                spacing: AppSpacing.sm,
                                runSpacing: AppSpacing.sm,
                                children: [
                                  if (canTrack)
                                    AppButton(
                                      label: 'Live Track',
                                      icon: Icons.my_location_rounded,
                                      expand: false,
                                      onPressed: () =>
                                          context.push('/bookings/${b.id}/tracking'),
                                    ),
                                  if (!hasCapturedPayment &&
                                      b.bookingStatus != 'CANCELLED')
                                    AppButton(
                                      label: 'Pay / Checkout',
                                      icon: Icons.payment_rounded,
                                      variant: AppButtonVariant.secondary,
                                      expand: false,
                                      onPressed: () =>
                                          context.push('/bookings/${b.id}/pay'),
                                    ),
                                  if (canReview)
                                    AppButton(
                                      label: 'Write Review',
                                      icon: Icons.star_rate_rounded,
                                      expand: false,
                                      onPressed: () => _openReviewDialog(b),
                                    ),
                                  if (canCancel)
                                    AppButton(
                                      label: 'Cancel',
                                      icon: Icons.close_rounded,
                                      variant: AppButtonVariant.danger,
                                      isLoading: _cancelling,
                                      expand: false,
                                      onPressed: _cancelBooking,
                                    ),
                                ],
                              ),

                              if (b.bookingItems.isNotEmpty) ...[
                                const SizedBox(height: AppSpacing.md),
                                AppCard(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      SectionHeader(
                                        title: 'Service Items (${b.bookingItems.length})',
                                        icon: Icons.home_repair_service_outlined,
                                      ),
                                      const SizedBox(height: AppSpacing.xs),
                                      ...b.bookingItems.map(
                                        (item) => Padding(
                                          padding: const EdgeInsets.only(bottom: 6),
                                          child: Row(
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  'Service #${item.serviceId} x ${item.quantity}',
                                                  style: Theme.of(context).textTheme.bodyMedium,
                                                ),
                                              ),
                                              Text(
                                                '${AppFormatters.currency(item.unitPrice)} / unit • ${AppFormatters.currency(item.totalPrice)}',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .labelMedium
                                                    ?.copyWith(fontWeight: FontWeight.w700),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],

                              if (b.inventoryItems.isNotEmpty) ...[
                                const SizedBox(height: AppSpacing.md),
                                AppCard(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      SectionHeader(
                                        title: 'Shifting Inventory (${b.inventoryItems.length})',
                                        icon: Icons.inventory_2_outlined,
                                      ),
                                      const SizedBox(height: AppSpacing.xs),
                                      ...b.inventoryItems.map(
                                        (item) => Padding(
                                          padding: const EdgeInsets.only(bottom: 6),
                                          child: Row(
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  'Item #${item.inventoryItemId} x ${item.quantity}'
                                                  '${item.needsPacking ? ' • Packing' : ''}'
                                                  '${item.needsDismantling ? ' • Dismantling' : ''}',
                                                  style: Theme.of(context).textTheme.bodyMedium,
                                                ),
                                              ),
                                              Text(
                                                '${item.itemVolumeCuft.toStringAsFixed(1)} cuft',
                                                style: Theme.of(context).textTheme.bodySmall,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],

                              if (b.laborDetails != null) ...[
                                const SizedBox(height: AppSpacing.md),
                                AppCard(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const SectionHeader(
                                        title: 'Labor & Floor Details',
                                        icon: Icons.stairs_outlined,
                                      ),
                                      const SizedBox(height: AppSpacing.xs),
                                      Text(
                                        'Pickup floor ${b.laborDetails!.pickupFloor} (${b.laborDetails!.pickupHasElevator ? 'Lift available' : 'No lift'}) • '
                                        'Drop floor ${b.laborDetails!.dropFloor} (${b.laborDetails!.dropHasElevator ? 'Lift available' : 'No lift'})',
                                        style: Theme.of(context).textTheme.bodyMedium,
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'Helpers requested: ${b.laborDetails!.helpersCountRequested}',
                                        style: Theme.of(context).textTheme.bodySmall,
                                      ),
                                    ],
                                  ),
                                ),
                              ],

                              if (b.assignments.isNotEmpty) ...[
                                const SizedBox(height: AppSpacing.md),
                                AppCard(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      SectionHeader(
                                        title: 'Crew & Assignments (${b.assignments.length})',
                                        icon: Icons.groups_outlined,
                                      ),
                                      const SizedBox(height: AppSpacing.xs),
                                      ...b.assignments.map(
                                        (a) => ListTile(
                                          dense: true,
                                          contentPadding: EdgeInsets.zero,
                                          title: Text(
                                            '${AppFormatters.humanStatus(a.roleAssigned)}'
                                            '${a.partnerId != null ? ' • Partner #${a.partnerId}' : ''}'
                                            '${a.workerId != null ? ' • Worker #${a.workerId}' : ''}',
                                          ),
                                          subtitle: Text(
                                            'Assigned ${AppFormatters.dateTime(a.assignedAt)}',
                                          ),
                                          trailing: StatusBadge(
                                            status: a.assignmentStatus,
                                            compact: true,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],

                              if (b.fareBreakdown != null) ...[
                                const SizedBox(height: AppSpacing.md),
                                FareSummaryCard.fromBreakdown(b.fareBreakdown!),
                              ],

                              if (_payments.isNotEmpty) ...[
                                const SizedBox(height: AppSpacing.md),
                                AppCard(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const SectionHeader(
                                        title: 'Payments',
                                        icon: Icons.payments_outlined,
                                      ),
                                      const SizedBox(height: AppSpacing.xs),
                                      ..._payments.map(
                                        (p) => ListTile(
                                          contentPadding: EdgeInsets.zero,
                                          title: Text(
                                            '${AppFormatters.humanStatus(p.paymentMethod)} • ${AppFormatters.currency(p.amount)}',
                                          ),
                                          subtitle: p.refunds.isNotEmpty
                                              ? Text(
                                                  'Refunds: ${p.refunds.map((r) => AppFormatters.currency(r.refundAmount)).join(', ')}',
                                                )
                                              : Text(
                                                  'Created ${AppFormatters.dateTime(p.createdAt)}',
                                                ),
                                          trailing: StatusBadge(
                                            status: p.paymentStatus,
                                            compact: true,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],

                              if (b.statusHistory.isNotEmpty) ...[
                                const SizedBox(height: AppSpacing.md),
                                AppCard(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const SectionHeader(
                                        title: 'Order Timeline',
                                        icon: Icons.timeline_rounded,
                                      ),
                                      const SizedBox(height: AppSpacing.sm),
                                      ...List.generate(b.statusHistory.length, (idx) {
                                        final h = b.statusHistory[idx];
                                        final isLast =
                                            idx == b.statusHistory.length - 1;
                                        final stepColor = StatusBadge.colorForStatus(
                                          context,
                                          h.toStatus,
                                        );
                                        return Padding(
                                          padding: EdgeInsets.only(
                                            bottom: isLast ? 0 : AppSpacing.sm,
                                          ),
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Container(
                                                padding: const EdgeInsets.all(4),
                                                decoration: BoxDecoration(
                                                  color: stepColor.withValues(
                                                      alpha: 0.16),
                                                  shape: BoxShape.circle,
                                                ),
                                                child: Icon(
                                                  Icons.circle,
                                                  size: 8,
                                                  color: stepColor,
                                                ),
                                              ),
                                              const SizedBox(width: AppSpacing.sm),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      AppFormatters.humanStatus(
                                                          h.toStatus),
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .titleSmall,
                                                    ),
                                                    if (h.comment != null &&
                                                        h.comment!.isNotEmpty)
                                                      Text(
                                                        h.comment!,
                                                        style: Theme.of(context)
                                                            .textTheme
                                                            .bodySmall,
                                                      ),
                                                    Text(
                                                      AppFormatters.dateTime(
                                                          h.changedAt),
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .labelSmall,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      }),
                                    ],
                                  ),
                                ),
                              ],

                              if (_reviews.isNotEmpty) ...[
                                const SizedBox(height: AppSpacing.md),
                                AppCard(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      SectionHeader(
                                        title: 'Reviews',
                                        icon: Icons.star_rounded,
                                        iconColor: c.accent,
                                      ),
                                      const SizedBox(height: AppSpacing.xs),
                                      ..._reviews.map(
                                        (r) => ListTile(
                                          contentPadding: EdgeInsets.zero,
                                          title: AppRatingBar(rating: r.rating, size: 18),
                                          subtitle:
                                              Text(r.comment ?? r.reviewTitle ?? ''),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ],
                          ),
                        );
                      },
                    ),
        ),
      ),
    );
  }
}

class _ReviewDialogContent extends StatefulWidget {
  const _ReviewDialogContent({required this.bookingId});

  final String bookingId;

  @override
  State<_ReviewDialogContent> createState() => _ReviewDialogContentState();
}

class _ReviewDialogContentState extends State<_ReviewDialogContent> {
  final _titleCtrl = TextEditingController();
  final _commentCtrl = TextEditingController();
  int _stars = 5;
  bool _submitting = false;

  @override
  void dispose() {
    _titleCtrl.dispose();
    _commentCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Rate Your Experience'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppRatingBar(
              rating: _stars,
              size: 32,
              onChanged: (r) => setState(() => _stars = r),
            ),
            const SizedBox(height: AppSpacing.sm),
            AppTextField(controller: _titleCtrl, label: 'Headline (Optional)'),
            const SizedBox(height: AppSpacing.sm),
            AppTextField(
              controller: _commentCtrl,
              label: 'Feedback (Optional)',
              maxLines: 3,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _submitting ? null : () => Navigator.of(context).pop(false),
          child: const Text('Close'),
        ),
        AppButton(
          label: 'Submit',
          expand: false,
          height: 40,
          isLoading: _submitting,
          onPressed: () async {
            setState(() => _submitting = true);
            try {
              await context.read<NotificationsReviewsRepository>().submitReview(
                    bookingId: widget.bookingId,
                    rating: _stars,
                    reviewTitle: _titleCtrl.text,
                    comment: _commentCtrl.text,
                  );
              if (context.mounted) Navigator.of(context).pop(true);
            } catch (e) {
              if (mounted) setState(() => _submitting = false);
              if (context.mounted) AppFeedback.showError(context, e);
            }
          },
        ),
      ],
    );
  }
}
