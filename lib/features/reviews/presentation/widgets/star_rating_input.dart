import 'package:flutter/material.dart';
import '../../../../core/theme/design_system.dart';

/// Interactive 1–5 star rating input with animated feedback.
class StarRatingInput extends StatelessWidget {
  final double rating;
  final ValueChanged<double> onRatingChanged;
  final double starSize;

  const StarRatingInput({
    super.key,
    required this.rating,
    required this.onRatingChanged,
    this.starSize = 40,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(5, (index) {
            final starValue = index + 1;
            final filled = starValue <= rating;
            return GestureDetector(
              onTap: () => onRatingChanged(starValue.toDouble()),
              child: AnimatedScale(
                scale: filled ? 1.18 : 1.0,
                duration: const Duration(milliseconds: 150),
                curve: Curves.elasticOut,
                child: Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: Icon(
                    filled ? Icons.star_rounded : Icons.star_border_rounded,
                    color: filled
                        ? const Color(0xFFFFD700)
                        : (isDark ? DesignSystem.darkBorder : Colors.grey.shade300),
                    size: starSize,
                  ),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 6),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: Text(
            key: ValueKey(rating),
            _label(rating.toInt()),
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: rating > 0
                  ? const Color(0xFFFFD700)
                  : (isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted),
            ),
          ),
        ),
      ],
    );
  }

  String _label(int r) {
    switch (r) {
      case 1: return 'Poor — Not satisfied';
      case 2: return 'Fair — Below expectations';
      case 3: return 'Good — Meets expectations';
      case 4: return 'Great — Above expectations';
      case 5: return 'Excellent — Highly recommend!';
      default: return 'Tap a star to rate';
    }
  }
}
