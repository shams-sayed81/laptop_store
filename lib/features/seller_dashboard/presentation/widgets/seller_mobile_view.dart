import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/dashboard_kpi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../cubit/seller_cubit.dart';
import '../cubit/seller_state.dart';

class SellerMobileView extends StatelessWidget {
  final SellerLoaded state;

  const SellerMobileView({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: CustomAppBar(
        titleText: AppLocalizations.of(context)!.storePortal(state.storeName),
        showBackButton: false,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
        children: [
          // Store Rating Indicator Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppLocalizations.of(context)!.storeStatsSummary,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: isDark ? DesignSystem.darkTextPrimary : DesignSystem.lightTextPrimary,
                ),
              ),
              Row(
                children: [
                  const Icon(Icons.star, color: Colors.amber, size: 18),
                  const SizedBox(width: 4),
                  Text(
                    '${state.rating} ${AppLocalizations.of(context)!.reviewsCountLabel(state.reviewsCount)}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Overview KPI cards grid
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.45,
            children: [
              DashboardKpiCard(
                title: AppLocalizations.of(context)!.todayRevenue,
                value: '\$${state.todayRevenue.toStringAsFixed(0)}',
                icon: Icons.attach_money_rounded,
                color: DesignSystem.success,
              ),
              DashboardKpiCard(
                title: AppLocalizations.of(context)!.totalSalesRevenue,
                value: '\$${state.totalRevenue.toStringAsFixed(0)}',
                icon: Icons.wallet_rounded,
                color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
              ),
              DashboardKpiCard(
                title: AppLocalizations.of(context)!.pendingOrders,
                value: '${state.pendingOrdersCount}',
                icon: Icons.shopping_bag_outlined,
                color: DesignSystem.warning,
              ),
              DashboardKpiCard(
                title: AppLocalizations.of(context)!.lowStockItems,
                value: '${state.lowStockProductsCount}',
                icon: Icons.warning_amber_rounded,
                color: DesignSystem.error,
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Store Pending Orders Section
          Text(
            AppLocalizations.of(context)!.orderDispatchQueue,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: isDark ? DesignSystem.darkTextPrimary : DesignSystem.lightTextPrimary,
            ),
          ),
          const SizedBox(height: 12),
          _buildOrdersList(context, isDark, theme),
          const SizedBox(height: 24),

          // Low Stock Alerts & Quick Stock updates
          Text(
            AppLocalizations.of(context)!.inventoryAlerts,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: isDark ? DesignSystem.darkTextPrimary : DesignSystem.lightTextPrimary,
            ),
          ),
          const SizedBox(height: 12),
          _buildStockList(context, isDark, theme),
          const SizedBox(height: 24),

          // Customer Review replies
          Text(
            AppLocalizations.of(context)!.customerReviewsFeed,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: isDark ? DesignSystem.darkTextPrimary : DesignSystem.lightTextPrimary,
            ),
          ),
          const SizedBox(height: 12),
          _buildReviewsFeed(context, isDark, theme),
        ],
      ),
    );
  }

