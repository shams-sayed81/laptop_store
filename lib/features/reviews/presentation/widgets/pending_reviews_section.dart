import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../core/widgets/glow_container.dart';
import '../../../../l10n/app_localizations.dart';
import '../cubit/pending_reviews_cubit.dart';
import '../cubit/pending_reviews_state.dart';
import '../../domain/entities/pending_review.dart';

/// Reusable section that shows all products waiting to be reviewed.
/// Embed in Profile or Orders pages.
class PendingReviewsSection extends StatefulWidget {
  const PendingReviewsSection({super.key});

  @override
  State<PendingReviewsSection> createState() => _PendingReviewsSectionState();
}

class _PendingReviewsSectionState extends State<PendingReviewsSection> {
  @override
  void initState() {
    super.initState();
    context.read<PendingReviewsCubit>().loadPendingReviews();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final activeColor = isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent;

    return BlocBuilder<PendingReviewsCubit, PendingReviewsState>(
      builder: (context, state) {
        if (state is PendingReviewsLoaded && state.items.isNotEmpty) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Section header
              Row(
                children: [
                  Icon(Icons.rate_review_rounded, size: 18, color: activeColor),
                  const SizedBox(width: 8),
                  Text(
                    AppLocalizations.of(context)!.pendingReviews,
                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: DesignSystem.warning.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: DesignSystem.warning, width: 1),
                    ),
                    child: Text(
                      '${state.items.length}',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: DesignSystem.warning,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Loyalty incentive banner
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  gradient: isDark ? DesignSystem.darkPurpleGradient : DesignSystem.lightPrimaryGradient,
                  borderRadius: DesignSystem.borderM,
                ),
                child: Row(
                  children: [
                    const Icon(Icons.bolt_rounded, size: 16, color: Colors.white),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        AppLocalizations.of(context)!.earnLoyaltyPointsIncentive(50),
                        style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),

              // Horizontal scroll of pending cards
              SizedBox(
                height: 180,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: state.items.length,
                  itemBuilder: (context, index) {
                    final item = state.items[index];
                    final difference = DateTime.now().difference(item.orderDate);
                    final days = difference.inDays > 0 ? difference.inDays : 1;
                    final dateStr = '${days}d';

                    return Container(
                      width: 160,
                      margin: const EdgeInsets.only(right: 12),
                      child: GlowContainer(
                        blurRadius: 8,
                        glowColor: isDark
                            ? DesignSystem.darkPrimary.withOpacity(0.04)
                            : Colors.black.withOpacity(0.02),
                        borderRadius: DesignSystem.borderL,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Product image
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                              child: Image.network(
                                item.laptopImageUrl,
                                width: double.infinity,
                                height: 90,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Container(
                                  height: 90,
                                  color: isDark ? DesignSystem.darkSurface : Colors.grey.shade100,
                                  child: const Icon(Icons.laptop_mac_rounded, size: 36),
                                ),
                              ),
                            ),

                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(10, 8, 10, 0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.brand,
                                      style: TextStyle(
                                        fontSize: 10,
                                        color: activeColor,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      item.laptopName,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      AppLocalizations.of(context)!.orderedDate(dateStr),
                                      style: TextStyle(
                                        fontSize: 9,
                                        color: isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            InkWell(
                              onTap: () {
                                final uri = Uri(
                                  path: '/review/${item.laptopId}',
                                  queryParameters: {
                                    'orderId': item.orderId,
                                    'itemId': item.itemId,
                                    'laptopName': item.laptopName,
                                    'imageUrl': item.laptopImageUrl,
                                  },
                                );
                                context.push(uri.toString());
                              },
                              child: CustomPaint(
                                size: const Size(double.infinity, 28),
                                painter: StripedWarningPainter(
                                  stripeColor1: const Color(0xFFCCFF00), // neon lime
                                  stripeColor2: const Color(0xFF080B10), // black
                                  stripeWidth: 8.0,
                                ),
                                child: Container(
                                  height: 28,
                                  width: double.infinity,
                                  alignment: Alignment.center,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: DesignSystem.error,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      AppLocalizations.of(context)!.reviewDueInDays(_getDueDays(item)),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 8,
                                        fontWeight: FontWeight.w900,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
            ],
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  int _getDueDays(PendingReview item) {
    if (item.orderId == 'ORD-DEMO001') return 1;
    if (item.orderId == 'ORD-DEMO002') return 2;
    final daysSinceOrder = DateTime.now().difference(item.orderDate).inDays;
    if (daysSinceOrder <= 5) {
      final due = 6 - daysSinceOrder;
      return due > 0 ? due : 1;
    } else {
      final due = 14 - daysSinceOrder;
      return due > 0 ? due : 2;
    }
  }
}

class StripedWarningPainter extends CustomPainter {
  final Color stripeColor1;
  final Color stripeColor2;
  final double stripeWidth;

  StripedWarningPainter({
    required this.stripeColor1,
    required this.stripeColor2,
    this.stripeWidth = 8.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    // Fill background with stripeColor1 (neon lime)
    paint.color = stripeColor1;
    canvas.drawRect(Offset.zero & size, paint);

    // Draw diagonal stripes with stripeColor2 (black)
    paint.color = stripeColor2;

    final double step = stripeWidth * 2;
    final path = Path();
    for (double x = -size.height; x < size.width + size.height; x += step) {
      path.moveTo(x, 0);
      path.lineTo(x + stripeWidth, 0);
      path.lineTo(x + stripeWidth - size.height, size.height);
      path.lineTo(x - size.height, size.height);
      path.close();
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant StripedWarningPainter oldDelegate) {
    return oldDelegate.stripeColor1 != stripeColor1 ||
        oldDelegate.stripeColor2 != stripeColor2 ||
        oldDelegate.stripeWidth != stripeWidth;
  }
}
