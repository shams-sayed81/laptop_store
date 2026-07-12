import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../core/widgets/custom_scaffold.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/glow_container.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/mock/mock_database.dart';
import '../../../../l10n/app_localizations.dart';

class RewardItem {
  final String title;
  final int cost;
  final String description;
  final String code;
  final IconData icon;

  RewardItem({
    required this.title,
    required this.cost,
    required this.description,
    required this.code,
    required this.icon,
  });
}

class PointsHistory {
  final String activity;
  final int points;
  final DateTime date;
  final bool isEarned;

  PointsHistory({
    required this.activity,
    required this.points,
    required this.date,
    required this.isEarned,
  });
}

class LoyaltyRewardsPage extends StatefulWidget {
  const LoyaltyRewardsPage({super.key});

  @override
  State<LoyaltyRewardsPage> createState() => _LoyaltyRewardsPageState();
}

class _LoyaltyRewardsPageState extends State<LoyaltyRewardsPage> {
  int get _userPoints => MockDatabase.loyaltyPoints;
  final String _currentTier = 'Gold'; // Silver, Gold, Platinum
  final int _pointsNeededForNextTier = 3000;

  late final List<RewardItem> _availableRewards;

  List<PointsHistory> get _pointsHistory {
    return MockDatabase.pointsHistory.map((h) {
      return PointsHistory(
        activity: h['activity'] as String,
        points: h['points'] as int,
        date: h['date'] as DateTime,
        isEarned: h['isEarned'] as bool,
      );
    }).toList();
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _availableRewards = [
      RewardItem(
        title: AppLocalizations.of(context)!.rewardTitle1,
        cost: 150,
        description: AppLocalizations.of(context)!.rewardDesc1,
        code: 'LUXE10V',
        icon: Icons.confirmation_number_outlined,
      ),
      RewardItem(
        title: AppLocalizations.of(context)!.rewardTitle2,
        cost: 80,
        description: AppLocalizations.of(context)!.rewardDesc2,
        code: 'EXPRESSFREE',
        icon: Icons.local_shipping_outlined,
      ),
      RewardItem(
        title: AppLocalizations.of(context)!.rewardTitle3,
        cost: 600,
        description: AppLocalizations.of(context)!.rewardDesc3,
        code: 'VOLTCRED50',
        icon: Icons.card_giftcard_rounded,
      ),
      RewardItem(
        title: AppLocalizations.of(context)!.rewardTitle4,
        cost: 1200,
        description: AppLocalizations.of(context)!.rewardDesc4,
        code: 'EXTWARR1Y',
        icon: Icons.shield_outlined,
      ),
    ];
  }

