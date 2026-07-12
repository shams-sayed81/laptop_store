import 'package:flutter/material.dart';
import '../../../../core/theme/design_system.dart';
import '../../domain/entities/user_review.dart';

enum ReviewItemStatus { waitingForReview, reviewed, reviewEdited }

class ReviewStatusBadge extends StatelessWidget {
  final ReviewItemStatus status;

  const ReviewStatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    late Color bg;
    late Color border;
    late Color textColor;
    late IconData icon;
    late String label;

    switch (status) {
      case ReviewItemStatus.waitingForReview:
        bg = DesignSystem.warning.withOpacity(0.12);
        border = DesignSystem.warning;
        textColor = DesignSystem.warning;
        icon = Icons.hourglass_top_rounded;
        label = 'Awaiting Review';
        break;
      case ReviewItemStatus.reviewed:
        bg = DesignSystem.success.withOpacity(0.12);
        border = DesignSystem.success;
        textColor = DesignSystem.success;
        icon = Icons.star_rounded;
        label = 'Reviewed';
        break;
      case ReviewItemStatus.reviewEdited:
        bg = const Color(0xFF3B82F6).withOpacity(0.12);
        border = const Color(0xFF3B82F6);
        textColor = const Color(0xFF3B82F6);
        icon = Icons.edit_rounded;
        label = 'Review Edited';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: border, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 11, color: textColor),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }

  /// Derives the badge status from a UserReview's [ReviewEditStatus].
  static ReviewItemStatus fromUserReview(UserReview review) {
    return review.status == ReviewEditStatus.reviewEdited
        ? ReviewItemStatus.reviewEdited
        : ReviewItemStatus.reviewed;
  }
}
