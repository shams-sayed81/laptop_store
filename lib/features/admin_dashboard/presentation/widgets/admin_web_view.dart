import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../core/widgets/dashboard_chart.dart';
import '../../../../core/widgets/dashboard_kpi_card.dart';
import '../../../../features/catalog/domain/entities/brand.dart';
import '../../../../features/catalog/domain/entities/category.dart';
import '../../../../features/catalog/domain/entities/laptop.dart';
import '../../../../features/orders/domain/entities/order.dart';
import '../cubit/admin_cubit.dart';
import '../cubit/admin_state.dart';

class AdminWebView extends StatefulWidget {
  final AdminLoaded state;

  const AdminWebView({super.key, required this.state});

  @override
  State<AdminWebView> createState() => _AdminWebViewState();
}

class _AdminWebViewState extends State<AdminWebView> {
  int _selectedTabIndex = 0;
  String _sellerSearchQuery = '';
  String _productSearchQuery = '';
  String _orderSearchQuery = '';

  final _couponCodeController = TextEditingController();
  final _couponDiscountController = TextEditingController();
  String _couponType = 'percentage';

  final _bannerTitleController = TextEditingController();
  final _bannerSubtitleController = TextEditingController();
  final _bannerImageController = TextEditingController();
  final _bannerTagController = TextEditingController();

  final _catNameController = TextEditingController();
  final _catIconController = TextEditingController();

  final _brandNameController = TextEditingController();
  final _brandLogoController = TextEditingController();

  final _announcementTitleController = TextEditingController();
  final _announcementMsgController = TextEditingController();
  String _announcementAudience = 'all';

  @override
  void dispose() {
    _couponCodeController.dispose();
    _couponDiscountController.dispose();
    _bannerTitleController.dispose();
    _bannerSubtitleController.dispose();
    _bannerImageController.dispose();
    _bannerTagController.dispose();
    _catNameController.dispose();
    _catIconController.dispose();
    _brandNameController.dispose();
    _brandLogoController.dispose();
    _announcementTitleController.dispose();
    _announcementMsgController.dispose();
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
      {'label': 'Dashboard Overview', 'icon': Icons.dashboard_rounded},
      {'label': 'Seller Management', 'icon': Icons.storefront_rounded},
      {'label': 'Product Management', 'icon': Icons.laptop_chromebook_rounded},
      {'label': 'Category & Brand', 'icon': Icons.category_rounded},
      {'label': 'Banners Slider', 'icon': Icons.view_carousel_rounded},
      {'label': 'Coupon Code Manager', 'icon': Icons.local_offer_rounded},
      {'label': 'Order Manager', 'icon': Icons.receipt_long_rounded},
      {'label': 'Customer Accounts', 'icon': Icons.people_outline_rounded},
      {'label': 'Review Moderation', 'icon': Icons.rate_review_outlined},
      {'label': 'Financial Reports', 'icon': Icons.analytics_outlined},
      {'label': 'Platform Settings', 'icon': Icons.settings_rounded},
    ];