  void _redeemReward(RewardItem reward) {
    if (_userPoints < reward.cost) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.insufficientPoints(reward.title, reward.cost - _userPoints)),
          backgroundColor: DesignSystem.error,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (dialogCtx) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return AlertDialog(
          backgroundColor: isDark ? const Color(0xFF0F172A) : Colors.white,
          title: Text(AppLocalizations.of(context)!.confirmRedemption),
          content: Text(AppLocalizations.of(context)!.confirmRedemptionMessage(reward.title, reward.cost)),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogCtx).pop(),
              child: Text(AppLocalizations.of(context)!.cancel),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(dialogCtx).pop();
                setState(() {
                  MockDatabase.loyaltyPoints -= reward.cost;
                  MockDatabase.pointsHistory.insert(
                    0,
                    {
                      'activity': 'Redeemed ${reward.title}',
                      'points': reward.cost,
                      'date': DateTime.now(),
                      'isEarned': false,
                    },
                  );
                });
                _showSuccessVoucherDialog(reward);
              },
              child: Text(AppLocalizations.of(context)!.redeem),
            ),
          ],
        );
      },
    );
  }

  void _showSuccessVoucherDialog(RewardItem reward) {
    showDialog(
      context: context,
      builder: (dialogCtx) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return Dialog(
          backgroundColor: Colors.transparent,
          child: GlassCard(
            blur: 24,
            opacity: 0.35,
            padding: const EdgeInsets.all(24),
            borderRadius: DesignSystem.borderXL,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.check_circle_outline_rounded, color: DesignSystem.success, size: 64),
                const SizedBox(height: 16),
                Text(
                  AppLocalizations.of(context)!.redemptionSuccessful,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                const SizedBox(height: 8),
                Text(
                  AppLocalizations.of(context)!.voucherCodeMessage(reward.title),
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.grey, fontSize: 13),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder),
                  ),
                  child: SelectableText(
                    reward.code,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2.0,
                      color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  AppLocalizations.of(context)!.voucherCodeInstruction,
                  style: const TextStyle(fontSize: 10, color: Colors.grey),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(dialogCtx).pop(),
                    child: Text(AppLocalizations.of(context)!.awesome),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final progress = _userPoints / _pointsNeededForNextTier;
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 800;

    return CustomScaffold(
      safeAreaTop: true,
      safeAreaBottom: false,
      appBar: CustomAppBar(
        titleText: AppLocalizations.of(context)!.loyaltyRewardsTitle,
        showBackButton: true,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
        children: [
          // Tier Overview Header Card
          _buildTierHeaderCard(isDark, theme, progress),
          const SizedBox(height: 24),

          // Side by side sections if desktop
          isDesktop
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _buildRedeemSection(isDark, theme),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      child: _buildHistorySection(isDark, theme),
                    ),
                  ],
                )
              : Column(
                  children: [
                    _buildRedeemSection(isDark, theme),
                    const SizedBox(height: 24),
                    _buildHistorySection(isDark, theme),
                  ],
                ),
        ],
      ),
    );
  }

  Widget _buildTierHeaderCard(bool isDark, ThemeData theme, double progress) {
    final primaryColor = isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent;
    return GlowContainer(
      blurRadius: 16,
      glowColor: isDark ? DesignSystem.darkPrimary.withOpacity(0.04) : Colors.black.withOpacity(0.01),
      padding: const EdgeInsets.all(24.0),
      borderRadius: DesignSystem.borderXXL,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppLocalizations.of(context)!.clubLevel,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                      color: primaryColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    AppLocalizations.of(context)!.tierMember(_currentTier),
                    style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const Icon(
                Icons.workspace_premium_rounded,
                color: DesignSystem.gold,
                size: 36,
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AppLocalizations.of(context)!.availablePoints, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                  const SizedBox(height: 4),
                  Text(
                    '$_userPoints pts',
                    style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Text(
                AppLocalizations.of(context)!.nextLevelPoints(_pointsNeededForNextTier),
                style: const TextStyle(fontSize: 11, color: Colors.grey),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: isDark ? Colors.white.withOpacity(0.05) : Colors.grey.shade200,
              valueColor: AlwaysStoppedAnimation<Color>(primaryColor),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRedeemSection(bool isDark, ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.redeemRewards,
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ..._availableRewards.map((reward) {
          final canAfford = _userPoints >= reward.cost;
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? DesignSystem.darkSurface : Colors.white,
              borderRadius: BorderRadius.circular(DesignSystem.radiusL),
              border: Border.all(color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: (isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent).withOpacity(0.1),
                  foregroundColor: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
                  child: Icon(reward.icon),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        reward.title,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        reward.description,
                        style: const TextStyle(fontSize: 11, color: Colors.grey),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        AppLocalizations.of(context)!.rewardCost(reward.cost),
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: canAfford ? DesignSystem.success : Colors.red,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: () => _redeemReward(reward),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    backgroundColor: canAfford
                        ? (isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent)
                        : Colors.grey.shade400,
                    foregroundColor: canAfford
                        ? (isDark ? Colors.black : Colors.white)
                        : Colors.grey.shade700,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: Text(AppLocalizations.of(context)!.redeem, style: const TextStyle(fontSize: 12)),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildHistorySection(bool isDark, ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.pointsHistory,
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: isDark ? DesignSystem.darkSurface : Colors.white,
            borderRadius: BorderRadius.circular(DesignSystem.radiusL),
            border: Border.all(color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder),
          ),
          child: Column(
            children: _pointsHistory.map((history) {
              return ListTile(
                leading: CircleAvatar(
                  backgroundColor: history.isEarned ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
                  child: Icon(
                    history.isEarned ? Icons.add_circle_outline_rounded : Icons.remove_circle_outline_rounded,
                    color: history.isEarned ? Colors.green : Colors.red,
                  ),
                ),
                title: Text(history.activity, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13)),
                subtitle: Text(
                  DateFormat.yMd(Localizations.localeOf(context).languageCode).format(history.date),
                  style: const TextStyle(fontSize: 11),
                ),
                trailing: Text(
                  '${history.isEarned ? '+' : '-'}${history.points} pts',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: history.isEarned ? Colors.green : Colors.red,
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
