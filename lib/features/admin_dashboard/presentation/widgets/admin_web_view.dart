import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:laptop_store/features/authentication/presentation/cubit/auth_cubit.dart';
import '../../../../core/theme/design_system.dart';
import '../cubit/admin_state.dart';
import 'panels/admin_overview_panel.dart';
import 'panels/admin_sellers_panel.dart';
import 'panels/admin_products_panel.dart';
import 'panels/admin_categories_brands_panel.dart';
import 'panels/admin_banners_panel.dart';
import 'panels/admin_coupons_panel.dart';
import 'panels/admin_orders_customers_panels.dart';
import 'panels/admin_misc_panels.dart';

class AdminWebView extends StatefulWidget {
  final AdminLoaded state;

  const AdminWebView({super.key, required this.state});

  @override
  State<AdminWebView> createState() => _AdminWebViewState();
}

class _AdminWebViewState extends State<AdminWebView> {
  int _selectedTabIndex = 0;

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
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
                  alignment: Alignment.centerLeft,
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: isDark ? DesignSystem.darkPrimary.withOpacity(0.12) : DesignSystem.lightAccent.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(Icons.admin_panel_settings_rounded, color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent, size: 24),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('VoltLuxe', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, letterSpacing: 0.5)),
                          Text('Admin Console', style: TextStyle(color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary, fontSize: 11, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ],
                  ),
                ),
                Divider(height: 1, color: borderColor),

                // Sidebar Navigation Links List
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                    itemCount: tabs.length,
                    itemBuilder: (ctx, idx) {
                      final tab = tabs[idx];
                      final isSelected = _selectedTabIndex == idx;
                      final activeColor = isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent;

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 4.0),
                        child: InkWell(
                          onTap: () => setState(() => _selectedTabIndex = idx),
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                            decoration: BoxDecoration(
                              color: isSelected ? activeColor.withOpacity(0.1) : Colors.transparent,
                              borderRadius: BorderRadius.circular(8),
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
        return AdminOverviewPanel(state: widget.state);
      case 1:
        return AdminSellersPanel(state: widget.state);
      case 2:
        return AdminProductsPanel(state: widget.state);
      case 3:
        return AdminCategoriesBrandsPanel(state: widget.state);
      case 4:
        return AdminBannersPanel(state: widget.state);
      case 5:
        return AdminCouponsPanel(state: widget.state);
      case 6:
        return AdminOrdersPanel(state: widget.state);
      case 7:
        return AdminCustomersPanel(state: widget.state);
      case 8:
        return AdminReviewsPanel(state: widget.state);
      case 9:
        return AdminReportsPanel(state: widget.state);
      case 10:
        return AdminSettingsPanel(state: widget.state);
      default:
        return const Center(child: Text('Dashboard panel coming soon.'));
    }
  }
}
