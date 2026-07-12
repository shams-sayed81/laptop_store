import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laptop_store/core/theme/design_system.dart';
import 'package:laptop_store/core/widgets/dashboard_chart.dart';
import 'package:laptop_store/features/admin_dashboard/presentation/cubit/admin_cubit.dart';
import 'package:laptop_store/features/admin_dashboard/presentation/cubit/admin_state.dart';
import 'package:laptop_store/l10n/app_localizations.dart';

class AdminReviewsPanel extends StatelessWidget {
  final AdminLoaded state;

  const AdminReviewsPanel({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(AppLocalizations.of(context)!.customerReviewModeration, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
          const SizedBox(height: 20),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: state.reviews.length,
            itemBuilder: (ctx, idx) {
              final review = state.reviews[idx];
              final isHidden = review['isHidden'] as bool;
              final isReported = review['isReported'] as bool;

              return Card(
                margin: const EdgeInsets.only(bottom: 16),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(backgroundImage: NetworkImage(review['userAvatarUrl'] ?? ''), radius: 18),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                  Text(review['userName'] ?? '', style: const TextStyle(fontWeight: FontWeight.bold)),
                                  Text(AppLocalizations.of(context)!.laptopLabel(review['laptopName'] ?? ''), style: TextStyle(fontSize: 12, color: isDark ? Colors.white70 : Colors.black87)),
                              ],
                            ),
                          ),
                          Row(
                            children: List.generate(5, (starIdx) {
                              return Icon(
                                starIdx < (review['rating'] as double).floor()
                                    ? Icons.star_rounded
                                    : Icons.star_border_rounded,
                                color: Colors.amber,
                                size: 18,
                              );
                            }),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        review['content'] ?? '',
                        style: TextStyle(
                          decoration: isHidden ? TextDecoration.lineThrough : null,
                          color: isHidden ? Colors.red.withOpacity(0.7) : null,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          if (isReported)
                            const Icon(Icons.report_problem, color: DesignSystem.error, size: 16),
                          const SizedBox(width: 8),
                          TextButton.icon(
                            onPressed: () => context.read<AdminCubit>().hideReview(review['id']),
                            icon: Icon(isHidden ? Icons.visibility : Icons.visibility_off, size: 16),
                            label: Text(isHidden ? AppLocalizations.of(context)!.unhide : AppLocalizations.of(context)!.hideReview),
                          ),
                          const SizedBox(width: 12),
                          TextButton.icon(
                            onPressed: () => context.read<AdminCubit>().reportReview(review['id']),
                            icon: const Icon(Icons.report, size: 16),
                            label: Text(isReported ? AppLocalizations.of(context)!.dismissReport : AppLocalizations.of(context)!.flagReport),
                          ),
                          const SizedBox(width: 12),
                          TextButton.icon(
                            onPressed: () => context.read<AdminCubit>().deleteReview(review['laptopId'], review['id']),
                            icon: const Icon(Icons.delete_outline, color: DesignSystem.error, size: 16),
                            label: Text(AppLocalizations.of(context)!.deletePermanently, style: const TextStyle(color: DesignSystem.error)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class AdminReportsPanel extends StatelessWidget {
  final AdminLoaded state;

  const AdminReportsPanel({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(AppLocalizations.of(context)!.marketplaceAnalyticsReports, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
              ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(AppLocalizations.of(context)!.simulatingExport)),
                  );
                },
                icon: const Icon(Icons.download_rounded, size: 16),
                label: Text(AppLocalizations.of(context)!.exportAnalyticsToExcel),
              ),
            ],
          ),
          const SizedBox(height: 20),
          
          // Show quick summary text of prepared metrics
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Text(
                AppLocalizations.of(context)!.reportSummary,
                style: const TextStyle(fontSize: 14, height: 1.6),
              ),
            ),
          ),
          
          const SizedBox(height: 24),
          DashboardChart(
            title: AppLocalizations.of(context)!.monthlyOrderCountAnalytics,
            type: DashboardChartType.bar,
            items: const [
              DashboardChartItem(label: 'Jan', value: 45),
              DashboardChartItem(label: 'Feb', value: 58),
              DashboardChartItem(label: 'Mar', value: 64),
              DashboardChartItem(label: 'Apr', value: 39),
              DashboardChartItem(label: 'May', value: 72),
              DashboardChartItem(label: 'Jun', value: 85),
            ],
          ),
        ],
      ),
    );
  }
}

class AdminSettingsPanel extends StatefulWidget {
  final AdminLoaded state;

  const AdminSettingsPanel({super.key, required this.state});

  @override
  State<AdminSettingsPanel> createState() => _AdminSettingsPanelState();
}

class _AdminSettingsPanelState extends State<AdminSettingsPanel> {
  late final TextEditingController _taxController;
  late final TextEditingController _shippingController;

  @override
  void initState() {
    super.initState();
    _taxController = TextEditingController(text: widget.state.taxRate.toString());
    _shippingController = TextEditingController(text: widget.state.shippingFee.toString());
  }

  @override
  void dispose() {
    _taxController.dispose();
    _shippingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(AppLocalizations.of(context)!.platformSettings, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
          const SizedBox(height: 24),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AppLocalizations.of(context)!.taxesAndEscrowConfiguration, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _taxController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(labelText: AppLocalizations.of(context)!.defaultTaxRate, hintText: '0.10'),
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: TextField(
                          controller: _shippingController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(labelText: AppLocalizations.of(context)!.marketplaceShippingFee, hintText: '15.0'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Text(AppLocalizations.of(context)!.activePaymentChannels, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 12,
                    children: widget.state.paymentMethods.map((method) {
                      return Chip(
                        label: Text(method),
                        deleteIcon: const Icon(Icons.close, size: 14),
                        onDeleted: () {
                          final updated = List<String>.from(widget.state.paymentMethods)..remove(method);
                          context.read<AdminCubit>().updatePlatformSettings(
                                double.tryParse(_taxController.text) ?? widget.state.taxRate,
                                double.tryParse(_shippingController.text) ?? widget.state.shippingFee,
                                updated,
                              );
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      context.read<AdminCubit>().updatePlatformSettings(
                            double.tryParse(_taxController.text) ?? widget.state.taxRate,
                            double.tryParse(_shippingController.text) ?? widget.state.shippingFee,
                            widget.state.paymentMethods,
                          );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(AppLocalizations.of(context)!.platformConfigUpdated)),
                      );
                    },
                    child: Text(AppLocalizations.of(context)!.savePlatformSettings),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
