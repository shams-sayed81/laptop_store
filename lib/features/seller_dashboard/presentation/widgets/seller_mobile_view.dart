import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/dashboard_kpi_card.dart';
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
        titleText: '${state.storeName} Portal',
        showBackButton: true,
        onBackPressed: () => context.pop(),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
        children: [
          // Store Rating Indicator Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Store Stats Summary',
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
                    '${state.rating} (${state.reviewsCount} reviews)',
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
                title: "Today's Revenue",
                value: '\$${state.todayRevenue.toStringAsFixed(0)}',
                icon: Icons.attach_money_rounded,
                color: DesignSystem.success,
              ),
              DashboardKpiCard(
                title: 'Total Sales Revenue',
                value: '\$${state.totalRevenue.toStringAsFixed(0)}',
                icon: Icons.wallet_rounded,
                color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
              ),
              DashboardKpiCard(
                title: 'Pending Orders',
                value: '${state.pendingOrdersCount}',
                icon: Icons.shopping_bag_outlined,
                color: DesignSystem.warning,
              ),
              DashboardKpiCard(
                title: 'Low Stock Items',
                value: '${state.lowStockProductsCount}',
                icon: Icons.warning_amber_rounded,
                color: DesignSystem.error,
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Store Pending Orders Section
          Text(
            'Order Dispatch Queue',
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
            'Inventory Alerts',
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
            'Customer Reviews Feed',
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
      return const Card(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 24.0),
          child: Center(child: Text('No orders waiting for dispatch', style: TextStyle(fontSize: 13))),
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
                Text('Address: ${order.address}', maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 13)),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => context.read<SellerCubit>().rejectOrder(order.id),
                      style: TextButton.styleFrom(foregroundColor: DesignSystem.error),
                      child: const Text('Reject'),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () => context.read<SellerCubit>().acceptOrder(order.id),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: DesignSystem.success,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      ),
                      child: const Text('Accept & Dispatch'),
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
      return const Card(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 24.0),
          child: Center(child: Text('All products are well stocked', style: TextStyle(fontSize: 13))),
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
            subtitle: Text('Stock count: ${laptop.stockCount} units remaining', style: const TextStyle(color: DesignSystem.error, fontSize: 12)),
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
      return const Card(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 24.0),
          child: Center(child: Text('No product reviews yet', style: TextStyle(fontSize: 13))),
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
                      'Store Reply: ${review['reply']}',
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
                      label: const Text('Reply', style: TextStyle(fontSize: 12)),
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
          title: Text('Quick Stock Update: ${laptop.name}'),
          content: TextField(
            controller: stockCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Physical Stock Count'),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogCtx), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                final stock = int.tryParse(stockCtrl.text);
                if (stock != null) {
                  context.read<SellerCubit>().updateStock(laptop.id, stock);
                  Navigator.pop(dialogCtx);
                }
              },
              child: const Text('Update'),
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
          title: const Text('Write Review Reply'),
          content: TextField(
            controller: replyCtrl,
            maxLines: 3,
            decoration: const InputDecoration(labelText: 'Store Response Message', hintText: 'Thank you for your feedback!'),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogCtx), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                if (replyCtrl.text.isNotEmpty) {
                  context.read<SellerCubit>().replyToReview(reviewId, replyCtrl.text);
                  Navigator.pop(dialogCtx);
                }
              },
              child: const Text('Submit Reply'),
            ),
          ],
        );
      },
    );
  }
}
