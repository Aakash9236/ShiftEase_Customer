import 'package:customer_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../catalog/data/catalog_repository.dart';

/// Reusable promo coupon input with live validation against `/services/coupons/validate`
/// paired alongside the screen's fare estimation button.
class CouponInputRow extends StatefulWidget {
  const CouponInputRow({
    super.key,
    required this.controller,
    required this.estimateLabel,
    required this.estimating,
    required this.onEstimate,
    required this.resolveOrderAmount,
    this.label = 'Coupon Code (Optional)',
  });

  final TextEditingController controller;
  final String estimateLabel;
  final bool estimating;
  final VoidCallback onEstimate;
  final double Function() resolveOrderAmount;
  final String label;

  @override
  State<CouponInputRow> createState() => _CouponInputRowState();
}

class _CouponInputRowState extends State<CouponInputRow> {
  bool _validating = false;
  CouponValidationModel? _applied;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onTextChanged);
    super.dispose();
  }

  void _onTextChanged() {
    if (_applied != null &&
        widget.controller.text.trim().toUpperCase() != _applied!.couponCode) {
      setState(() => _applied = null);
    }
  }

  Future<void> _validateCoupon() async {
    final code = widget.controller.text.trim().toUpperCase();
    if (code.isEmpty) {
      AppFeedback.showInfo(context, 'Enter a coupon code first.');
      return;
    }
    setState(() => _validating = true);
    try {
      final result = await context.read<CatalogRepository>().validateCoupon(
            couponCode: code,
            bookingAmount: widget.resolveOrderAmount(),
          );
      if (!mounted) return;
      widget.controller.text = result.couponCode;
      setState(() => _applied = result);
      AppFeedback.showSuccess(
        context,
        'Coupon ${result.couponCode} applied (-${AppFormatters.currency(result.discountAmount)}).',
      );
    } catch (e) {
      if (mounted) {
        setState(() => _applied = null);
        AppFeedback.showError(context, e);
      }
    } finally {
      if (mounted) setState(() => _validating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: AppTextField(
                controller: widget.controller,
                label: widget.label,
                prefixIcon: Icons.local_offer_outlined,
                textCapitalization: TextCapitalization.characters,
                suffixIcon: TextButton(
                  onPressed: _validating ? null : _validateCoupon,
                  child: _validating
                      ? const SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Apply'),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            AppButton(
              label: widget.estimateLabel,
              variant: AppButtonVariant.secondary,
              expand: false,
              isLoading: widget.estimating,
              onPressed: widget.onEstimate,
            ),
          ],
        ),
        if (_applied != null) ...[
          const SizedBox(height: 6),
          Row(
            children: [
              Icon(Icons.check_circle_outline_rounded, size: 16, color: c.success),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  '${_applied!.couponCode} (${_applied!.discountType}) • Saves ${AppFormatters.currency(_applied!.discountAmount)} before tax',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: c.success,
                  ),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}
