import 'package:customer_app/core/core.dart';
import 'package:flutter/material.dart';

/// Shared fare breakdown presentation used across Estimate Preview and Booking Detail.
class FareSummaryCard extends StatelessWidget {
  const FareSummaryCard({
    super.key,
    required this.baseFare,
    required this.distanceFare,
    required this.itemsFare,
    required this.inventoryVolumeFare,
    required this.laborCharge,
    required this.floorCharge,
    required this.packingCharge,
    required this.surgeCharge,
    required this.discountAmount,
    required this.taxesAndFees,
    required this.totalFare,
    this.couponCode,
  });

  factory FareSummaryCard.fromEstimate(FareEstimateModel e) => FareSummaryCard(
        baseFare: e.baseFare,
        distanceFare: e.distanceFare,
        itemsFare: e.itemsFare,
        inventoryVolumeFare: e.inventoryVolumeFare,
        laborCharge: e.laborCharge,
        floorCharge: e.floorCharge,
        packingCharge: e.packingCharge,
        surgeCharge: e.surgeCharge,
        discountAmount: e.discountAmount,
        taxesAndFees: e.taxesAndFees,
        totalFare: e.totalFare,
        couponCode: e.appliedCoupon?.couponCode,
      );

  factory FareSummaryCard.fromBreakdown(FareBreakdownModel b) => FareSummaryCard(
        baseFare: b.baseFare,
        distanceFare: b.distanceFare,
        itemsFare: b.itemsFare,
        inventoryVolumeFare: b.inventoryVolumeFare,
        laborCharge: b.laborCharge,
        floorCharge: b.floorCharge,
        packingCharge: b.packingCharge,
        surgeCharge: b.surgeCharge,
        discountAmount: b.discountAmount,
        taxesAndFees: b.taxesAndFees,
        totalFare: b.totalFare,
      );

  final double baseFare;
  final double distanceFare;
  final double itemsFare;
  final double inventoryVolumeFare;
  final double laborCharge;
  final double floorCharge;
  final double packingCharge;
  final double surgeCharge;
  final double discountAmount;
  final double taxesAndFees;
  final double totalFare;
  final String? couponCode;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Fare Breakdown', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm),
          if (baseFare > 0) _row('Base Fare', AppFormatters.currency(baseFare)),
          if (itemsFare > 0) _row('Services Subtotal', AppFormatters.currency(itemsFare)),
          if (distanceFare > 0) _row('Distance Charge', AppFormatters.currency(distanceFare)),
          if (inventoryVolumeFare > 0)
            _row('Inventory Volume Charge', AppFormatters.currency(inventoryVolumeFare)),
          if (packingCharge > 0) _row('Packing Materials', AppFormatters.currency(packingCharge)),
          if (laborCharge > 0) _row('Helper Labor', AppFormatters.currency(laborCharge)),
          if (floorCharge > 0) _row('Floor Handling', AppFormatters.currency(floorCharge)),
          if (surgeCharge > 0) _row('Peak Surge', AppFormatters.currency(surgeCharge)),
          if (discountAmount > 0)
            _row(
              couponCode != null ? 'Coupon ($couponCode)' : 'Discount',
              '-${AppFormatters.currency(discountAmount)}',
              valueColor: c.success,
            ),
          _row('Taxes & Fees (GST)', AppFormatters.currency(taxesAndFees)),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: AppSpacing.xs),
            child: Divider(),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xs,
            ),
            decoration: BoxDecoration(
              color: c.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Total Payable', style: Theme.of(context).textTheme.titleMedium),
                Text(
                  AppFormatters.currency(totalFare),
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(color: c.primary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(String label, String value, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(
            value,
            style: TextStyle(fontWeight: FontWeight.w600, color: valueColor),
          ),
        ],
      ),
    );
  }
}
