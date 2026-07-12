import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/dashboard_kpi_card.dart';
import '../../../../features/orders/domain/entities/order.dart';
import '../cubit/admin_cubit.dart';
import '../cubit/admin_state.dart';

class AdminMobileView extends StatelessWidget {
  final AdminLoaded state;

  const AdminMobileView({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: CustomAppBar(
        titleText: 'Admin Dashboard',
        showBackButton: true,
        onBackPressed: () => context.pop(),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
        children: [
          // Platform Overview Title
          Text(
            'Platform Overview',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: isDark ? DesignSystem.darkTextPrimary : DesignSystem.lightTextPrimary,
            ),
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
                value: '\$${state.todaySales.toStringAsFixed(0)}',
                icon: Icons.attach_money_rounded,
                color: DesignSystem.success,
              ),
              DashboardKpiCard(
                title: "Today's Orders",
                value: '${state.orders.where((o) {
                  final now = DateTime.now();
                  return o.createdAt.year == now.year && o.createdAt.month == now.month && o.createdAt.day == now.day;
                }).length}',
                icon: Icons.shopping_bag_outlined,
                color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
              ),
              DashboardKpiCard(
                title: 'Pending Orders',
                value: '${state.pendingOrdersCount}',
                icon: Icons.hourglass_empty_rounded,
                color: DesignSystem.warning,
              ),
              DashboardKpiCard(
                title: 'Pending Request',
                value: '${state.pendingSellersCount}',
                icon: Icons.store_mall_directory_outlined,
                color: isDark ? DesignSystem.darkSecondary : Colors.deepOrange,
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Pending Seller Requests Section
          if (state.sellerRequests.isNotEmpty) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Pending Sellers (${state.sellerRequests.length})',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: isDark ? DesignSystem.darkTextPrimary : DesignSystem.lightTextPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...state.sellerRequests.map((req) => _buildSellerRequestCard(context, req, isDark, theme)),
            const SizedBox(height: 24),
          ],