    return Scaffold(
      body: Row(
        children: [
          // Sticky Sidebar
          Container(
            width: 250,
            decoration: BoxDecoration(
              color: sidebarBg,
              border: Border(right: BorderSide(color: borderColor, width: 1.2)),
            ),
            child: Column(
              children: [
                // Branding Header
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 16.0),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.shield_rounded, color: Colors.black, size: 20),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'VoltLuxe Admin',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                    ],
                  ),
                ),
                Divider(height: 1, color: borderColor),
                
                // Sidebar Options List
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
                                Expanded(
                                  child: Text(
                                    tab['label'] as String,
                                    style: TextStyle(
                                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                      fontSize: 13.5,
                                      color: isSelected
                                          ? (isDark ? DesignSystem.darkTextPrimary : DesignSystem.lightAccent)
                                          : (isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary),
                                    ),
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
                
                // Back to Hub Profile Option
                ListTile(
                  leading: const Icon(Icons.arrow_back_rounded),
                  title: const Text('Back to Storefront', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                  onTap: () => context.pop(),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),

          // Main View Content Workspace Scroller
          Expanded(
            child: Container(
              color: contentBg,
              padding: const EdgeInsets.all(32.0),
              child: _buildSelectedTabContent(isDark, theme),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectedTabContent(bool isDark, ThemeData theme) {
    switch (_selectedTabIndex) {
      case 0:
        return _buildOverviewPanel(isDark, theme);
      case 1:
        return _buildSellersPanel(isDark, theme);
      case 2:
        return _buildProductsPanel(isDark, theme);
      case 3:
        return _buildCategoriesBrandsPanel(isDark, theme);
      case 4:
        return _buildBannersPanel(isDark, theme);
      case 5:
        return _buildCouponsPanel(isDark, theme);
      case 6:
        return _buildOrdersPanel(isDark, theme);
      case 7:
        return _buildCustomersPanel(isDark, theme);
      case 8:
        return _buildReviewsPanel(isDark, theme);
      case 9:
        return _buildReportsPanel(isDark, theme);
      case 10:
        return _buildSettingsPanel(isDark, theme);
      default:
        return const Center(child: Text('Dashboard panel coming soon.'));
    }
  }

  // --- 1. OVERVIEW PANEL ---
  Widget _buildOverviewPanel(bool isDark, ThemeData theme) {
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
                    const Text('Platform Statistics', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
                    Text(
                      'Real-time overview of the VoltLuxe marketplace ecosystem.',
                      style: TextStyle(color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary),
                    ),
                  ],
                ),
                ElevatedButton.icon(
                  onPressed: () => _showAnnouncementDialog(context, isDark),
                  icon: const Icon(Icons.campaign_outlined),
                  label: const Text('Send Broadcast Announcement'),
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
                  title: 'Total Revenue',
                  value: '\$${widget.state.totalRevenue.toStringAsFixed(2)}',
                  icon: Icons.monetization_on_outlined,
                  color: DesignSystem.success,
                  trend: '+18.4%',
                ),
                DashboardKpiCard(
                  title: 'Monthly Revenue',
                  value: '\$${widget.state.monthlyRevenue.toStringAsFixed(2)}',
                  icon: Icons.calendar_today_outlined,
                  color: DesignSystem.success,
                  trend: '+12.1%',
                ),
                DashboardKpiCard(
                  title: 'Today\'s Sales',
                  value: '\$${widget.state.todaySales.toStringAsFixed(2)}',
                  icon: Icons.trending_up_outlined,
                  color: DesignSystem.success,
                  trend: '+4.2%',
                ),
                DashboardKpiCard(
                  title: 'Pending Orders',
                  value: '${widget.state.pendingOrdersCount}',
                  icon: Icons.hourglass_empty_outlined,
                  color: const Color(0xFFF59E0B),
                  subtitle: 'Awaiting fulfillment',
                ),
                DashboardKpiCard(
                  title: 'Active Sellers',
                  value: '${widget.state.activeSellersCount}',
                  icon: Icons.storefront_outlined,
                  color: accentColor,
                  subtitle: 'Verified vendors',
                ),
                DashboardKpiCard(
                  title: 'Pending Sellers',
                  value: '${widget.state.pendingSellersCount}',
                  icon: Icons.pending_actions_outlined,
                  color: const Color(0xFFF59E0B),
                  subtitle: 'Pending verification',
                ),
                DashboardKpiCard(
                  title: 'Total Customers',
                  value: '${widget.state.totalCustomersCount}',
                  icon: Icons.people_outline_rounded,
                  color: accentColor,
                  subtitle: 'Registered buyers',
                ),
                DashboardKpiCard(
                  title: 'Active Coupons',
                  value: '${widget.state.activeCouponsCount}',
                  icon: Icons.local_offer_outlined,
                  color: const Color(0xFF8B5CF6),
                  subtitle: 'Promo codes',
                ),
                DashboardKpiCard(
                  title: 'Average Order Value',
                  value: '\$${widget.state.avgOrderValue.toStringAsFixed(2)}',
                  icon: Icons.shopping_bag_outlined,
                  color: accentColor,
                  subtitle: 'Basket mean value',
                ),
                DashboardKpiCard(
                  title: 'Conversion Rate',
                  value: '${widget.state.conversionRate.toStringAsFixed(1)}%',
                  icon: Icons.analytics_outlined,
                  color: const Color(0xFF8B5CF6),
                  subtitle: 'Visitor checkouts',
                ),
                DashboardKpiCard(
                  title: 'Support Tickets',
                  value: '${widget.state.supportTicketsCount}',
                  icon: Icons.support_agent_outlined,
                  color: const Color(0xFFEF4444),
                  subtitle: 'Unresolved issues',
                ),
                DashboardKpiCard(
                  title: 'Return Rate',
                  value: '${widget.state.returnRate.toStringAsFixed(1)}%',
                  icon: Icons.assignment_return_outlined,
                  color: const Color(0xFFEF4444),
                  subtitle: 'Product returns',
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Charts Grid Section (Line + Pie)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: DashboardChart(
                    title: 'Revenue Analytics Trend',
                    type: DashboardChartType.line,
                    primaryColor: accentColor,
                    valuePrefix: '\$',
                    items: [
                      DashboardChartItem(label: 'Jan', value: 12000),
                      DashboardChartItem(label: 'Feb', value: 19000),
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
                    title: 'Top Laptops Sales Share',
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

  // --- 2. SELLERS PANEL ---
  Widget _buildSellersPanel(bool isDark, ThemeData theme) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Seller Management', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
          const SizedBox(height: 20),
          
          // Pending Seller Requests table
          if (widget.state.sellerRequests.isNotEmpty) ...[
            const Text('Pending Registration Requests', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: DesignSystem.warning)),
            const SizedBox(height: 10),
            Table(
              border: TableBorder.all(color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder, width: 1, borderRadius: BorderRadius.circular(8)),
              columnWidths: const {
                0: FlexColumnWidth(2),
                1: FlexColumnWidth(3),
                2: FlexColumnWidth(2),
                3: FlexColumnWidth(2),
                4: FlexColumnWidth(2),
              },
              children: [
                TableRow(
                  decoration: BoxDecoration(color: isDark ? DesignSystem.darkCard : Colors.grey.shade200),
                  children: const [
                    TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Store Name', style: TextStyle(fontWeight: FontWeight.bold)))),
                    TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Description', style: TextStyle(fontWeight: FontWeight.bold)))),
                    TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Email', style: TextStyle(fontWeight: FontWeight.bold)))),
                    TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Location', style: TextStyle(fontWeight: FontWeight.bold)))),
                    TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Actions', style: TextStyle(fontWeight: FontWeight.bold)))),
                  ],
                ),
                ...widget.state.sellerRequests.map((req) {
                  return TableRow(
                    children: [
                      TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(req['name']))),
                      TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(req['description'], maxLines: 1, overflow: TextOverflow.ellipsis))),
                      TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(req['email']))),
                      TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(req['location']))),
                      TableCell(
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.check_circle_outline, color: DesignSystem.success),
                                onPressed: () => context.read<AdminCubit>().approveSeller(req['id']),
                              ),
                              IconButton(
                                icon: const Icon(Icons.cancel_outlined, color: DesignSystem.error),
                                onPressed: () => context.read<AdminCubit>().rejectSeller(req['id']),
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
            const SizedBox(height: 32),
          ],

          // Active Sellers list
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Active Sellers & Storefronts', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ElevatedButton.icon(
                onPressed: () => _showAddSellerDialog(context, isDark),
                icon: const Icon(Icons.add, size: 16),
                label: const Text('Add New Seller'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: widget.state.activeSellersCount,
            itemBuilder: (ctx, idx) {
              // Extract unique stores
              final storeList = widget.state.laptops.map((l) => l.storeId).toSet().toList();
              if (idx >= storeList.length) return const SizedBox.shrink();
              final storeId = storeList[idx];

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      const Icon(Icons.storefront_rounded, size: 36, color: Colors.blueAccent),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              storeId.toUpperCase().replaceAll('_', ' '),
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            const Text('Status: Active Seller | Verified Marketplace Store'),
                          ],
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () => context.read<AdminCubit>().suspendSeller(storeId),
                        icon: const Icon(Icons.block, color: DesignSystem.error, size: 16),
                        label: const Text('Suspend Store', style: TextStyle(color: DesignSystem.error)),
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

  // --- 3. PRODUCTS PANEL ---
  Widget _buildProductsPanel(bool isDark, ThemeData theme) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Product Management', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
          const SizedBox(height: 20),
          Table(
            border: TableBorder.all(color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder, width: 1, borderRadius: BorderRadius.circular(8)),
            columnWidths: const {
              0: FlexColumnWidth(1),
              1: FlexColumnWidth(3),
              2: FlexColumnWidth(1.5),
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
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Store', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Price', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Stock', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Actions', style: TextStyle(fontWeight: FontWeight.bold)))),
                ],
              ),
              ...widget.state.laptops.map((laptop) {
                return TableRow(
                  children: [
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(laptop.brand))),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(laptop.name))),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(laptop.storeName))),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text('\$${laptop.price}'))),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text('${laptop.stockCount}'))),
                    TableCell(
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: Row(
                          children: [
                            IconButton(
                              tooltip: 'Feature / Hot Deal',
                              icon: Icon(
                                laptop.isHotDeal ? Icons.star : Icons.star_border,
                                color: Colors.amber,
                              ),
                              onPressed: () => context.read<AdminCubit>().featureProduct(laptop.id, !laptop.isHotDeal),
                            ),
                            IconButton(
                              tooltip: 'Adjust Price',
                              icon: const Icon(Icons.edit_note, color: Colors.blue),
                              onPressed: () => _showEditProductPriceDialog(context, laptop, isDark),
                            ),
                            IconButton(
                              tooltip: 'Delete Product',
                              icon: const Icon(Icons.delete_outline, color: DesignSystem.error),
                              onPressed: () => context.read<AdminCubit>().deleteProduct(laptop.id),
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

  // --- 4. CATEGORIES & BRANDS PANEL ---
  Widget _buildCategoriesBrandsPanel(bool isDark, ThemeData theme) {
    return SingleChildScrollView(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Categories
          Expanded(
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Categories Management', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _catNameController,
                            decoration: const InputDecoration(labelText: 'Name', hintText: 'e.g. Workstation'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: _catIconController,
                            decoration: const InputDecoration(labelText: 'Icon', hintText: 'e.g. computer'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        IconButton.filled(
                          onPressed: () {
                            if (_catNameController.text.isNotEmpty) {
                              context.read<AdminCubit>().addCategory(_catNameController.text, _catIconController.text);
                              _catNameController.clear();
                              _catIconController.clear();
                            }
                          },
                          icon: const Icon(Icons.add),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: widget.state.categories.length,
                      itemBuilder: (ctx, idx) {
                        final cat = widget.state.categories[idx];
                        return ListTile(
                          title: Text(cat.name),
                          subtitle: Text('Icon: ${cat.iconName} | Products Count: ${cat.laptopCount}'),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete_outline, color: DesignSystem.error),
                            onPressed: () => context.read<AdminCubit>().deleteCategory(cat.id),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 24),

          // Brands
          Expanded(
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Brands Management', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _brandNameController,
                            decoration: const InputDecoration(labelText: 'Brand Name', hintText: 'e.g. Acer'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: _brandLogoController,
                            decoration: const InputDecoration(labelText: 'Logo URL', hintText: 'Optional logo link'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        IconButton.filled(
                          onPressed: () {
                            if (_brandNameController.text.isNotEmpty) {
                              context.read<AdminCubit>().addBrand(_brandNameController.text, _brandLogoController.text);
                              _brandNameController.clear();
                              _brandLogoController.clear();
                            }
                          },
                          icon: const Icon(Icons.add),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: widget.state.brands.length,
                      itemBuilder: (ctx, idx) {
                        final b = widget.state.brands[idx];
                        return ListTile(
                          leading: CircleAvatar(
                            backgroundImage: NetworkImage(b.logoUrl),
                            radius: 18,
                          ),
                          title: Text(b.name),
                          subtitle: Text('Products count: ${b.laptopCount}'),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete_outline, color: DesignSystem.error),
                            onPressed: () => context.read<AdminCubit>().deleteBrand(b.id),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- 5. BANNERS PANEL ---
  Widget _buildBannersPanel(bool isDark, ThemeData theme) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Homepage Banners Manager', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
              ElevatedButton.icon(
                onPressed: () => _showAddBannerDialog(context, isDark),
                icon: const Icon(Icons.add, size: 16),
                label: const Text('Add Slider Banner'),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: widget.state.banners.length,
            itemBuilder: (context, index) {
              final b = widget.state.banners[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 16),
                child: Row(
                  children: [
                    Container(
                      width: 150,
                      height: 90,
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), bottomLeft: Radius.circular(16)),
                        image: DecorationImage(image: NetworkImage(b['imageUrl'] ?? ''), fit: BoxFit.cover),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(b['title'] ?? '', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          Text(b['subtitle'] ?? '', style: const TextStyle(fontSize: 13)),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(color: Colors.blueAccent.withOpacity(0.12), borderRadius: BorderRadius.circular(8)),
                            child: Text(b['tag'] ?? '', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.blueAccent)),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_upward_rounded),
                          onPressed: index == 0 ? null : () => context.read<AdminCubit>().reorderBanners(index, index - 1),
                        ),
                        IconButton(
                          icon: const Icon(Icons.arrow_downward_rounded),
                          onPressed: index == widget.state.banners.length - 1 ? null : () => context.read<AdminCubit>().reorderBanners(index, index + 1),
                        ),
                      ],
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline, color: DesignSystem.error),
                      onPressed: () => context.read<AdminCubit>().deleteBanner(index),
                    ),
                    const SizedBox(width: 16),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // --- 6. COUPONS PANEL ---
  Widget _buildCouponsPanel(bool isDark, ThemeData theme) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Marketplace Coupons Code Manager', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
              ElevatedButton.icon(
                onPressed: () => _showAddCouponDialog(context, isDark),
                icon: const Icon(Icons.add, size: 16),
                label: const Text('Generate Coupon'),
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
              3: FlexColumnWidth(1.5),
              4: FlexColumnWidth(2.5),
              5: FlexColumnWidth(2),
            },
            children: [
              TableRow(
                decoration: BoxDecoration(color: isDark ? DesignSystem.darkCard : Colors.grey.shade200),
                children: const [
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Promo Code', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Discount', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Type', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Status', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Expiry', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Actions', style: TextStyle(fontWeight: FontWeight.bold)))),
                ],
              ),
              ...widget.state.coupons.map((coupon) {
                final isExpired = (coupon['expiryDate'] as DateTime).isBefore(DateTime.now());
                final statusStr = isExpired ? 'Expired' : (coupon['isActive'] ? 'Active' : 'Inactive');
                final statusColor = isExpired ? DesignSystem.error : (coupon['isActive'] ? DesignSystem.success : DesignSystem.warning);

                return TableRow(
                  children: [
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(coupon['code'], style: const TextStyle(fontWeight: FontWeight.bold)))),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(coupon['type'] == 'percentage' ? '${coupon['discount']}%' : '\$${coupon['discount']}'))),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(coupon['type'].toString().toUpperCase()))),
                    TableCell(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Text(
                          statusStr,
                          style: TextStyle(color: statusColor, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(coupon['expiryDate'].toString().substring(0, 10)))),
                    TableCell(
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: Row(
                          children: [
                            IconButton(
                              tooltip: 'Toggle Status',
                              icon: Icon(coupon['isActive'] ? Icons.visibility : Icons.visibility_off, color: Colors.blue),
                              onPressed: () => context.read<AdminCubit>().toggleCouponActive(coupon['code']),
                            ),
                            IconButton(
                              tooltip: 'Force Expire',
                              icon: const Icon(Icons.lock_clock, color: Colors.orange),
                              onPressed: () => context.read<AdminCubit>().expireCoupon(coupon['code']),
                            ),
                            IconButton(
                              tooltip: 'Delete',
                              icon: const Icon(Icons.delete_outline, color: DesignSystem.error),
                              onPressed: () => context.read<AdminCubit>().deleteCoupon(coupon['code']),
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

  // --- 7. ORDERS PANEL ---
  Widget _buildOrdersPanel(bool isDark, ThemeData theme) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Order Management Console', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
          const SizedBox(height: 20),
          Table(
            border: TableBorder.all(color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder, width: 1, borderRadius: BorderRadius.circular(8)),
            columnWidths: const {
              0: FlexColumnWidth(1.5),
              1: FlexColumnWidth(1.2),
              2: FlexColumnWidth(1.5),
              3: FlexColumnWidth(1.2),
              4: FlexColumnWidth(1.5),
              5: FlexColumnWidth(1.5),
            },
            children: [
              TableRow(
                decoration: BoxDecoration(color: isDark ? DesignSystem.darkCard : Colors.grey.shade200),
                children: const [
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Order ID', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Date', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Payment', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Total', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Status', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Change Status', style: TextStyle(fontWeight: FontWeight.bold)))),
                ],
              ),
              ...widget.state.orders.map((order) {
                return TableRow(
                  children: [
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(order.id, style: const TextStyle(fontWeight: FontWeight.bold)))),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(order.createdAt.toString().substring(0, 10)))),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(order.paymentMethod))),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text('\$${order.total.toStringAsFixed(2)}'))),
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
                    TableCell(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        child: DropdownButton<String>(
                          value: order.status,
                          underline: const SizedBox.shrink(),
                          onChanged: (val) {
                            if (val != null) {
                              context.read<AdminCubit>().updateOrderStatus(order.id, val);
                            }
                          },
                          items: const [
                            DropdownMenuItem(value: 'Pending', child: Text('Pending')),
                            DropdownMenuItem(value: 'Dispatched', child: Text('Dispatched')),
                            DropdownMenuItem(value: 'Delivered', child: Text('Delivered')),
                            DropdownMenuItem(value: 'Cancelled', child: Text('Cancelled')),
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

  // --- 8. CUSTOMERS PANEL ---
  Widget _buildCustomersPanel(bool isDark, ThemeData theme) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Customer Accounts List', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
          const SizedBox(height: 20),
          Table(
            border: TableBorder.all(color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder, width: 1, borderRadius: BorderRadius.circular(8)),
            columnWidths: const {
              0: FlexColumnWidth(1),
              1: FlexColumnWidth(2),
              2: FlexColumnWidth(2.5),
              3: FlexColumnWidth(2),
              4: FlexColumnWidth(1.5),
              5: FlexColumnWidth(1.8),
            },
            children: [
              TableRow(
                decoration: BoxDecoration(color: isDark ? DesignSystem.darkCard : Colors.grey.shade200),
                children: const [
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Avatar', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Full Name', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Email Address', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Phone', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Status', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Actions', style: TextStyle(fontWeight: FontWeight.bold)))),
                ],
              ),
              ...widget.state.customers.map((c) {
                final isBlocked = c['status'] == 'Blocked';
                return TableRow(
                  children: [
                    TableCell(
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: CircleAvatar(backgroundImage: NetworkImage(c['avatarUrl']), radius: 16),
                      ),
                    ),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(c['name']))),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(c['email']))),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(c['phone']))),
                    TableCell(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Text(
                          c['status'],
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: isBlocked ? DesignSystem.error : DesignSystem.success,
                          ),
                        ),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: ElevatedButton(
                          onPressed: () => context.read<AdminCubit>().toggleCustomerBlock(c['id']),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isBlocked ? DesignSystem.success : DesignSystem.error,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          ),
                          child: Text(isBlocked ? 'Activate' : 'Block'),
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

  // --- 9. REVIEWS PANEL ---
  Widget _buildReviewsPanel(bool isDark, ThemeData theme) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Customer Review Moderation', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
          const SizedBox(height: 20),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: widget.state.reviews.length,
            itemBuilder: (ctx, idx) {
              final review = widget.state.reviews[idx];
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
                                Text('Laptop: ${review['laptopName']}', style: TextStyle(fontSize: 12, color: isDark ? Colors.white70 : Colors.black87)),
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
                            label: Text(isHidden ? 'Unhide' : 'Hide Review'),
                          ),
                          const SizedBox(width: 12),
                          TextButton.icon(
                            onPressed: () => context.read<AdminCubit>().reportReview(review['id']),
                            icon: const Icon(Icons.report, size: 16),
                            label: Text(isReported ? 'Dismiss Report' : 'Flag/Report'),
                          ),
                          const SizedBox(width: 12),
                          TextButton.icon(
                            onPressed: () => context.read<AdminCubit>().deleteReview(review['laptopId'], review['id']),
                            icon: const Icon(Icons.delete_outline, color: DesignSystem.error, size: 16),
                            label: const Text('Delete Permanently', style: TextStyle(color: DesignSystem.error)),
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

  // --- 10. REPORTS PANEL ---
  Widget _buildReportsPanel(bool isDark, ThemeData theme) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Marketplace Analytics Reports', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
              ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Simulating export... PDF and Excel templates generated successfully.')),
                  );
                },
                icon: const Icon(Icons.download_rounded, size: 16),
                label: const Text('Export Analytics to Excel'),
              ),
            ],
          ),
          const SizedBox(height: 20),
          
          // Show quick summary text of prepared metrics
          const Card(
            child: Padding(
              padding: EdgeInsets.all(20.0),
              child: Text(
                'Ready-for-export report templates: \n'
                '• Revenue Report (aggregated sales volume, tax collections, store revenues share)\n'
                '• Sellers Performance Summary (rating scores, active product counts, orders counts)\n'
                '• Product Catalog Statistics (average price, stock level warnings, hot deals click-through)\n'
                '• Customer History Log (purchase totals, loyalty points stats, registration growth)',
                style: TextStyle(fontSize: 14, height: 1.6),
              ),
            ),
          ),
          
          const SizedBox(height: 24),
          DashboardChart(
            title: 'Monthly Order Count Analytics',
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

  // --- 11. SETTINGS PANEL ---
  Widget _buildSettingsPanel(bool isDark, ThemeData theme) {
    final taxController = TextEditingController(text: widget.state.taxRate.toString());
    final shippingController = TextEditingController(text: widget.state.shippingFee.toString());

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Marketplace Platform Settings', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
          const SizedBox(height: 24),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Taxes & Escrow Configuration', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: taxController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(labelText: 'Default Tax Rate (e.g. 0.12)', hintText: '0.10'),
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: TextField(
                          controller: shippingController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(labelText: 'Marketplace Shipping Fee (\$)', hintText: '15.0'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text('Active Payment Channels', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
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
                                double.tryParse(taxController.text) ?? widget.state.taxRate,
                                double.tryParse(shippingController.text) ?? widget.state.shippingFee,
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
                            double.tryParse(taxController.text) ?? widget.state.taxRate,
                            double.tryParse(shippingController.text) ?? widget.state.shippingFee,
                            widget.state.paymentMethods,
                          );
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Platform configuration settings updated successfully.')),
                      );
                    },
                    child: const Text('Save Platform Settings'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- dialogs & prompts helper widgets ---

  void _showAddSellerDialog(BuildContext context, bool isDark) {
    final nameCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final locCtrl = TextEditingController();
    final emailCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          title: const Text('Register New Seller Store'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Store Name')),
                TextField(controller: descCtrl, decoration: const InputDecoration(labelText: 'Description')),
                TextField(controller: locCtrl, decoration: const InputDecoration(labelText: 'Location')),
                TextField(controller: emailCtrl, decoration: const InputDecoration(labelText: 'Email')),
                TextField(controller: phoneCtrl, decoration: const InputDecoration(labelText: 'Phone')),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogCtx), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                if (nameCtrl.text.isNotEmpty) {
                  context.read<AdminCubit>().addSeller(
                        nameCtrl.text,
                        descCtrl.text,
                        '',
                        locCtrl.text,
                        emailCtrl.text,
                        phoneCtrl.text,
                      );
                  Navigator.pop(dialogCtx);
                }
              },
              child: const Text('Add Store'),
            ),
          ],
        );
      },
    );
  }

  void _showEditProductPriceDialog(BuildContext context, Laptop laptop, bool isDark) {
    final priceCtrl = TextEditingController(text: laptop.price.toString());

    showDialog(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          title: Text('Edit Price: ${laptop.name}'),
          content: TextField(
            controller: priceCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Price (\$)'),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogCtx), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                final price = double.tryParse(priceCtrl.text);
                if (price != null) {
                  context.read<AdminCubit>().editProductPrice(laptop.id, price);
                  Navigator.pop(dialogCtx);
                }
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  void _showAddBannerDialog(BuildContext context, bool isDark) {
    _bannerTitleController.clear();
    _bannerSubtitleController.clear();
    _bannerImageController.clear();
    _bannerTagController.clear();

    showDialog(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          title: const Text('Add Homepage Slider Banner'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: _bannerTitleController, decoration: const InputDecoration(labelText: 'Title')),
                TextField(controller: _bannerSubtitleController, decoration: const InputDecoration(labelText: 'Subtitle')),
                TextField(controller: _bannerImageController, decoration: const InputDecoration(labelText: 'Image Link (Unsplash)')),
                TextField(controller: _bannerTagController, decoration: const InputDecoration(labelText: 'Action Tag (e.g. Shop now)')),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogCtx), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                if (_bannerTitleController.text.isNotEmpty) {
                  context.read<AdminCubit>().addBanner(
                        _bannerTitleController.text,
                        _bannerSubtitleController.text,
                        _bannerImageController.text.isNotEmpty
                            ? _bannerImageController.text
                            : 'https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=800',
                        _bannerTagController.text.isNotEmpty ? _bannerTagController.text : 'Discover',
                      );
                  Navigator.pop(dialogCtx);
                }
              },
              child: const Text('Add Banner'),
            ),
          ],
        );
      },
    );
  }

  void _showAddCouponDialog(BuildContext context, bool isDark) {
    _couponCodeController.clear();
    _couponDiscountController.clear();
    _couponType = 'percentage';

    showDialog(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          title: const Text('Add Coupon Promo Code'),
          content: StatefulBuilder(
            builder: (ctx, setState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(controller: _couponCodeController, decoration: const InputDecoration(labelText: 'Promo Code (e.g. FLASH30)')),
                  const SizedBox(height: 8),
                  TextField(controller: _couponDiscountController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Discount Value')),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      const Text('Type:'),
                      ChoiceChip(
                        label: const Text('Percentage (%)'),
                        selected: _couponType == 'percentage',
                        onSelected: (sel) => setState(() => _couponType = 'percentage'),
                      ),
                      ChoiceChip(
                        label: const Text('Fixed Amount (\$)'),
                        selected: _couponType == 'fixed',
                        onSelected: (sel) => setState(() => _couponType = 'fixed'),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogCtx), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                final discount = double.tryParse(_couponDiscountController.text);
                if (_couponCodeController.text.isNotEmpty && discount != null) {
                  context.read<AdminCubit>().addCoupon(
                        _couponCodeController.text,
                        discount,
                        _couponType,
                        true,
                        DateTime.now().add(const Duration(days: 30)),
                      );
                  Navigator.pop(dialogCtx);
                }
              },
              child: const Text('Generate'),
            ),
          ],
        );
      },
    );
  }

  void _showAnnouncementDialog(BuildContext context, bool isDark) {
    _announcementTitleController.clear();
    _announcementMsgController.clear();
    _announcementAudience = 'all';

    showDialog(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          title: const Text('Send Broadcast Announcement'),
          content: StatefulBuilder(
            builder: (ctx, setState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(controller: _announcementTitleController, decoration: const InputDecoration(labelText: 'Subject Title')),
                  const SizedBox(height: 8),
                  TextField(controller: _announcementMsgController, decoration: const InputDecoration(labelText: 'Message Body')),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      const Text('Audience:'),
                      ChoiceChip(
                        label: const Text('All Users'),
                        selected: _announcementAudience == 'all',
                        onSelected: (sel) => setState(() => _announcementAudience = 'all'),
                      ),
                      ChoiceChip(
                        label: const Text('Sellers Only'),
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
            TextButton(onPressed: () => Navigator.pop(dialogCtx), child: const Text('Cancel')),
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
              child: const Text('Send Broadcast'),
            ),
          ],
        );
      },
    );
  }
}
