import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../core/widgets/dashboard_chart.dart';
import '../../../../core/widgets/dashboard_kpi_card.dart';
import '../../../../features/catalog/domain/entities/laptop.dart';
import '../../../../features/orders/domain/entities/order.dart';
import '../../../../features/authentication/presentation/cubit/auth_cubit.dart';
import '../cubit/seller_cubit.dart';
import '../cubit/seller_state.dart';

class SellerWebView extends StatefulWidget {
  final SellerLoaded state;

  const SellerWebView({super.key, required this.state});

  @override
  State<SellerWebView> createState() => _SellerWebViewState();
}

class _SellerWebViewState extends State<SellerWebView> {
  int _selectedTabIndex = 0;

  // Form controllers
  final _prodNameCtrl = TextEditingController();
  final _prodBrandCtrl = TextEditingController();
  final _prodPriceCtrl = TextEditingController();
  final _prodStockCtrl = TextEditingController();
  final _prodImageCtrl = TextEditingController();
  final _prodCpuCtrl = TextEditingController();
  final _prodRamCtrl = TextEditingController();
  final _prodSsdCtrl = TextEditingController();

  final _promoCodeCtrl = TextEditingController();
  final _promoDiscountCtrl = TextEditingController();

  @override
  void dispose() {
    _prodNameCtrl.dispose();
    _prodBrandCtrl.dispose();
    _prodPriceCtrl.dispose();
    _prodStockCtrl.dispose();
    _prodImageCtrl.dispose();
    _prodCpuCtrl.dispose();
    _prodRamCtrl.dispose();
    _prodSsdCtrl.dispose();
    _promoCodeCtrl.dispose();
    _promoDiscountCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final sidebarBg = isDark ? const Color(0xFF0F1420) : Colors.white;
    final contentBg = isDark ? DesignSystem.darkBg : const Color(0xFFF1F5F9);
    final borderColor = isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder;

    final tabs = [
      {'label': 'Store Overview', 'icon': Icons.dashboard_outlined},
      {'label': 'My Inventory Catalog', 'icon': Icons.inventory_2_outlined},
      {'label': 'Orders & Invoices', 'icon': Icons.shopping_basket_outlined},
      {'label': 'Reviews Feed', 'icon': Icons.rate_review_outlined},
      {'label': 'Promotions Manager', 'icon': Icons.local_offer_outlined},
      {'label': 'Store Settings', 'icon': Icons.storefront_outlined},
    ];

    return Scaffold(
      body: Row(
        children: [
          // Sidebar
          Container(
            width: 240,
            decoration: BoxDecoration(
              color: sidebarBg,
              border: Border(right: BorderSide(color: borderColor, width: 1.2)),
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 16.0),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundImage: NetworkImage(widget.state.logoUrl),
                        radius: 20,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.state.storeName,
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              'Verified Store',
                              style: TextStyle(
                                fontSize: 11,
                                color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Divider(height: 1, color: borderColor),

                Expanded(
                  child: ListView.builder(
                    itemCount: tabs.length,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    itemBuilder: (context, idx) {
                      final tab = tabs[idx];
                      final isSelected = _selectedTabIndex == idx;
                      final activeColor = isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent;

                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
                        child: InkWell(
                          onTap: () => setState(() => _selectedTabIndex = idx),
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                            decoration: BoxDecoration(
                              color: isSelected ? activeColor.withOpacity(0.12) : Colors.transparent,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  tab['icon'] as IconData,
                                  color: isSelected ? activeColor : (isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary),
                                  size: 20,
                                ),
                                const SizedBox(width: 14),
                                Text(
                                  tab['label'] as String,
                                  style: TextStyle(
                                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                    fontSize: 13.5,
                                    color: isSelected
                                        ? (isDark ? DesignSystem.darkTextPrimary : DesignSystem.lightAccent)
                                        : (isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                Divider(height: 1, color: borderColor),
                ListTile(
                  leading: const Icon(Icons.logout_rounded, color: DesignSystem.error),
                  title: const Text('Logout', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: DesignSystem.error)),
                  onTap: () => context.read<AuthCubit>().logout(),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),

          // Content Scroller Workspace
          Expanded(
            child: Container(
              color: contentBg,
              padding: const EdgeInsets.all(32.0),
              child: _buildTabPanel(isDark, theme),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabPanel(bool isDark, ThemeData theme) {
    switch (_selectedTabIndex) {
      case 0:
        return _buildOverviewPanel(isDark, theme);
      case 1:
        return _buildInventoryPanel(isDark, theme);
      case 2:
        return _buildOrdersPanel(isDark, theme);
      case 3:
        return _buildReviewsPanel(isDark, theme);
      case 4:
        return _buildPromotionsPanel(isDark, theme);
      case 5:
        return _buildSettingsPanel(isDark, theme);
      default:
        return const Center(child: Text('Panel implementation coming soon.'));
    }
  }

  // --- 1. OVERVIEW PANEL ---
  Widget _buildOverviewPanel(bool isDark, ThemeData theme) {
    final activeColor = isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent;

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
                    Text('${widget.state.storeName} Analytics', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
                    Text(
                      'Monitor store sales volumes, customer ratings, and inventory warning levels.',
                      style: TextStyle(color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary),
                    ),
                  ],
                ),
                Row(
                  children: [
                    const Icon(Icons.location_on_outlined, size: 16, color: Colors.blueAccent),
                    const SizedBox(width: 4),
                    Text(widget.state.location, style: const TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),
  
            // Scoped KPIs
            GridView.count(
              crossAxisCount: 4,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.3,
              children: [
                DashboardKpiCard(
                  title: "Today's Revenue",
                  value: '\$${widget.state.todayRevenue.toStringAsFixed(2)}',
                  icon: Icons.monetization_on_outlined,
                  color: DesignSystem.success,
                  trend: '+22%',
                ),
                DashboardKpiCard(
                  title: 'Total Sales Volume',
                  value: '\$${widget.state.totalRevenue.toStringAsFixed(2)}',
                  icon: Icons.calendar_month_outlined,
                  color: activeColor,
                  trend: '+15%',
                ),
                DashboardKpiCard(
                  title: 'Store Rating',
                  value: '${widget.state.rating} / 5.0',
                  icon: Icons.star_rounded,
                  color: Colors.amber,
                  subtitle: '${widget.state.reviewsCount} verified reviews',
                ),
                DashboardKpiCard(
                  title: 'Low Stock Alerts',
                  value: '${widget.state.lowStockProductsCount}',
                  icon: Icons.warning_amber_rounded,
                  color: widget.state.lowStockProductsCount > 0 ? DesignSystem.error : DesignSystem.success,
                  subtitle: 'Items < 3 units in stock',
                ),
              ],
            ),
            const SizedBox(height: 32),
  
            // Charts Row
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: DashboardChart(
                    title: 'Monthly Sales Revenue Graph',
                    type: DashboardChartType.line,
                    valuePrefix: '\$',
                    primaryColor: activeColor,
                    items: const [
                      DashboardChartItem(label: 'Jan', value: 3400),
                      DashboardChartItem(label: 'Feb', value: 4100),
                      DashboardChartItem(label: 'Mar', value: 4800),
                      DashboardChartItem(label: 'Apr', value: 3900),
                      DashboardChartItem(label: 'May', value: 5200),
                      DashboardChartItem(label: 'Jun', value: 6800),
                    ],
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  flex: 1,
                  child: DashboardChart(
                    title: 'Order Status Splits',
                    type: DashboardChartType.pie,
                    primaryColor: activeColor,
                    items: [
                      DashboardChartItem(label: 'Delivered', value: 60, color: DesignSystem.success),
                      DashboardChartItem(label: 'Dispatched', value: 25, color: activeColor),
                      DashboardChartItem(label: 'Pending', value: 15, color: DesignSystem.warning),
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

  // --- 2. INVENTORY PANEL ---
  Widget _buildInventoryPanel(bool isDark, ThemeData theme) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Store Inventory Catalog', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
              ElevatedButton.icon(
                onPressed: () => _showAddProductDialog(context, isDark),
                icon: const Icon(Icons.add),
                label: const Text('Add Product to Store'),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Table(
            border: TableBorder.all(color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder, width: 1, borderRadius: BorderRadius.circular(8)),
            columnWidths: const {
              0: FlexColumnWidth(1),
              1: FlexColumnWidth(2.5),
              2: FlexColumnWidth(1.2),
              3: FlexColumnWidth(1.2),
              4: FlexColumnWidth(1.2),
              5: FlexColumnWidth(2),
            },
            children: [
              TableRow(
                decoration: BoxDecoration(color: isDark ? DesignSystem.darkCard : Colors.grey.shade200),
                children: const [
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Brand', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Laptop Model Name', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Price', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Stock', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Status', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Actions', style: TextStyle(fontWeight: FontWeight.bold)))),
                ],
              ),
              ...widget.state.products.map((laptop) {
                final isLowStock = laptop.stockCount < 5;
                final statusText = laptop.stockCount == 0 ? 'Out of Stock' : (isLowStock ? 'Low Stock' : 'In Stock');
                final statusColor = laptop.stockCount == 0 ? DesignSystem.error : (isLowStock ? DesignSystem.warning : DesignSystem.success);

                return TableRow(
                  children: [
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(laptop.brand))),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(laptop.name))),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text('\$${laptop.price}'))),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text('${laptop.stockCount}'))),
                    TableCell(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Text(statusText, style: TextStyle(color: statusColor, fontWeight: FontWeight.bold)),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: Row(
                          children: [
                            IconButton(
                              tooltip: 'Edit Details',
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () => _showEditProductDialog(context, laptop, isDark),
                            ),
                            IconButton(
                              tooltip: 'Update Stock',
                              icon: const Icon(Icons.warehouse_rounded, color: Colors.amber),
                              onPressed: () => _showUpdateStockDialog(context, laptop),
                            ),
                            IconButton(
                              tooltip: 'Remove',
                              icon: const Icon(Icons.delete_outline, color: DesignSystem.error),
                              onPressed: () => context.read<SellerCubit>().deleteProduct(laptop.id),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              }),
            ],
          ),
        ],
      ),
    );
  }

  // --- 3. ORDERS PANEL ---
  Widget _buildOrdersPanel(bool isDark, ThemeData theme) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Customer Order Management', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
          const SizedBox(height: 20),
          Table(
            border: TableBorder.all(color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder, width: 1, borderRadius: BorderRadius.circular(8)),
            columnWidths: const {
              0: FlexColumnWidth(1.5),
              1: FlexColumnWidth(1.2),
              2: FlexColumnWidth(2.5),
              3: FlexColumnWidth(1.5),
              4: FlexColumnWidth(1.2),
              5: FlexColumnWidth(2.2),
            },
            children: [
              TableRow(
                decoration: BoxDecoration(color: isDark ? DesignSystem.darkCard : Colors.grey.shade200),
                children: const [
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Order ID', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Date', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Delivery Address', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Status', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Method', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Actions', style: TextStyle(fontWeight: FontWeight.bold)))),
                ],
              ),
              ...widget.state.orders.map((order) {
                final isPending = order.status == 'Pending';
                return TableRow(
                  children: [
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(order.id, style: const TextStyle(fontWeight: FontWeight.bold)))),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(order.createdAt.toString().substring(0, 10)))),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(order.address, maxLines: 1, overflow: TextOverflow.ellipsis))),
                    TableCell(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Text(
                          order.status,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: order.status == 'Delivered'
                                ? DesignSystem.success
                                : (order.status == 'Cancelled' ? DesignSystem.error : DesignSystem.warning),
                          ),
                        ),
                      ),
                    ),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(order.paymentMethod))),
                    TableCell(
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: Row(
                          children: [
                            if (isPending) ...[
                              IconButton(
                                tooltip: 'Accept Order',
                                icon: const Icon(Icons.check_circle_outline, color: DesignSystem.success),
                                onPressed: () => context.read<SellerCubit>().acceptOrder(order.id),
                              ),
                              IconButton(
                                tooltip: 'Reject Order',
                                icon: const Icon(Icons.cancel_outlined, color: DesignSystem.error),
                                onPressed: () => context.read<SellerCubit>().rejectOrder(order.id),
                              ),
                            ] else if (order.status == 'Dispatched') ...[
                              TextButton(
                                onPressed: () => context.read<SellerCubit>().updateOrderStatus(order.id, 'Delivered'),
                                child: const Text('Mark Delivered', style: TextStyle(fontSize: 11)),
                              ),
                            ],
                            IconButton(
                              tooltip: 'Print Invoice',
                              icon: const Icon(Icons.print_outlined, color: Colors.blueAccent),
                              onPressed: () => _showInvoiceDialog(context, order, isDark),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              }),
            ],
          ),
        ],
      ),
    );
  }