  Widget _buildOrdersList(BuildContext context, bool isDark, ThemeData theme) {
    final pendingOrders = state.orders.where((o) => o.status == 'Pending').toList();
    if (pendingOrders.isEmpty) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24.0),
          child: Center(child: Text(AppLocalizations.of(context)!.noOrdersWaiting, style: const TextStyle(fontSize: 13))),
        ),
      );
    }

    return Column(
      children: pendingOrders.map((order) {
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(order.id, style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text(
                      order.createdAt.toString().substring(11, 16),
                      style: TextStyle(fontSize: 12, color: isDark ? Colors.white60 : Colors.black54),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(AppLocalizations.of(context)!.addressDetails(order.address), maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 13)),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => context.read<SellerCubit>().rejectOrder(order.id),
                      style: TextButton.styleFrom(foregroundColor: DesignSystem.error),
                      child: Text(AppLocalizations.of(context)!.reject),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () => context.read<SellerCubit>().acceptOrder(order.id),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: DesignSystem.success,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      ),
                      child: Text(AppLocalizations.of(context)!.acceptAndDispatch),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildStockList(BuildContext context, bool isDark, ThemeData theme) {
    final lowStockItems = state.products.where((p) => p.stockCount < 5).toList();
    if (lowStockItems.isEmpty) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24.0),
          child: Center(child: Text(AppLocalizations.of(context)!.allProductsWellStocked, style: const TextStyle(fontSize: 13))),
        ),
      );
    }

    return Column(
      children: lowStockItems.map((laptop) {
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: Image.network(laptop.imageUrl, width: 45, height: 45, fit: BoxFit.cover),
            title: Text(laptop.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5)),
            subtitle: Text(AppLocalizations.of(context)!.stockCountRemaining(laptop.stockCount), style: const TextStyle(color: DesignSystem.error, fontSize: 12)),
            trailing: IconButton.filledTonal(
              onPressed: () => _showUpdateStockDialog(context, laptop),
              icon: const Icon(Icons.edit, size: 16),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildReviewsFeed(BuildContext context, bool isDark, ThemeData theme) {
    if (state.reviews.isEmpty) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24.0),
          child: Center(child: Text(AppLocalizations.of(context)!.noProductReviewsYet, style: const TextStyle(fontSize: 13))),
        ),
      );
    }

    return Column(
      children: state.reviews.take(3).map((review) {
        final reviewId = review['id'] as String;
        final hasReply = review['reply'] != null;

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(review['userName'] ?? '', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5)),
                    Row(
                      children: List.generate(5, (sIdx) {
                        return Icon(
                          sIdx < (review['rating'] as double).floor() ? Icons.star_rounded : Icons.star_border_rounded,
                          color: Colors.amber,
                          size: 14,
                        );
                      }),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(review['content'] ?? '', style: const TextStyle(fontSize: 13)),
                if (hasReply) ...[
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: isDark ? DesignSystem.darkBorder.withOpacity(0.3) : Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      AppLocalizations.of(context)!.storeReply(review['reply'] ?? ''),
                      style: const TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
                    ),
                  ),
                ] else ...[
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton.icon(
                      onPressed: () => _showReviewReplyDialog(context, reviewId),
                      icon: const Icon(Icons.reply, size: 14),
                      label: Text(AppLocalizations.of(context)!.reply, style: const TextStyle(fontSize: 12)),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  void _showUpdateStockDialog(BuildContext context, dynamic laptop) {
    final stockCtrl = TextEditingController(text: laptop.stockCount.toString());

    showDialog(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          title: Text(AppLocalizations.of(context)!.quickStockUpdate(laptop.name)),
          content: TextField(
            controller: stockCtrl,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: AppLocalizations.of(context)!.physicalStockCount),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogCtx), child: Text(AppLocalizations.of(context)!.cancel)),
            ElevatedButton(
              onPressed: () {
                final stock = int.tryParse(stockCtrl.text);
                if (stock != null) {
                  context.read<SellerCubit>().updateStock(laptop.id, stock);
                  Navigator.pop(dialogCtx);
                }
              },
              child: Text(AppLocalizations.of(context)!.update),
            ),
          ],
        );
      },
    );
  }

  void _showReviewReplyDialog(BuildContext context, String reviewId) {
    final replyCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          title: Text(AppLocalizations.of(context)!.writeReviewReply),
          content: TextField(
            controller: replyCtrl,
            maxLines: 3,
            decoration: InputDecoration(
              labelText: AppLocalizations.of(context)!.storeResponseMessage,
              hintText: AppLocalizations.of(context)!.thankYouFeedback,
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogCtx), child: Text(AppLocalizations.of(context)!.cancel)),
            ElevatedButton(
              onPressed: () {
                if (replyCtrl.text.isNotEmpty) {
                  context.read<SellerCubit>().replyToReview(reviewId, replyCtrl.text);
                  Navigator.pop(dialogCtx);
                }
              },
              child: Text(AppLocalizations.of(context)!.submitReply),
            ),
          ],
        );
      },
    );
  }
}
