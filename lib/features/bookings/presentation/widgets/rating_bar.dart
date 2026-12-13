import 'package:customer_app/core/core.dart';
import 'package:flutter/material.dart';

/// Reusable 1-5 star rating input or compact display widget.
class AppRatingBar extends StatelessWidget {
  const AppRatingBar({
    super.key,
    required this.rating,
    this.onChanged,
    this.size = 24,
  });

  final int rating;
  final ValueChanged<int>? onChanged;
  final double size;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        final star = index + 1;
        final filled = star <= rating;
        return IconButton(
          onPressed: onChanged != null ? () => onChanged!(star) : null,
          padding: const EdgeInsets.symmetric(horizontal: 2),
          constraints: const BoxConstraints(),
          icon: Icon(
            filled ? Icons.star_rounded : Icons.star_outline_rounded,
            size: size,
            color: filled ? c.accent : c.disabled,
          ),
        );
      }),
    );
  }
}