  // --- 4. REVIEWS PANEL ---
  Widget _buildReviewsPanel(bool isDark, ThemeData theme) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Customer Product Reviews', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
          const SizedBox(height: 20),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: widget.state.reviews.length,
            itemBuilder: (ctx, idx) {
              final review = widget.state.reviews[idx];
              final reviewId = review['id'] as String;
              final hasReply = review['reply'] != null;

              return Card(
                margin: const EdgeInsets.only(bottom: 16),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(backgroundImage: NetworkImage(review['userAvatarUrl'] ?? ''), radius: 18),
                              const SizedBox(width: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(review['userName'] ?? '', style: const TextStyle(fontWeight: FontWeight.bold)),
                                  Text('Product: ${review['laptopName']}', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                                ],
                              ),
                            ],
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
                      Text(review['content'] ?? ''),
                      const SizedBox(height: 12),
                      if (hasReply)
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: isDark ? DesignSystem.darkBorder.withOpacity(0.3) : Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('My Store Response:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.blueAccent)),
                              const SizedBox(height: 4),
                              Text(review['reply'] ?? '', style: const TextStyle(fontStyle: FontStyle.italic)),
                            ],
                          ),
                        )
                      else
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            ElevatedButton.icon(
                              onPressed: () => _showReviewReplyDialog(context, reviewId),
                              icon: const Icon(Icons.reply, size: 16),
                              label: const Text('Respond to Review'),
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

  // --- 5. PROMOTIONS PANEL ---
  Widget _buildPromotionsPanel(bool isDark, ThemeData theme) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Discounts & Flash Sales Manager', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
              ElevatedButton.icon(
                onPressed: () => _showAddPromotionDialog(context, isDark),
                icon: const Icon(Icons.add),
                label: const Text('Create Store Coupon'),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Table(
            border: TableBorder.all(color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder, width: 1, borderRadius: BorderRadius.circular(8)),
            columnWidths: const {
              0: FlexColumnWidth(2),
              1: FlexColumnWidth(1.5),
              2: FlexColumnWidth(1.5),
              3: FlexColumnWidth(2),
              4: FlexColumnWidth(1.5),
            },
            children: [
              TableRow(
                decoration: BoxDecoration(color: isDark ? DesignSystem.darkCard : Colors.grey.shade200),
                children: const [
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Coupon Code', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Discount', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Type', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Expiry', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Status', style: TextStyle(fontWeight: FontWeight.bold)))),
                ],
              ),
              ...widget.state.promotions.map((promo) {
                final isExpired = (promo['expiryDate'] as DateTime).isBefore(DateTime.now());
                return TableRow(
                  children: [
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(promo['code'], style: const TextStyle(fontWeight: FontWeight.bold)))),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(promo['type'] == 'percentage' ? '${promo['discount']}%' : '\$${promo['discount']}'))),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(promo['type'].toString().toUpperCase()))),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(promo['expiryDate'].toString().substring(0, 10)))),
                    TableCell(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Text(
                          isExpired ? 'Expired' : (promo['isActive'] ? 'Active' : 'Inactive'),
                          style: TextStyle(
                            color: isExpired ? DesignSystem.error : (promo['isActive'] ? DesignSystem.success : DesignSystem.warning),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              }),
            ],
          ),
        ],
      ),
    );
  }

  // --- 6. SETTINGS PANEL ---
  Widget _buildSettingsPanel(bool isDark, ThemeData theme) {
    final emailCtrl = TextEditingController(text: widget.state.email);
    final phoneCtrl = TextEditingController(text: widget.state.phone);
    final hoursCtrl = TextEditingController(text: widget.state.workingHours);
    final coverCtrl = TextEditingController(text: widget.state.coverUrl);
    final shippingCtrl = TextEditingController(text: widget.state.shippingFee.toString());

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Storefront Profile Settings', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Contact Information', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(controller: emailCtrl, decoration: const InputDecoration(labelText: 'Store Email Address')),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: TextField(controller: phoneCtrl, decoration: const InputDecoration(labelText: 'Store Support Phone')),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text('Operation & Shipping Settings', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(controller: hoursCtrl, decoration: const InputDecoration(labelText: 'Operating Working Hours (e.g. 09:00 - 18:00)')),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: TextField(controller: shippingCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Store Specific Courier Shipping Fee (\$)')),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text('Cover Visuals', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 12),
                  TextField(controller: coverCtrl, decoration: const InputDecoration(labelText: 'Cover Image URL link')),
                  const SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: () {
                      final fee = double.tryParse(shippingCtrl.text) ?? widget.state.shippingFee;
                      context.read<SellerCubit>().updateStoreSettings(
                            email: emailCtrl.text,
                            phone: phoneCtrl.text,
                            workingHours: hoursCtrl.text,
                            coverUrl: coverCtrl.text,
                            shippingFee: fee,
                          );
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Store Profile configuration settings updated successfully.')),
                      );
                    },
                    child: const Text('Save Store Settings'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- dialogs & helpers ---

  void _showAddProductDialog(BuildContext context, bool isDark) {
    _prodNameCtrl.clear();
    _prodBrandCtrl.clear();
    _prodPriceCtrl.clear();
    _prodStockCtrl.clear();
    _prodImageCtrl.clear();
    _prodCpuCtrl.clear();
    _prodRamCtrl.clear();
    _prodSsdCtrl.clear();

    showDialog(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          title: const Text('Add Laptop to Store Catalog'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: _prodNameCtrl, decoration: const InputDecoration(labelText: 'Laptop Model Name')),
                TextField(controller: _prodBrandCtrl, decoration: const InputDecoration(labelText: 'Brand')),
                TextField(controller: _prodPriceCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Retail Price (\$)')),
                TextField(controller: _prodStockCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Initial Inventory Stock')),
                TextField(controller: _prodImageCtrl, decoration: const InputDecoration(labelText: 'Main Product Image Link')),
                TextField(controller: _prodCpuCtrl, decoration: const InputDecoration(labelText: 'Processor (CPU) Spec')),
                TextField(controller: _prodRamCtrl, decoration: const InputDecoration(labelText: 'RAM configuration')),
                TextField(controller: _prodSsdCtrl, decoration: const InputDecoration(labelText: 'Storage configuration')),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogCtx), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                final price = double.tryParse(_prodPriceCtrl.text);
                final stock = int.tryParse(_prodStockCtrl.text);

                if (_prodNameCtrl.text.isNotEmpty && price != null && stock != null) {
                  context.read<SellerCubit>().addProduct(
                        name: _prodNameCtrl.text,
                        brand: _prodBrandCtrl.text.isNotEmpty ? _prodBrandCtrl.text : 'Generic',
                        category: 'Gaming Laptops',
                        price: price,
                        stock: stock,
                        imageUrl: _prodImageCtrl.text,
                        specs: {
                          'Processor': _prodCpuCtrl.text,
                          'Memory': _prodRamCtrl.text,
                          'Storage': _prodSsdCtrl.text,
                        },
                      );
                  Navigator.pop(dialogCtx);
                }
              },
              child: const Text('Add Product'),
            ),
          ],
        );
      },
    );
  }

  void _showEditProductDialog(BuildContext context, Laptop laptop, bool isDark) {
    _prodNameCtrl.text = laptop.name;
    _prodBrandCtrl.text = laptop.brand;
    _prodPriceCtrl.text = laptop.price.toString();
    _prodStockCtrl.text = laptop.stockCount.toString();
    _prodImageCtrl.text = laptop.imageUrl;
    _prodCpuCtrl.text = laptop.specs['Processor'] ?? '';
    _prodRamCtrl.text = laptop.specs['Memory'] ?? '';
    _prodSsdCtrl.text = laptop.specs['Storage'] ?? '';

    showDialog(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          title: Text('Edit details: ${laptop.name}'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: _prodNameCtrl, decoration: const InputDecoration(labelText: 'Laptop Model Name')),
                TextField(controller: _prodBrandCtrl, decoration: const InputDecoration(labelText: 'Brand')),
                TextField(controller: _prodPriceCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Retail Price (\$)')),
                TextField(controller: _prodStockCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Inventory Stock')),
                TextField(controller: _prodImageCtrl, decoration: const InputDecoration(labelText: 'Main Product Image Link')),
                TextField(controller: _prodCpuCtrl, decoration: const InputDecoration(labelText: 'Processor (CPU) Spec')),
                TextField(controller: _prodRamCtrl, decoration: const InputDecoration(labelText: 'RAM configuration')),
                TextField(controller: _prodSsdCtrl, decoration: const InputDecoration(labelText: 'Storage configuration')),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogCtx), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                final price = double.tryParse(_prodPriceCtrl.text);
                final stock = int.tryParse(_prodStockCtrl.text);

                if (_prodNameCtrl.text.isNotEmpty && price != null && stock != null) {
                  context.read<SellerCubit>().editProduct(
                        id: laptop.id,
                        name: _prodNameCtrl.text,
                        brand: _prodBrandCtrl.text,
                        category: laptop.category,
                        price: price,
                        stock: stock,
                        imageUrl: _prodImageCtrl.text,
                        specs: {
                          'Processor': _prodCpuCtrl.text,
                          'Memory': _prodRamCtrl.text,
                          'Storage': _prodSsdCtrl.text,
                        },
                      );
                  Navigator.pop(dialogCtx);
                }
              },
              child: const Text('Save Details'),
            ),
          ],
        );
      },
    );
  }

  void _showUpdateStockDialog(BuildContext context, Laptop laptop) {
    final stockCtrl = TextEditingController(text: laptop.stockCount.toString());

    showDialog(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          title: Text('Adjust Stock: ${laptop.name}'),
          content: TextField(
            controller: stockCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Available Units Count'),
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

  void _showInvoiceDialog(BuildContext context, OrderModel order, bool isDark) {
    showDialog(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Invoice details'),
              Text(order.id, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey)),
            ],
          ),
          content: Container(
            width: 450,
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Date: ${order.createdAt.toString().substring(0, 19)}'),
                Text('Ship to: ${order.address}'),
                Text('Payment: ${order.paymentMethod}'),
                const Divider(height: 24),
                const Text('Store Items:', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                ...order.items.where((i) => i.laptop.storeId == widget.state.storeId).map((i) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(child: Text('${i.laptop.name} x${i.quantity}')),
                        Text('\$${(i.laptop.price * i.quantity).toStringAsFixed(2)}'),
                      ],
                    ),
                  );
                }),
                const Divider(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Subtotal:', style: TextStyle(fontWeight: FontWeight.w600)),
                    Text('\$${order.subtotal.toStringAsFixed(2)}'),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Courier Shipping:', style: TextStyle(fontWeight: FontWeight.w600)),
                    Text('\$${order.shipping.toStringAsFixed(2)}'),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Invoice Total:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Text('\$${order.total.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: DesignSystem.success)),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogCtx), child: const Text('Close')),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(dialogCtx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Simulating print layout... Document sent to printer queue.')),
                );
              },
              icon: const Icon(Icons.print),
              label: const Text('Print Receipt'),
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
          title: const Text('Submit Response to Customer Review'),
          content: TextField(
            controller: replyCtrl,
            maxLines: 3,
            decoration: const InputDecoration(labelText: 'Response Body text'),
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
              child: const Text('Post Reply'),
            ),
          ],
        );
      },
    );
  }

  void _showAddPromotionDialog(BuildContext context, bool isDark) {
    _promoCodeCtrl.clear();
    _promoDiscountCtrl.clear();

    showDialog(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          title: const Text('Create Store Coupon Discount'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: _promoCodeCtrl, decoration: const InputDecoration(labelText: 'Coupon Promo Code (e.g. SAVE15)')),
              TextField(controller: _promoDiscountCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Discount Percentage (%)')),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogCtx), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                final d = double.tryParse(_promoDiscountCtrl.text);
                if (_promoCodeCtrl.text.isNotEmpty && d != null) {
                  context.read<SellerCubit>().addPromotion(
                        _promoCodeCtrl.text,
                        d,
                        'percentage',
                        DateTime.now().add(const Duration(days: 30)),
                      );
                  Navigator.pop(dialogCtx);
                }
              },
              child: const Text('Create Promotion'),
            ),
          ],
        );
      },
    );
  }
}
