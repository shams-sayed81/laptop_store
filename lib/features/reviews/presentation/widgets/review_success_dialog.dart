import 'package:flutter/material.dart';
import '../../../../core/mock/mock_database.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../l10n/app_localizations.dart';

/// Animated dialog shown after a review is successfully submitted.
/// Displays a scale-in checkmark, points awarded, and updated balance.
class ReviewSuccessDialog extends StatefulWidget {
  final int pointsAwarded;

  const ReviewSuccessDialog({super.key, this.pointsAwarded = 50});

  @override
  State<ReviewSuccessDialog> createState() => _ReviewSuccessDialogState();
}

class _ReviewSuccessDialogState extends State<ReviewSuccessDialog>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnim;
  late final Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _scaleAnim = CurvedAnimation(parent: _controller, curve: Curves.elasticOut);
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final activeColor = isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent;

    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: FadeTransition(
        opacity: _fadeAnim,
        child: ScaleTransition(
          scale: _scaleAnim,
          child: Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF0F172A) : Colors.white,
              borderRadius: DesignSystem.borderXXL,
              boxShadow: [
                BoxShadow(
                  color: DesignSystem.success.withOpacity(0.15),
                  blurRadius: 40,
                  spreadRadius: 4,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Animated checkmark
                Container(
                  width: 88,
                  height: 88,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        DesignSystem.success.withOpacity(0.8),
                        DesignSystem.success,
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: DesignSystem.success.withOpacity(0.4),
                        blurRadius: 24,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.check_rounded,
                    color: Colors.white,
                    size: 48,
                  ),
                ),
                const SizedBox(height: 20),

                Text(
                  AppLocalizations.of(context)!.reviewSubmittedTitle,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 6),
                Text(
                  AppLocalizations.of(context)!.thankYouSharingExperience,
                  style: TextStyle(
                    fontSize: 13,
                    color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
                    height: 1.4,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),

                // Points awarded card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        const Color(0xFFFFD700).withOpacity(0.12),
                        const Color(0xFFFFA500).withOpacity(0.06),
                      ],
                    ),
                    borderRadius: DesignSystem.borderL,
                    border: Border.all(
                      color: const Color(0xFFFFD700).withOpacity(0.4),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.workspace_premium_rounded,
                        color: Color(0xFFFFD700),
                        size: 28,
                      ),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppLocalizations.of(context)!.pointsEarnedValue(widget.pointsAwarded),
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                              color: Color(0xFFFFD700),
                            ),
                          ),
                          Text(
                            AppLocalizations.of(context)!.newLoyaltyBalance(MockDatabase.loyaltyPoints),
                            style: TextStyle(
                              fontSize: 11,
                              color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: activeColor,
                      foregroundColor: isDark ? Colors.black : Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: DesignSystem.borderL),
                      elevation: 0,
                    ),
                    child: Text(
                      AppLocalizations.of(context)!.doneButton,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
