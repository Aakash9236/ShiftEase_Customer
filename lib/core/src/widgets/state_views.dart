import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';

import '../bloc/core_bloc.dart';
import '../errors/app_exception.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import 'app_button.dart';
import 'app_card.dart';
import 'server_config_sheet.dart';

/// Skeleton shimmer list shown during async API fetches.
class LoadingShimmerList extends StatelessWidget {
  const LoadingShimmerList({
    super.key,
    this.itemCount = 4,
    this.itemHeight = 96,
  });

  final int itemCount;
  final double itemHeight;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(AppSpacing.md),
      itemCount: itemCount,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
      itemBuilder: (_, _) {
        return Shimmer.fromColors(
          baseColor: c.shimmerBase,
          highlightColor: c.shimmerHighlight,
          child: Container(
            height: itemHeight,
            decoration: BoxDecoration(
              color: c.card,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            ),
          ),
        );
      },
    );
  }
}

/// Clean empty state presentation with optional CTA action.
class EmptyStateView extends StatelessWidget {
  const EmptyStateView({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 380),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: c.primary.withValues(alpha: 0.08),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 36, color: c.primary),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              if (actionLabel != null && onAction != null) ...[
                const SizedBox(height: AppSpacing.lg),
                AppButton(
                  label: actionLabel!,
                  onPressed: onAction,
                  expand: false,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Actionable error view handling Network, Timeout, Forbidden, NotFound, and 422 Validation issues.
class ErrorRetryView extends StatelessWidget {
  const ErrorRetryView({
    super.key,
    required this.error,
    this.onRetry,
  });

  final Object error;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final AppException? ex = error is AppException ? error as AppException : null;

    final IconData icon;
    final String title;
    final String message = ex?.message ?? error.toString();

    if (ex is NetworkException) {
      icon = Icons.wifi_off_rounded;
      title = 'Connection Issue';
    } else if (ex is TimeoutException) {
      icon = Icons.timer_off_outlined;
      title = 'Request Timed Out';
    } else if (ex is ForbiddenException) {
      icon = Icons.lock_outline_rounded;
      title = 'Access Restricted';
    } else if (ex is NotFoundException) {
      icon = Icons.search_off_rounded;
      title = 'Not Found';
    } else if (ex is ValidationException) {
      icon = Icons.error_outline_rounded;
      title = 'Please Check Input';
    } else {
      icon = Icons.warning_amber_rounded;
      title = 'Something Went Wrong';
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: AppCard(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: c.danger.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: 32, color: c.danger),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                if (ex != null && ex.issues.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.sm),
                  ...ex.issues.map(
                    (i) => Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        '${i.field.isNotEmpty ? "${i.field}: " : ""}${i.message}',
                        style: TextStyle(fontSize: 12, color: c.danger),
                      ),
                    ),
                  ),
                ],
                if (onRetry != null) ...[
                  const SizedBox(height: AppSpacing.lg),
                  AppButton(
                    label: 'Try Again',
                    icon: Icons.refresh_rounded,
                    onPressed: onRetry,
                    expand: false,
                  ),
                ],
                if ((ex is TimeoutException || ex is NetworkException) &&
                    _hasCoreServices(context)) ...[
                  const SizedBox(height: AppSpacing.xs),
                  TextButton.icon(
                    onPressed: () async {
                      await ServerConfigSheet.show(context);
                      if (context.mounted) onRetry?.call();
                    },
                    icon: const Icon(Icons.settings_ethernet_rounded, size: 18),
                    label: const Text('Server Settings'),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  static bool _hasCoreServices(BuildContext context) {
    try {
      context.read<CoreServices>();
      return true;
    } catch (_) {
      return false;
    }
  }
}

/// Top banner shown when live socket/connection is offline or reconnecting.
class OfflineBanner extends StatelessWidget {
  const OfflineBanner({
    super.key,
    required this.visible,
    this.message = 'Offline or reconnecting live updates...',
  });

  final bool visible;
  final String message;

  @override
  Widget build(BuildContext context) {
    if (!visible) return const SizedBox.shrink();
    final c = context.colors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: c.warning.withValues(alpha: 0.14),
        border: Border(
          bottom: BorderSide(color: c.warning.withValues(alpha: 0.3)),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: 6),
          child: Row(
            children: [
              Icon(Icons.cloud_off_rounded, size: 16, color: c.warning),
              const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: Text(
                  message,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: isDark ? c.warning : c.textPrimary,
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
