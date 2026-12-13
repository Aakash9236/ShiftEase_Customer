import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../utils/formatters.dart';

/// Semantic pill badge mapping backend approval, booking, KYC, and payment states cleanly.
class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    required this.status,
    this.customLabel,
    this.compact = false,
    this.onGradient = false,
  });

  final String status;
  final String? customLabel;
  final bool compact;
  final bool onGradient;

  /// Resolves the exact semantic status color for badges and booking timelines.
  static Color colorForStatus(BuildContext context, String status) {
    final c = context.colors;
    final normalized = status.toUpperCase();

    if ({
      'PENDING',
      'REQUESTED',
      'SEARCHING_PARTNER',
      'SUBMITTED',
      'UNDER_REVIEW',
      'AUTHORIZED',
      'EXPIRING_SOON',
      'ACTION_REQUIRED',
      'DRAFT',
    }.contains(normalized)) {
      return c.statusPending;
    }

    if (normalized == 'ACCEPTED') {
      return c.statusAccepted;
    }

    if ({
      'ASSIGNED',
      'OFFERED',
      'SCHEDULED',
      'CONFIRMED',
      'WORK',
    }.contains(normalized)) {
      return c.statusAssigned;
    }

    if ({
      'PARTNER_ON_THE_WAY',
      'ON_THE_WAY',
      'EN_ROUTE',
    }.contains(normalized)) {
      return c.statusOnTheWay;
    }

    if (normalized == 'ARRIVED') {
      return c.statusArrived;
    }

    if ({
      'IN_PROGRESS',
      'STARTED',
    }.contains(normalized)) {
      return c.statusInProgress;
    }

    if ({
      'COMPLETED',
      'APPROVED',
      'VERIFIED',
      'ACTIVE',
      'CAPTURED',
      'PROCESSED',
      'ONLINE',
    }.contains(normalized)) {
      return c.statusCompleted;
    }

    if ({
      'CANCELLED',
      'REJECTED',
      'SUSPENDED',
      'FAILED',
      'EXPIRED',
      'REVOKED',
      'TERMINATED',
      'BLOCKED',
    }.contains(normalized)) {
      return c.statusCancelled;
    }

    if ({
      'REFUNDED',
      'PARTIALLY_REFUNDED',
      'OFFLINE',
      'INACTIVE',
      'OTHER',
    }.contains(normalized)) {
      return c.statusRefunded;
    }

    if (normalized == 'HOME') {
      return c.primary;
    }

    return c.textSecondary;
  }

  @override
  Widget build(BuildContext context) {
    final tone = colorForStatus(context, status);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 10,
        vertical: compact ? 3 : 5,
      ),
      decoration: BoxDecoration(
        color: onGradient ? Colors.white.withValues(alpha: 0.2) : tone.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(
          color: onGradient ? Colors.white.withValues(alpha: 0.45) : tone.withValues(alpha: 0.35),
        ),
      ),
      child: Text(
        customLabel ?? AppFormatters.humanStatus(status),
        style: TextStyle(
          fontSize: compact ? 11 : 12,
          fontWeight: FontWeight.w600,
          color: onGradient ? Colors.white : tone,
        ),
      ),
    );
  }
}