          // Quick Actions
          Text(
            'Quick Management Actions',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: isDark ? DesignSystem.darkTextPrimary : DesignSystem.lightTextPrimary,
            ),
          ),
          const SizedBox(height: 12),
          _buildQuickActions(context, isDark, theme),
          const SizedBox(height: 24),

          // Recent Activities
          Text(
            'Recent Activities',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: isDark ? DesignSystem.darkTextPrimary : DesignSystem.lightTextPrimary,
            ),
          ),
          const SizedBox(height: 12),
          _buildActivitiesList(state.recentActivities, isDark, theme),
        ],
      ),
    );
  }

  Widget _buildSellerRequestCard(BuildContext context, Map<String, dynamic> req, bool isDark, ThemeData theme) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(req['logoUrl']),
                  radius: 20,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        req['name'],
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                      ),
                      Text(
                        req['location'],
                        style: TextStyle(
                          fontSize: 12,
                          color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              req['description'],
              style: TextStyle(
                fontSize: 13,
                color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => context.read<AdminCubit>().rejectSeller(req['id']),
                  style: TextButton.styleFrom(foregroundColor: DesignSystem.error),
                  child: const Text('Reject'),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () => context.read<AdminCubit>().approveSeller(req['id']),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: DesignSystem.success,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  ),
                  child: const Text('Approve'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context, bool isDark, ThemeData theme) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? DesignSystem.darkSurface : Colors.white,
        borderRadius: DesignSystem.borderL,
        border: Border.all(color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder),
      ),
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.shopping_bag_outlined, color: DesignSystem.success),
            title: const Text('View All Orders', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => _showOrdersModal(context, isDark),
          ),
          Divider(height: 1, color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder),
          ListTile(
            leading: const Icon(Icons.storefront_outlined, color: DesignSystem.warning),
            title: const Text('Manage Active Sellers', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => _showSellersModal(context, isDark),
          ),
        ],
      ),
    );
  }

  Widget _buildActivitiesList(List<Map<String, dynamic>> activities, bool isDark, ThemeData theme) {
    if (activities.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 20.0),
        child: Center(child: Text('No recent activities')),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: isDark ? DesignSystem.darkSurface : Colors.white,
        borderRadius: DesignSystem.borderL,
        border: Border.all(color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder),
      ),
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: activities.take(5).length,
        separatorBuilder: (_, __) => Divider(height: 1, color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder),
        itemBuilder: (context, index) {
          final act = activities[index];
          IconData icon = Icons.info_outline;
          Color color = isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent;

          if (act['type'] == 'order') {
            icon = Icons.shopping_bag_outlined;
            color = DesignSystem.success;
          } else if (act['type'] == 'seller') {
            icon = Icons.storefront_outlined;
            color = DesignSystem.warning;
          } else if (act['type'] == 'customer') {
            icon = Icons.person_outline;
            color = Colors.blue;
          }

          return ListTile(
            leading: CircleAvatar(
              backgroundColor: color.withOpacity(0.1),
              radius: 16,
              child: Icon(icon, color: color, size: 16),
            ),
            title: Text(
              act['message'],
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
            ),
            subtitle: Text(
              act['time'],
              style: TextStyle(
                fontSize: 11,
                color: isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted,
              ),
            ),
          );
        },
      ),
    );
  }

  void _showOrdersModal(BuildContext context, bool isDark) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (modalCtx) {
        return DraggableScrollableSheet(
          initialChildSize: 0.85,
          maxChildSize: 0.95,
          minChildSize: 0.5,
          expand: false,
          builder: (_, scrollController) {
            return Container(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade400,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Order Management',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: ListView.builder(
                      controller: scrollController,
                      itemCount: state.orders.length,
                      itemBuilder: (ctx, idx) {
                        final order = state.orders[idx];
                        return _buildOrderTile(context, order, isDark);
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildOrderTile(BuildContext context, OrderModel order, bool isDark) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(
          order.id,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        subtitle: Text(
          'Total: \$${order.total.toStringAsFixed(2)} | Status: ${order.status}',
          style: TextStyle(
            fontSize: 12,
            color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
          ),
        ),
        trailing: PopupMenuButton<String>(
          onSelected: (status) {
            context.read<AdminCubit>().updateOrderStatus(order.id, status);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Order ${order.id} status updated to $status')),
            );
          },
          itemBuilder: (ctx) => [
            const PopupMenuItem(value: 'Pending', child: Text('Set Pending')),
            const PopupMenuItem(value: 'Dispatched', child: Text('Set Dispatched')),
            const PopupMenuItem(value: 'Delivered', child: Text('Set Delivered')),
            const PopupMenuItem(value: 'Cancelled', child: Text('Cancel Order')),
          ],
        ),
      ),
    );
  }

  void _showSellersModal(BuildContext context, bool isDark) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (modalCtx) {
        return DraggableScrollableSheet(
          initialChildSize: 0.85,
          maxChildSize: 0.95,
          minChildSize: 0.5,
          expand: false,
          builder: (_, scrollController) {
            return Container(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade400,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Active Sellers',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: ListView.builder(
                      controller: scrollController,
                      itemCount: state.activeSellersCount,
                      itemBuilder: (ctx, idx) {
                        final storeList = state.laptops
                            .map((l) => l.storeId)
                            .toSet()
                            .toList(); // simplified store ids extraction
                        if (idx >= storeList.length) return const SizedBox.shrink();
                        final storeId = storeList[idx];
                        final details = state.paymentMethods; // dummy use
                        
                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            title: Text(
                              storeId.toUpperCase().replaceAll('_', ' '),
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                            ),
                            subtitle: const Text('Status: Active'),
                            trailing: TextButton(
                              onPressed: () {
                                context.read<AdminCubit>().suspendSeller(storeId);
                                Navigator.pop(ctx);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Seller suspended: $storeId')),
                                );
                              },
                              style: TextButton.styleFrom(foregroundColor: DesignSystem.error),
                              child: const Text('Suspend'),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
