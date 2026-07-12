import 'package:flutter/material.dart';
import '../theme/design_system.dart';

class RatingWidget extends StatelessWidget {
  final double rating;
  final int count;
  final double size;
  final bool showText;

  const RatingWidget({
    super.key,
    required this.rating,
    required this.count,
    this.size = 14.0,
    this.showText = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          Icons.star_rounded,
          color: DesignSystem.gold,
          size: size + 2,
        ),
        const SizedBox(width: 4),
        Text(
          rating.toStringAsFixed(1),
          style: theme.textTheme.labelLarge?.copyWith(
            fontSize: size,
            fontWeight: FontWeight.bold,
            color: isDark ? DesignSystem.darkTextPrimary : DesignSystem.lightTextPrimary,
          ),
        ),
        if (showText) ...[
          const SizedBox(width: 4),
          Text(
            '($count)',
            style: theme.textTheme.bodySmall?.copyWith(
              fontSize: size * 0.9,
              color: isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted,
            ),
          ),
        ],
      ],
    );
  }
}
