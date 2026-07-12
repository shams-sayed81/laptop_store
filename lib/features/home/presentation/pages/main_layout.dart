import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../cart_wishlist/presentation/cubit/cart_cubit.dart';
import '../../../cart_wishlist/presentation/cubit/cart_state.dart';
import '../../../catalog/presentation/cubit/compare_cubit.dart';
import '../../../catalog/presentation/cubit/compare_state.dart';

class MainLayout extends StatelessWidget {
  final Widget child;

  const MainLayout({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 800;

    // Retrieve active route path to highlight active nav tab
    final GoRouterState routerState = GoRouterState.of(context);
    final String currentPath = routerState.uri.path;

    int selectedIndex = 0;
    if (currentPath.startsWith('/wishlist')) {
      selectedIndex = 1;
    } else if (currentPath.startsWith('/search')) {
      selectedIndex = 2;
    } else if (currentPath.startsWith('/cart')) {
      selectedIndex = 3;
    } else if (currentPath.startsWith('/profile')) {
      selectedIndex = 4;
    }

    void onTabTapped(int index) {
      if (index == selectedIndex) return;
      switch (index) {
        case 0:
          context.go('/');
          break;
        case 1:
          context.go('/wishlist');
          break;
        case 2:
          context.go('/search');
          break;
        case 3:
          context.go('/cart');
          break;
        case 4:
          context.go('/profile');
          break;
      }
    }

    final showFab = !isDesktop && (currentPath == '/' || currentPath == '/search');

    if (isDesktop) {
      return _buildDesktopLayout(context, isDark, selectedIndex, onTabTapped, child);
    }

    return Scaffold(
      extendBody: true,
      body: Stack(
        children: [
          child,
          const Positioned(
            bottom: 100,
            left: 16,
            right: 16,
            child: _FloatingCompareDock(),
          ),
        ],
      ),
      floatingActionButton: showFab
          ? FloatingActionButton(
              onPressed: () => context.push('/ai-assistant'),
              backgroundColor: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
              foregroundColor: isDark ? Colors.black : Colors.white,
              child: const Icon(Icons.forum_rounded),
            )
          : null,
      bottomNavigationBar: _ResponsiveWidthLimiter(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 16.0),
          child: GlassCard(
            blur: 20.0,
            opacity: 0.35,
            borderRadius: DesignSystem.borderXXL,
            border: Border.all(
              color: isDark ? Colors.white.withOpacity(0.06) : Colors.black.withOpacity(0.06),
              width: 1.2,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildNavItem(
                    context: context,
                    icon: Icons.home_rounded,
                    activeIcon: Icons.home_rounded,
                    label: AppLocalizations.of(context)!.home,
                    isSelected: selectedIndex == 0,
                    onTap: () => onTabTapped(0),
                  ),
                  _buildNavItem(
                    context: context,
                    icon: Icons.favorite_border_rounded,
                    activeIcon: Icons.favorite_rounded,
                    label: AppLocalizations.of(context)!.favorites,
                    isSelected: selectedIndex == 1,
                    onTap: () => onTabTapped(1),
                  ),
                  _buildNavItem(
                    context: context,
                    icon: Icons.search_rounded,
                    activeIcon: Icons.search_rounded,
                    label: AppLocalizations.of(context)!.search,
                    isSelected: selectedIndex == 2,
                    onTap: () => onTabTapped(2),
                  ),
                  _buildCartNavItem(
                    context: context,
                    isSelected: selectedIndex == 3,
                    onTap: () => onTabTapped(3),
                  ),
                  _buildNavItem(
                    context: context,
                    icon: Icons.person_outline_rounded,
                    activeIcon: Icons.person_rounded,
                    label: AppLocalizations.of(context)!.profile,
                    isSelected: selectedIndex == 4,
                    onTap: () => onTabTapped(4),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopLayout(
    BuildContext context,
    bool isDark,
    int selectedIndex,
    void Function(int) onTabTapped,
    Widget child,
  ) {
    final activeColor = isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent;
    final inactiveColor = isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted;
    final bgColor = isDark ? const Color(0xFF080D14) : const Color(0xFFF8FAFC);
    final borderColor = isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder;

    final navItems = [
      {'icon': Icons.home_rounded, 'label': AppLocalizations.of(context)!.home, 'index': 0},
      {'icon': Icons.search_rounded, 'label': AppLocalizations.of(context)!.search, 'index': 2},
      {'icon': Icons.favorite_border_rounded, 'label': AppLocalizations.of(context)!.favorites, 'index': 1},
      {'icon': Icons.shopping_cart_outlined, 'label': AppLocalizations.of(context)!.cart, 'index': 3},
      {'icon': Icons.person_outline_rounded, 'label': AppLocalizations.of(context)!.profile, 'index': 4},
    ];

    return Scaffold(
      body: Row(
        children: [
          // Sidebar
          Container(
            width: 220,
            decoration: BoxDecoration(
              color: bgColor,
              border: Border(
                right: BorderSide(color: borderColor, width: 1),
              ),
            ),
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Logo / Brand
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
                    child: Row(
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: activeColor,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            Icons.bolt_rounded,
                            color: isDark ? Colors.black : Colors.white,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          'VoltLuxe',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Nav Items
                  ...navItems.map((item) {
                    final idx = item['index'] as int;
                    final isSelected = selectedIndex == idx;
                    return _buildSidebarItem(
                      context: context,
                      icon: item['icon'] as IconData,
                      label: item['label'] as String,
                      isSelected: isSelected,
                      activeColor: activeColor,
                      inactiveColor: inactiveColor,
                      onTap: () => onTabTapped(idx),
                    );
                  }),

                  const Spacer(),

                  // AI Assistant sidebar entry
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                    child: _buildSidebarItem(
                      context: context,
                      icon: Icons.forum_rounded,
                      label: AppLocalizations.of(context)!.aiAssistant,
                      isSelected: false,
                      activeColor: activeColor,
                      inactiveColor: inactiveColor,
                      onTap: () => context.push('/ai-assistant'),
                    ),
                  ),

                  // Stores sidebar entry
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 0, 12, 24),
                    child: _buildSidebarItem(
                      context: context,
                      icon: Icons.map_rounded,
                      label: AppLocalizations.of(context)!.nearbyStores,
                      isSelected: false,
                      activeColor: activeColor,
                      inactiveColor: inactiveColor,
                      onTap: () => context.push('/nearby-stores'),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Main Content
          Expanded(
            child: Stack(
              children: [
                child,
                const Positioned(
                  bottom: 24,
                  left: 24,
                  right: 24,
                  child: _FloatingCompareDock(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebarItem({
    required BuildContext context,
    required IconData icon,
    required String label,
    required bool isSelected,
    required Color activeColor,
    required Color inactiveColor,
    required VoidCallback onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(DesignSystem.radiusM),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected
                    ? activeColor.withOpacity(0.1)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(DesignSystem.radiusM),
                border: isSelected
                    ? Border.all(color: activeColor.withOpacity(0.2), width: 1)
                    : null,
              ),
              child: Row(
                children: [
                  Icon(
                    icon,
                    color: isSelected ? activeColor : inactiveColor,
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    label,
                    style: TextStyle(
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                      color: isSelected ? activeColor : inactiveColor,
                      fontSize: 14,
                    ),
                  ),
                  if (isSelected) ...[
                    const Spacer(),
                    Container(
                      width: 4,
                      height: 4,
                      decoration: BoxDecoration(
                        color: activeColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required BuildContext context,
    required IconData icon,
    required IconData activeIcon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final Color activeColor = isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent;
    final Color inactiveColor = isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(DesignSystem.radiusM),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.all(4.0),
                decoration: isSelected
                    ? BoxDecoration(
                        color: activeColor.withOpacity(0.12),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: activeColor.withOpacity(0.2),
                            blurRadius: 10,
                            spreadRadius: 1,
                          )
                        ],
                      )
                    : null,
                child: Icon(
                  isSelected ? activeIcon : icon,
                  color: isSelected ? activeColor : inactiveColor,
                  size: 24,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                label,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontSize: 10,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: isSelected ? activeColor : inactiveColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCartNavItem({
    required BuildContext context,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final Color activeColor = isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent;
    final Color inactiveColor = isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted;

    return BlocBuilder<CartCubit, CartState>(
      builder: (context, state) {
        final cartCount = state.items.fold<int>(0, (sum, item) => sum + item.quantity);

        return Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(DesignSystem.radiusM),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.all(4.0),
                        decoration: isSelected
                            ? BoxDecoration(
                                color: activeColor.withOpacity(0.12),
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: activeColor.withOpacity(0.2),
                                    blurRadius: 10,
                                    spreadRadius: 1,
                                  )
                                ],
                              )
                            : null,
                        child: Icon(
                          isSelected ? Icons.shopping_cart_rounded : Icons.shopping_cart_outlined,
                          color: isSelected ? activeColor : inactiveColor,
                          size: 24,
                        ),
                      ),
                      if (cartCount > 0)
                        Positioned(
                          top: -2,
                          right: -4,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: DesignSystem.error,
                              shape: BoxShape.circle,
                            ),
                            constraints: const BoxConstraints(
                              minWidth: 16,
                              minHeight: 16,
                            ),
                            child: Text(
                              '$cartCount',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    AppLocalizations.of(context)!.cart,
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontSize: 10,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      color: isSelected ? activeColor : inactiveColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ResponsiveWidthLimiter extends StatelessWidget {
  final Widget child;

  const _ResponsiveWidthLimiter({required this.child});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    if (screenWidth > 600) {
      return Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: child,
        ),
      );
    }
    return child;
  }
}

class _FloatingCompareDock extends StatelessWidget {
  const _FloatingCompareDock();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final activeColor = isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent;

    return BlocBuilder<CompareCubit, CompareState>(
      builder: (context, state) {
        final items = state.items;
        final visible = items.isNotEmpty;

        return AnimatedSlide(
          offset: visible ? Offset.zero : const Offset(0, 1.5),
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutBack,
          child: AnimatedOpacity(
            opacity: visible ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 200),
            child: visible
                ? Center(
                    child: Container(
                      constraints: const BoxConstraints(maxWidth: 600),
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      child: GlassCard(
                        blur: 24.0,
                        opacity: 0.85,
                        borderRadius: DesignSystem.borderXXL,
                        border: Border.all(
                          color: isDark ? Colors.white.withOpacity(0.08) : Colors.black.withOpacity(0.08),
                          width: 1.5,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: activeColor.withOpacity(0.12),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.compare_arrows_rounded,
                                  color: activeColor,
                                  size: 20,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: SizedBox(
                                  height: 40,
                                  child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: items.length,
                                    itemBuilder: (context, index) {
                                      final laptop = items[index];
                                      return Stack(
                                        clipBehavior: Clip.none,
                                        children: [
                                          Container(
                                            width: 40,
                                            height: 40,
                                            margin: const EdgeInsets.only(right: 12),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(8),
                                              border: Border.all(
                                                color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder,
                                                width: 1,
                                              ),
                                              image: DecorationImage(
                                                image: NetworkImage(laptop.imageUrl),
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                          Positioned(
                                            top: -6,
                                            right: 6,
                                            child: GestureDetector(
                                              onTap: () => context.read<CompareCubit>().removeFromCompare(laptop.id),
                                              child: Container(
                                                padding: const EdgeInsets.all(2),
                                                decoration: const BoxDecoration(
                                                  color: DesignSystem.error,
                                                  shape: BoxShape.circle,
                                                ),
                                                child: const Icon(
                                                  Icons.close_rounded,
                                                  color: Colors.white,
                                                  size: 10,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                                ),
                              ),
                              TextButton(
                                onPressed: () => context.read<CompareCubit>().clearCompare(),
                                style: TextButton.styleFrom(
                                  foregroundColor: isDark ? Colors.white70 : Colors.black54,
                                ),
                                child: Text(AppLocalizations.of(context)!.clear, style: const TextStyle(fontSize: 13)),
                              ),
                              const SizedBox(width: 8),
                              ElevatedButton(
                                onPressed: () => context.push('/compare'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: activeColor,
                                  foregroundColor: isDark ? Colors.black : Colors.white,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                ),
                                child: Text(
                                  AppLocalizations.of(context)!.compareWithCount(items.length),
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        );
      },
    );
  }
}
