import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

enum AppButtonVariant { primary, secondary, outline, danger, success }

/// Production button with consistent loading state, hover/pressed colors, and double-tap protection.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.variant = AppButtonVariant.primary,
    this.icon,
    this.expand = true,
    this.height = 48,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final AppButtonVariant variant;
  final IconData? icon;
  final bool expand;
  final double height;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final effectivePressed = isLoading ? null : onPressed;
    final isOutlinedStyle =
        variant == AppButtonVariant.secondary || variant == AppButtonVariant.outline;

    final Color bg;
    final Color hoverBg;
    final Color fg;
    BorderSide? side;

    switch (variant) {
      case AppButtonVariant.primary:
        bg = c.primary;
        hoverBg = c.primaryHover;
        fg = c.onPrimary;
      case AppButtonVariant.secondary:
        bg = c.surface;
        hoverBg = c.primary.withValues(alpha: 0.06);
        fg = c.primary;
        side = BorderSide(color: c.primary, width: 1.4);
      case AppButtonVariant.outline:
        bg = c.surface;
        hoverBg = c.primary.withValues(alpha: 0.06);
        fg = c.primary;
        side = BorderSide(color: c.primary, width: 1.2);
      case AppButtonVariant.danger:
        bg = c.danger;
        hoverBg = c.danger.withValues(alpha: 0.9);
        fg = c.onDanger;
      case AppButtonVariant.success:
        bg = c.success;
        hoverBg = c.success.withValues(alpha: 0.9);
        fg = c.onSuccess;
    }

    final child = isLoading
        ? SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2.2,
              valueColor: AlwaysStoppedAnimation<Color>(fg),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 18, color: effectivePressed == null ? c.disabled : fg),
                const SizedBox(width: AppSpacing.xs),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          );

    return SizedBox(
      height: height,
      width: expand ? double.infinity : null,
      child: ElevatedButton(
        onPressed: effectivePressed,
        style: ButtonStyle(
          elevation: const WidgetStatePropertyAll(0),
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return isOutlinedStyle
                  ? c.surface
                  : c.disabled.withValues(alpha: 0.25);
            }
            if (states.contains(WidgetState.hovered) ||
                states.contains(WidgetState.pressed)) {
              return hoverBg;
            }
            return bg;
          }),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) return c.disabled;
            return fg;
          }),
          overlayColor: WidgetStatePropertyAll(
            isOutlinedStyle
                ? c.primary.withValues(alpha: 0.08)
                : c.primaryHover.withValues(alpha: 0.2),
          ),
          side: side == null
              ? null
              : WidgetStateProperty.resolveWith((states) {
                  if (states.contains(WidgetState.disabled)) {
                    return BorderSide(
                      color: c.disabled.withValues(alpha: 0.4),
                      width: side!.width,
                    );
                  }
                  return side;
                }),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            ),
          ),
          textStyle: const WidgetStatePropertyAll(
            TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          ),
        ),
        child: child,
      ),
    );
  }
}
