import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laptop_store/core/theme/design_system.dart';
import 'package:laptop_store/core/widgets/dashboard_chart.dart';
import 'package:laptop_store/core/widgets/dashboard_kpi_card.dart';
import 'package:laptop_store/features/admin_dashboard/presentation/cubit/admin_cubit.dart';
import 'package:laptop_store/features/admin_dashboard/presentation/cubit/admin_state.dart';
import 'package:laptop_store/l10n/app_localizations.dart';

class AdminOverviewPanel extends StatefulWidget {
  final AdminLoaded state;

  const AdminOverviewPanel({super.key, required this.state});

  @override
  State<AdminOverviewPanel> createState() => _AdminOverviewPanelState();
}

class _AdminOverviewPanelState extends State<AdminOverviewPanel> {
  final _announcementTitleController = TextEditingController();
  final _announcementMsgController = TextEditingController();
  String _announcementAudience = 'all';

  @override
  void dispose() {
    _announcementTitleController.dispose();
    _announcementMsgController.dispose();
    super.dispose();
  }

  void _showAnnouncementDialog(BuildContext context, bool isDark) {
    _announcementTitleController.clear();
    _announcementMsgController.clear();
    _announcementAudience = 'all';

    showDialog(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          title: Text(AppLocalizations.of(context)!.sendBroadcastAnnouncement),
          content: StatefulBuilder(
            builder: (ctx, setState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(controller: _announcementTitleController, decoration: InputDecoration(labelText: AppLocalizations.of(context)!.subjectTitle)),
                  const SizedBox(height: 8),
                  TextField(controller: _announcementMsgController, decoration: InputDecoration(labelText: AppLocalizations.of(context)!.messageBody)),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text(AppLocalizations.of(context)!.audience),
                      ChoiceChip(
                        label: Text(AppLocalizations.of(context)!.allUsers),
                        selected: _announcementAudience == 'all',
                        onSelected: (sel) => setState(() => _announcementAudience = 'all'),
                      ),
                      ChoiceChip(
                        label: Text(AppLocalizations.of(context)!.sellersOnly),
                        selected: _announcementAudience == 'sellers',
                        onSelected: (sel) => setState(() => _announcementAudience = 'sellers'),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogCtx), child: Text(AppLocalizations.of(context)!.cancel)),
            ElevatedButton(
              onPressed: () {
                if (_announcementTitleController.text.isNotEmpty) {
                  context.read<AdminCubit>().sendAnnouncement(
                        _announcementTitleController.text,
                        _announcementMsgController.text,
                        _announcementAudience,
                      );
                  Navigator.pop(dialogCtx);
                }
              },
              child: Text(AppLocalizations.of(context)!.sendBroadcast),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final accentColor = isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent;

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(right: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(AppLocalizations.of(context)!.platformStatistics, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
                    Text(
                      AppLocalizations.of(context)!.platformStatisticsSub,
                      style: TextStyle(color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary),
                    ),
                  ],
                ),
                ElevatedButton.icon(
                  onPressed: () => _showAnnouncementDialog(context, isDark),
                  icon: const Icon(Icons.campaign_rounded, size: 18),
                  label: Text(AppLocalizations.of(context)!.sendBroadcastAnnouncement),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: accentColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // KPI Cards Grid (12 KPI Metrics responsive)
            GridView.count(
              crossAxisCount: MediaQuery.of(context).size.width > 1400 ? 4 : 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.3,
              children: [
                DashboardKpiCard(
                  title: AppLocalizations.of(context)!.totalRevenue,
                  value: '\$${widget.state.totalRevenue.toStringAsFixed(2)}',
                  icon: Icons.monetization_on_outlined,
                  color: DesignSystem.success,
                  trend: '+18.4%',
                ),
                DashboardKpiCard(
                  title: AppLocalizations.of(context)!.monthlyRevenue,
                  value: '\$${widget.state.monthlyRevenue.toStringAsFixed(2)}',
                  icon: Icons.calendar_month_outlined,
                  color: DesignSystem.success,
                  trend: '+12.5%',
                ),
                DashboardKpiCard(
                  title: AppLocalizations.of(context)!.todaySales,
                  value: '\$${widget.state.todaySales.toStringAsFixed(2)}',
                  icon: Icons.trending_up_rounded,
                  color: accentColor,
                  trend: '+8.1%',
                ),
                DashboardKpiCard(
                  title: AppLocalizations.of(context)!.totalOrders,
                  value: '${widget.state.totalOrdersCount}',
                  icon: Icons.shopping_cart_checkout_outlined,
                  color: accentColor,
                ),
                DashboardKpiCard(
                  title: AppLocalizations.of(context)!.pendingOrders,
                  value: '${widget.state.pendingOrdersCount}',
                  icon: Icons.hourglass_empty_rounded,
                  color: DesignSystem.warning,
                ),
                DashboardKpiCard(
                  title: AppLocalizations.of(context)!.completedOrders,
                  value: '${widget.state.completedOrdersCount}',
                  icon: Icons.done_all_rounded,
                  color: DesignSystem.success,
                ),
                DashboardKpiCard(
                  title: AppLocalizations.of(context)!.cancelledOrders,
                  value: '${widget.state.cancelledOrdersCount}',
                  icon: Icons.cancel_outlined,
                  color: DesignSystem.error,
                ),
                DashboardKpiCard(
                  title: AppLocalizations.of(context)!.activeCustomers,
                  value: '${widget.state.activeCustomersCount}',
                  icon: Icons.people_outline_rounded,
                  color: Colors.blueAccent,
                ),
                DashboardKpiCard(
                  title: AppLocalizations.of(context)!.activeSellers,
                  value: '${widget.state.activeSellersCount}',
                  icon: Icons.storefront_outlined,
                  color: Colors.purpleAccent,
                ),
                DashboardKpiCard(
                  title: AppLocalizations.of(context)!.pendingRequest,
                  value: '${widget.state.pendingSellersCount}',
                  icon: Icons.rate_review_outlined,
                  color: DesignSystem.warning,
                ),
                DashboardKpiCard(
                  title: AppLocalizations.of(context)!.totalProductsCatalog,
                  value: '${widget.state.totalProductsCount}',
                  icon: Icons.computer_rounded,
                  color: Colors.teal,
                ),
                DashboardKpiCard(
                  title: AppLocalizations.of(context)!.outOfStockProducts,
                  value: '${widget.state.outOfStockProductsCount}',
                  icon: Icons.error_outline_rounded,
                  color: DesignSystem.error,
                ),
              ],
            ),
            const SizedBox(height: 32),

            // Charts
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: DashboardChart(
                    title: AppLocalizations.of(context)!.revenueAnalyticsTrend,
                    type: DashboardChartType.line,
                    valuePrefix: '\$',
                    primaryColor: accentColor,
                    items: const [
                      DashboardChartItem(label: 'Jan', value: 12000),
                      DashboardChartItem(label: 'Feb', value: 15400),
                      DashboardChartItem(label: 'Mar', value: 18200),
                      DashboardChartItem(label: 'Apr', value: 14500),
                      DashboardChartItem(label: 'May', value: 22000),
                      DashboardChartItem(label: 'Jun', value: 28900),
                      DashboardChartItem(label: 'Jul', value: 31200),
                    ],
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  flex: 1,
                  child: DashboardChart(
                    title: AppLocalizations.of(context)!.topLaptopsSalesShare,
                    type: DashboardChartType.pie,
                    primaryColor: accentColor,
                    items: [
                      DashboardChartItem(label: 'ROG Zephyrus', value: 45, color: accentColor),
                      DashboardChartItem(label: 'MacBook Pro M3', value: 35, color: isDark ? DesignSystem.darkSecondary : DesignSystem.lightSecondary),
                      DashboardChartItem(label: 'Dell XPS 15', value: 20, color: const Color(0xFFF59E0B)),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
