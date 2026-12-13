import 'package:customer_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../home/bloc/customer_cubits.dart';
import '../../bookings/data/customer_bookings_repository.dart';
import '../data/customer_payments_repository.dart';

class PaymentCheckoutScreen extends StatefulWidget {
  const PaymentCheckoutScreen({super.key, required this.bookingId});

  final String bookingId;

  @override
  State<PaymentCheckoutScreen> createState() => _PaymentCheckoutScreenState();
}

class _PaymentCheckoutScreenState extends State<PaymentCheckoutScreen> {
  String _method = 'ONLINE_RAZORPAY';
  bool _processing = false;
  bool _loading = true;
  Object? _error;
  BookingModel? _booking;

  static const _methods = [
    (
      code: 'ONLINE_RAZORPAY',
      title: 'Online (Cards / Netbanking)',
      subtitle: 'Visa, Mastercard, RuPay & Internet Banking',
      icon: Icons.credit_card_rounded,
    ),
    (
      code: 'UPI',
      title: 'UPI Instant Pay',
      subtitle: 'GPay, PhonePe, Paytm, BHIM UPI',
      icon: Icons.qr_code_scanner_rounded,
    ),
    (
      code: 'WALLET',
      title: 'Digital Wallet',
      subtitle: 'Pay quickly with linked wallet balance',
      icon: Icons.account_balance_wallet_outlined,
    ),
    (
      code: 'CASH_ON_DELIVERY',
      title: 'Cash on Completion',
      subtitle: 'Pay partner securely after job is done',
      icon: Icons.payments_outlined,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _loadBooking();
  }

  Future<void> _loadBooking() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final b = await context
          .read<CustomerBookingsRepository>()
          .getBookingById(widget.bookingId);
      if (mounted) {
        setState(() {
          _booking = b;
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

  Future<void> _payAndCapture(double totalFare) async {
    if (_processing) return;
    setState(() => _processing = true);
    try {
      final repo = context.read<CustomerPaymentsRepository>();
      final idempKey =
          'cust_${widget.bookingId}_${DateTime.now().millisecondsSinceEpoch}';
      final initiated = await repo.initiatePayment(
        bookingId: widget.bookingId,
        paymentMethod: _method,
        idempotencyKey: idempKey,
        amount: totalFare,
      );

      if (_method != 'CASH_ON_DELIVERY') {
        await repo.capturePayment(initiated.id);
      }

      if (!mounted) return;
      context.read<BookingsListCubit>().load(page: 1);
      context.read<HomeCatalogCubit>().loadAll();
      AppFeedback.showSuccess(
        context,
        _method == 'CASH_ON_DELIVERY'
            ? 'Cash payment preference recorded!'
            : 'Payment captured successfully!',
      );
      context.go('/bookings/${widget.bookingId}');
    } catch (e) {
      if (mounted) AppFeedback.showError(context, e);
    } finally {
      if (mounted) setState(() => _processing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return Scaffold(
      appBar: AppBar(
        leading: AppBackButton(fallbackRouteCallback: () => context.go('/home')),
        title: const Text('Checkout & Payment'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Icon(Icons.lock_outline_rounded, size: 20, color: c.success),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: _loading
              ? const LoadingShimmerList()
              : _error != null || _booking == null
                  ? ErrorRetryView(
                      error: _error ?? 'Unable to load booking',
                      onRetry: _loadBooking,
                    )
                  : Builder(
                      builder: (context) {
                        final booking = _booking!;
                        final total = booking.fareBreakdown?.totalFare ?? 0;
                        return ListView(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          children: [
                            StaggeredEntrance(
                              index: 0,
                              child: AppCard(
                                gradient: AppGradients.primary,
                                borderColor: Colors.transparent,
                                padding: const EdgeInsets.all(AppSpacing.lg),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Booking ${booking.bookingNumber}',
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(
                                                color:
                                                    Colors.white.withValues(alpha: 0.9),
                                              ),
                                        ),
                                        const Icon(
                                          Icons.verified_user_rounded,
                                          color: Colors.white,
                                          size: 20,
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: AppSpacing.xs),
                                    Text(
                                      AppFormatters.currency(total),
                                      style: Theme.of(context)
                                          .textTheme
                                          .headlineLarge
                                          ?.copyWith(color: Colors.white),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Total Payable (incl. applicable GST)',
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
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            const SectionHeader(
                              title: 'Select Payment Method',
                              icon: Icons.payment_rounded,
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            ...List.generate(_methods.length, (i) {
                              final m = _methods[i];
                              final selected = _method == m.code;
                              return StaggeredEntrance(
                                index: i + 1,
                                child: Padding(
                                  padding:
                                      const EdgeInsets.only(bottom: AppSpacing.xs),
                                  child: AppCard(
                                    backgroundColor: selected
                                        ? c.primary.withValues(alpha: 0.04)
                                        : null,
                                    borderColor: selected ? c.primary : null,
                                    onTap: () => setState(() => _method = m.code),
                                    child: Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.all(10),
                                          decoration: BoxDecoration(
                                            color: (selected ? c.primary : c.icon)
                                                .withValues(alpha: 0.1),
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: Icon(
                                            m.icon,
                                            color: selected ? c.primary : c.icon,
                                          ),
                                        ),
                                        const SizedBox(width: AppSpacing.sm),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                m.title,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleSmall,
                                              ),
                                              Text(
                                                m.subtitle,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodySmall,
                                              ),
                                            ],
                                          ),
                                        ),
                                        Icon(
                                          selected
                                              ? Icons.radio_button_checked
                                              : Icons.radio_button_off,
                                          color: selected ? c.primary : c.disabled,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }),
                            const SizedBox(height: AppSpacing.lg),
                            AppButton(
                              label: _method == 'CASH_ON_DELIVERY'
                                  ? 'Confirm Cash Payment'
                                  : 'Pay ${AppFormatters.currency(total)}',
                              icon: Icons.lock_rounded,
                              isLoading: _processing,
                              onPressed: () => _payAndCapture(total),
                            ),
                          ],
                        );
                      },
                    ),
        ),
      ),
    );
  }
}
