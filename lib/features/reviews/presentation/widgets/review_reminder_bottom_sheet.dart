import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../l10n/app_localizations.dart';
import '../cubit/review_reminder_cubit.dart';
import '../../domain/entities/pending_review.dart';

/// Beautiful bottom sheet reminding the user they have items to review.
/// Shows at most 3 items. Appears once per session via [ReviewReminderCubit].
class ReviewReminderBottomSheet extends StatelessWidget {
  final List<PendingReview> items;

  const ReviewReminderBottomSheet({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final activeColor = isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent;
    final displayItems = items.take(3).toList();

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF0F172A) : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Drag handle
            Center(
              child: Container(
                width: 36,
                height: 4,
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: isDark ? DesignSystem.darkBorder : Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),

            // Loyalty badge pill
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF3CD),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: DesignSystem.warning, width: 1),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.bolt_rounded, size: 14, color: DesignSystem.warning),
                    const SizedBox(width: 4),
                    Text(
                      AppLocalizations.of(context)!.ptsPerReview(50),
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: DesignSystem.warning,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Title
            Text(
              AppLocalizations.of(context)!.reviewReminderTitle(items.length),
              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              AppLocalizations.of(context)!.reviewReminderSubtitle,
              style: TextStyle(
                fontSize: 13,
                color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 20),

            // Product list
            ...displayItems.map((item) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      item.laptopImageUrl,
                      width: 52,
                      height: 52,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        width: 52,
                        height: 52,
                        color: isDark ? DesignSystem.darkSurface : Colors.grey.shade100,
                        child: const Icon(Icons.laptop_mac_rounded, size: 24),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.brand,
                          style: TextStyle(
                            fontSize: 11,
                            color: activeColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          item.laptopName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: List.generate(5, (i) => Icon(
                      i < 4 ? Icons.star_border_rounded : Icons.star_border_rounded,
                      size: 14,
                      color: Colors.grey.shade400,
                    )),
                  ),
                ],
              ),
            )),

            if (items.length > 3)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(
                  AppLocalizations.of(context)!.moreItemsCount(items.length - 3),
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted,
                  ),
                ),
              ),

            const SizedBox(height: 8),

            // Action buttons
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () {
                  context.read<ReviewReminderCubit>().dismiss();
                  Navigator.pop(context);
                  final first = items.first;
                  final uri = Uri(
                    path: '/review/${first.laptopId}',
                    queryParameters: {
                      'orderId': first.orderId,
                      'itemId': first.itemId,
                      'laptopName': first.laptopName,
                      'imageUrl': first.laptopImageUrl,
                    },
                  );
                  context.push(uri.toString());
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: activeColor,
                  foregroundColor: isDark ? Colors.black : Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: DesignSystem.borderL),
                  elevation: 0,
                ),
                child: Text(
                  AppLocalizations.of(context)!.reviewNowButton,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: OutlinedButton(
                onPressed: () {
                  context.read<ReviewReminderCubit>().dismiss();
                  Navigator.pop(context);
                },
                style: OutlinedButton.styleFrom(
                  side: BorderSide(
                    color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder,
                  ),
                  shape: RoundedRectangleBorder(borderRadius: DesignSystem.borderL),
                ),
                child: Text(
                  AppLocalizations.of(context)!.maybeLaterButton,
                  style: TextStyle(
                    fontSize: 15,
                    color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
