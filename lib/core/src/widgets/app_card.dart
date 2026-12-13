import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

/// Premium rounded elevated card with semantic border, tactile press scale, and optional gradient.
class AppCard extends StatefulWidget {
  const AppCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(AppSpacing.md),
    this.margin = EdgeInsets.zero,
    this.borderColor,
    this.backgroundColor,
    this.gradient,
    this.borderRadius,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;
  final Color? borderColor;
  final Color? backgroundColor;
  final Gradient? gradient;
  final double? borderRadius;

  @override
  State<AppCard> createState() => _AppCardState();
}

class _AppCardState extends State<AppCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final r = BorderRadius.circular(widget.borderRadius ?? AppSpacing.radiusLg);

    final card = AnimatedScale(
      scale: (_pressed && widget.onTap != null) ? 0.985 : 1.0,
      duration: const Duration(milliseconds: 110),
      curve: Curves.easeOutCubic,
      child: Container(
        margin: widget.margin,
        decoration: BoxDecoration(
          color: widget.gradient == null ? (widget.backgroundColor ?? c.card) : null,
          gradient: widget.gradient,
          borderRadius: r,
          border: Border.all(
            color: widget.borderColor ??
                (widget.gradient != null ? Colors.transparent : c.border),
            width: 1,
          ),
          boxShadow: widget.gradient != null
              ? [
                  BoxShadow(
                    color: c.primary.withValues(alpha: 0.22),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ]
              : AppSpacing.softShadow(context),
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: r,
          child: InkWell(
            onTap: widget.onTap,
            onHighlightChanged: (v) {
              if (widget.onTap != null && mounted) {
                setState(() => _pressed = v);
              }
            },
            borderRadius: r,
            splashColor: (widget.gradient != null ? Colors.white : c.primary)
                .withValues(alpha: 0.08),
            child: Padding(
              padding: widget.padding,
              child: widget.child,
            ),
          ),
        ),
      ),
    );

    return card;
  }
}
