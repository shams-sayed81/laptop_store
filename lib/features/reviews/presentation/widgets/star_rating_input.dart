import 'package:flutter/material.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../l10n/app_localizations.dart';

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
            _label(context, rating.toInt()),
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

  String _label(BuildContext context, int r) {
    final l10n = AppLocalizations.of(context)!;
    switch (r) {
      case 1: return l10n.ratingPoor;
      case 2: return l10n.ratingFair;
      case 3: return l10n.ratingGood;
      case 4: return l10n.ratingGreat;
      case 5: return l10n.ratingExcellent;
      default: return l10n.tapAStarToRate;
    }
  }
}
