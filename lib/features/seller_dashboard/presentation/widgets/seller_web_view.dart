import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../core/widgets/dashboard_chart.dart';
import '../../../../core/widgets/dashboard_kpi_card.dart';
import '../../../../features/catalog/domain/entities/laptop.dart';
import '../../../../features/orders/domain/entities/order.dart';
import '../../../../features/authentication/presentation/cubit/auth_cubit.dart';
import '../../../../l10n/app_localizations.dart';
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
      {'label': AppLocalizations.of(context)!.storeOverview, 'icon': Icons.dashboard_outlined},
      {'label': AppLocalizations.of(context)!.myInventoryCatalog, 'icon': Icons.inventory_2_outlined},
      {'label': AppLocalizations.of(context)!.ordersAndInvoices, 'icon': Icons.shopping_basket_outlined},
      {'label': AppLocalizations.of(context)!.reviewsFeed, 'icon': Icons.rate_review_outlined},
      {'label': AppLocalizations.of(context)!.promotionsManager, 'icon': Icons.local_offer_outlined},
      {'label': AppLocalizations.of(context)!.storeSettingsTab, 'icon': Icons.storefront_outlined},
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
                              AppLocalizations.of(context)!.verifiedStore,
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
                  title: Text(AppLocalizations.of(context)!.logout, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: DesignSystem.error)),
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
        return Center(child: Text(AppLocalizations.of(context)!.panelComingSoon));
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
                    Text(AppLocalizations.of(context)!.storeAnalytics(widget.state.storeName), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
                    Text(
                      AppLocalizations.of(context)!.monitorStoreStatsSub,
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
                  title: AppLocalizations.of(context)!.todayRevenue,
                  value: '\$${widget.state.todayRevenue.toStringAsFixed(2)}',
                  icon: Icons.monetization_on_outlined,
                  color: DesignSystem.success,
                  trend: '+22%',
                ),
                DashboardKpiCard(
                  title: AppLocalizations.of(context)!.totalSalesRevenue,
                  value: '\$${widget.state.totalRevenue.toStringAsFixed(2)}',
                  icon: Icons.calendar_month_outlined,
                  color: activeColor,
                  trend: '+15%',
                ),
                DashboardKpiCard(
                  title: AppLocalizations.of(context)!.storeRating,
                  value: '${widget.state.rating} / 5.0',
                  icon: Icons.star_rounded,
                  color: Colors.amber,
                  subtitle: AppLocalizations.of(context)!.verifiedReviewsLabel(widget.state.reviewsCount),
                ),
                DashboardKpiCard(
                  title: AppLocalizations.of(context)!.lowStockAlerts,
                  value: '${widget.state.lowStockProductsCount}',
                  icon: Icons.warning_amber_rounded,
                  color: widget.state.lowStockProductsCount > 0 ? DesignSystem.error : DesignSystem.success,
                  subtitle: AppLocalizations.of(context)!.lowStockSubtitle,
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
                    title: AppLocalizations.of(context)!.monthlySalesRevenueGraph,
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
                    title: AppLocalizations.of(context)!.orderStatusSplits,
                    type: DashboardChartType.pie,
                    primaryColor: activeColor,
                    items: [
                      DashboardChartItem(label: AppLocalizations.of(context)!.setDelivered, value: 60, color: DesignSystem.success),
                      DashboardChartItem(label: AppLocalizations.of(context)!.setDispatched, value: 25, color: activeColor),
                      DashboardChartItem(label: AppLocalizations.of(context)!.setPending, value: 15, color: DesignSystem.warning),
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
              Text(AppLocalizations.of(context)!.storeInventoryCatalog, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
              ElevatedButton.icon(
                onPressed: () => _showAddProductDialog(context, isDark),
                icon: const Icon(Icons.add),
                label: Text(AppLocalizations.of(context)!.addProductToStore),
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
                children: [
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.brandName, style: const TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.laptopModelName, style: const TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.price, style: const TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.stock, style: const TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.statusCol, style: const TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.actionsCol, style: const TextStyle(fontWeight: FontWeight.bold)))),
                ],
              ),
              ...widget.state.products.map((laptop) {
                final isLowStock = laptop.stockCount < 5;
                final statusText = laptop.stockCount == 0 ? AppLocalizations.of(context)!.outOfStock : (isLowStock ? AppLocalizations.of(context)!.lowStock : AppLocalizations.of(context)!.inStock);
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
                              tooltip: AppLocalizations.of(context)!.editDetails,
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () => _showEditProductDialog(context, laptop, isDark),
                            ),
                            IconButton(
                              tooltip: AppLocalizations.of(context)!.updateStock,
                              icon: const Icon(Icons.warehouse_rounded, color: Colors.amber),
                              onPressed: () => _showUpdateStockDialog(context, laptop),
                            ),
                            IconButton(
                              tooltip: AppLocalizations.of(context)!.remove,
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
          Text(AppLocalizations.of(context)!.customerOrderManagement, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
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
                children: [
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.orderIdCol, style: const TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.dateCol, style: const TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.shippingAddress, style: const TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.statusCol, style: const TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.method, style: const TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.actionsCol, style: const TextStyle(fontWeight: FontWeight.bold)))),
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
                          order.status == 'Pending'
                              ? AppLocalizations.of(context)!.setPending
                              : (order.status == 'Dispatched'
                                  ? AppLocalizations.of(context)!.setDispatched
                                  : (order.status == 'Delivered'
                                      ? AppLocalizations.of(context)!.setDelivered
                                      : (order.status == 'Cancelled'
                                          ? AppLocalizations.of(context)!.cancelOrder
                                          : order.status))),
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
                                tooltip: AppLocalizations.of(context)!.acceptOrder,
                                icon: const Icon(Icons.check_circle_outline, color: DesignSystem.success),
                                onPressed: () => context.read<SellerCubit>().acceptOrder(order.id),
                              ),
                              IconButton(
                                tooltip: AppLocalizations.of(context)!.rejectOrder,
                                icon: const Icon(Icons.cancel_outlined, color: DesignSystem.error),
                                onPressed: () => context.read<SellerCubit>().rejectOrder(order.id),
                              ),
                            ] else if (order.status == 'Dispatched') ...[
                              TextButton(
                                onPressed: () => context.read<SellerCubit>().updateOrderStatus(order.id, 'Delivered'),
                                child: Text(AppLocalizations.of(context)!.markDelivered, style: const TextStyle(fontSize: 11)),
                              ),
                            ],
                            IconButton(
                              tooltip: AppLocalizations.of(context)!.printInvoice,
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
          Text(AppLocalizations.of(context)!.customerProductReviews, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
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
                                  Text(AppLocalizations.of(context)!.productReview(review['laptopName'] ?? ''), style: const TextStyle(fontSize: 12, color: Colors.grey)),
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
                              Text(AppLocalizations.of(context)!.myStoreResponse, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.blueAccent)),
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
                              label: Text(AppLocalizations.of(context)!.respondToReview),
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
              Text(AppLocalizations.of(context)!.discountsFlashSalesManager, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
              ElevatedButton.icon(
                onPressed: () => _showAddPromotionDialog(context, isDark),
                icon: const Icon(Icons.add),
                label: Text(AppLocalizations.of(context)!.createStoreCoupon),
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
                children: [
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.couponCode, style: const TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.discount, style: const TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.couponTypeCol, style: const TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.expiryCol, style: const TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.statusCol, style: const TextStyle(fontWeight: FontWeight.bold)))),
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
                          isExpired ? AppLocalizations.of(context)!.expired : (promo['isActive'] ? AppLocalizations.of(context)!.active : AppLocalizations.of(context)!.inactive),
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
          Text(AppLocalizations.of(context)!.storefrontProfileSettings, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AppLocalizations.of(context)!.contactInformation, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(controller: emailCtrl, decoration: InputDecoration(labelText: AppLocalizations.of(context)!.storeEmailAddress)),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: TextField(controller: phoneCtrl, decoration: InputDecoration(labelText: AppLocalizations.of(context)!.storeSupportPhone)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Text(AppLocalizations.of(context)!.operationShippingSettings, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(controller: hoursCtrl, decoration: InputDecoration(labelText: AppLocalizations.of(context)!.operatingWorkingHours)),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: TextField(controller: shippingCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: AppLocalizations.of(context)!.storeCourierShippingFee)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Text(AppLocalizations.of(context)!.coverVisuals, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 12),
                  TextField(controller: coverCtrl, decoration: InputDecoration(labelText: AppLocalizations.of(context)!.coverImageUrlLink)),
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
                        SnackBar(content: Text(AppLocalizations.of(context)!.storeProfileSettingsUpdated)),
                      );
                    },
                    child: Text(AppLocalizations.of(context)!.saveStoreSettings),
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
          title: Text(AppLocalizations.of(context)!.addLaptopToStoreCatalog),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: _prodNameCtrl, decoration: InputDecoration(labelText: AppLocalizations.of(context)!.laptopModelName)),
                TextField(controller: _prodBrandCtrl, decoration: InputDecoration(labelText: AppLocalizations.of(context)!.brandName)),
                TextField(controller: _prodPriceCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: AppLocalizations.of(context)!.retailPrice)),
                TextField(controller: _prodStockCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: AppLocalizations.of(context)!.initialInventoryStock)),
                TextField(controller: _prodImageCtrl, decoration: InputDecoration(labelText: AppLocalizations.of(context)!.mainProductImageLink)),
                TextField(controller: _prodCpuCtrl, decoration: InputDecoration(labelText: AppLocalizations.of(context)!.processorCpuSpec)),
                TextField(controller: _prodRamCtrl, decoration: InputDecoration(labelText: AppLocalizations.of(context)!.ramConfiguration)),
                TextField(controller: _prodSsdCtrl, decoration: InputDecoration(labelText: AppLocalizations.of(context)!.storageConfiguration)),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogCtx), child: Text(AppLocalizations.of(context)!.cancel)),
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
              child: Text(AppLocalizations.of(context)!.addProduct),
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
          title: Text(AppLocalizations.of(context)!.editDetailsTitle(laptop.name)),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: _prodNameCtrl, decoration: InputDecoration(labelText: AppLocalizations.of(context)!.laptopModelName)),
                TextField(controller: _prodBrandCtrl, decoration: InputDecoration(labelText: AppLocalizations.of(context)!.brandName)),
                TextField(controller: _prodPriceCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: AppLocalizations.of(context)!.retailPrice)),
                TextField(controller: _prodStockCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: AppLocalizations.of(context)!.inventoryStock)),
                TextField(controller: _prodImageCtrl, decoration: InputDecoration(labelText: AppLocalizations.of(context)!.mainProductImageLink)),
                TextField(controller: _prodCpuCtrl, decoration: InputDecoration(labelText: AppLocalizations.of(context)!.processorCpuSpec)),
                TextField(controller: _prodRamCtrl, decoration: InputDecoration(labelText: AppLocalizations.of(context)!.ramConfiguration)),
                TextField(controller: _prodSsdCtrl, decoration: InputDecoration(labelText: AppLocalizations.of(context)!.storageConfiguration)),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogCtx), child: Text(AppLocalizations.of(context)!.cancel)),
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
              child: Text(AppLocalizations.of(context)!.saveDetails),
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
          title: Text(AppLocalizations.of(context)!.adjustStockTitle(laptop.name)),
          content: TextField(
            controller: stockCtrl,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: AppLocalizations.of(context)!.availableUnitsCount),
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

  void _showInvoiceDialog(BuildContext context, OrderModel order, bool isDark) {
    showDialog(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(AppLocalizations.of(context)!.invoiceDetails),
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
                Text(AppLocalizations.of(context)!.invoiceDate(order.createdAt.toString().substring(0, 19))),
                Text(AppLocalizations.of(context)!.invoiceShipTo(order.address)),
                Text(AppLocalizations.of(context)!.invoicePayment(order.paymentMethod)),
                const Divider(height: 24),
                Text(AppLocalizations.of(context)!.storeItems, style: const TextStyle(fontWeight: FontWeight.bold)),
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
                    Text(AppLocalizations.of(context)!.invoiceSubtotal, style: const TextStyle(fontWeight: FontWeight.w600)),
                    Text('\$${order.subtotal.toStringAsFixed(2)}'),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(AppLocalizations.of(context)!.invoiceCourierShipping, style: const TextStyle(fontWeight: FontWeight.w600)),
                    Text('\$${order.shipping.toStringAsFixed(2)}'),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(AppLocalizations.of(context)!.invoiceTotal, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Text('\$${order.total.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: DesignSystem.success)),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogCtx), child: Text(AppLocalizations.of(context)!.close)),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(dialogCtx);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(AppLocalizations.of(context)!.simulatingPrintLayout)),
                );
              },
              icon: const Icon(Icons.print),
              label: Text(AppLocalizations.of(context)!.printReceipt),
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
          title: Text(AppLocalizations.of(context)!.submitResponseToCustomerReview),
          content: TextField(
            controller: replyCtrl,
            maxLines: 3,
            decoration: InputDecoration(labelText: AppLocalizations.of(context)!.responseBodyText),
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
              child: Text(AppLocalizations.of(context)!.postReply),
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
          title: Text(AppLocalizations.of(context)!.createStoreCouponDiscount),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: _promoCodeCtrl, decoration: InputDecoration(labelText: AppLocalizations.of(context)!.couponPromoCodePlaceholder)),
              TextField(controller: _promoDiscountCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: AppLocalizations.of(context)!.discountPercentage)),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogCtx), child: Text(AppLocalizations.of(context)!.cancel)),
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
              child: Text(AppLocalizations.of(context)!.createPromotion),
            ),
          ],
        );
      },
    );
  }
}
