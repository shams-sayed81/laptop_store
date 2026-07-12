import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../core/widgets/custom_scaffold.dart';
import '../../../../core/widgets/glow_container.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/widgets/laptop_card.dart';
import '../../../../core/widgets/store_card.dart';
import '../../../../core/widgets/category_chip.dart';
import '../../../../core/widgets/loading_skeleton.dart';
import '../../../cart_wishlist/presentation/cubit/wishlist_cubit.dart';
import '../../../cart_wishlist/presentation/cubit/wishlist_state.dart';
import '../cubit/catalog_cubit.dart';
import '../cubit/catalog_state.dart';
import '../cubit/compare_cubit.dart';
import '../cubit/compare_state.dart';
import '../cubit/search_cubit.dart';
import '../../../reviews/presentation/cubit/review_reminder_cubit.dart';
import '../../../reviews/presentation/cubit/review_reminder_state.dart';
import '../../../reviews/presentation/widgets/review_reminder_bottom_sheet.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    context.read<CatalogCubit>().loadCatalog();
    // Check and trigger review reminder if any delivered unreviewed products exist
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<ReviewReminderCubit>().checkAndMaybeShowReminder();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return CustomScaffold(
      safeAreaTop: true,
      safeAreaBottom: false,
      body: BlocListener<ReviewReminderCubit, ReviewReminderState>(
        listener: (context, reminderState) {
          if (reminderState is ReviewReminderReady) {
            context.read<ReviewReminderCubit>().markShown();
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (_) => ReviewReminderBottomSheet(items: reminderState.pendingItems),
            );
          }
        },
        child: BlocBuilder<CatalogCubit, CatalogState>(
          builder: (context, state) {
            if (state is CatalogLoading) {
              return _buildLoadingSkeleton();
            } else if (state is CatalogLoaded) {
              return _buildContent(context, state, isDark, theme);
            } else if (state is CatalogError) {
              return Center(
                child: Text(
                  AppLocalizations.of(context)!.errorMsg(state.message),
                  style: const TextStyle(color: DesignSystem.error),
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildLoadingSkeleton() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const LoadingSkeleton(width: 140, height: 40),
            Row(
              children: const [
                LoadingSkeleton(width: 40, height: 40, borderRadius: BorderRadius.all(Radius.circular(20))),
                SizedBox(width: 8),
                LoadingSkeleton(width: 40, height: 40, borderRadius: BorderRadius.all(Radius.circular(20))),
              ],
            )
          ],
        ),
        const SizedBox(height: 24),
        const LoadingSkeleton(width: double.infinity, height: 50),
        const SizedBox(height: 24),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(4, (index) => const Padding(
              padding: EdgeInsets.only(right: 8.0),
              child: LoadingSkeleton(width: 100, height: 36),
            )),
          ),
        ),
        const SizedBox(height: 24),
        const LoadingSkeleton(width: double.infinity, height: 180),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            LoadingSkeleton(width: 120, height: 20),
            LoadingSkeleton(width: 60, height: 15),
          ],
        ),
        const SizedBox(height: 16),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(2, (index) => const Padding(
              padding: EdgeInsets.only(right: 12.0),
              child: LoadingSkeleton(width: 170, height: 220),
            )),
          ),
        ),
      ],
    );
  }

  Widget _buildContent(BuildContext context, CatalogLoaded state, bool isDark, ThemeData theme) {
    return RefreshIndicator(
      onRefresh: () => context.read<CatalogCubit>().loadCatalog(),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 90.0), // Padding to avoid overlap with floating bottom nav
        children: [
          // Greeting & Top Buttons
          Row(
            children: [
              GestureDetector(
                onTap: () => context.go('/profile'),
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isDark ? DesignSystem.darkPrimary.withOpacity(0.4) : DesignSystem.lightAccent.withOpacity(0.3),
                      width: 1.5,
                    ),
                    image: const DecorationImage(
                      image: NetworkImage('https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=150'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.welcomeUser('Laura'),
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
                      ),
                    ),
                    Text(
                      AppLocalizations.of(context)!.whatWouldYouLikeToBuy,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.notifications_outlined),
                onPressed: () => context.push('/notifications'),
              ),
              IconButton(
                icon: const Icon(Icons.settings_outlined),
                onPressed: () => context.push('/settings'),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Search Bar
          GestureDetector(
            onTap: () => context.go('/search'),
            child: GlowContainer(
              blurRadius: 10,
              glowColor: isDark ? DesignSystem.darkPrimary.withOpacity(0.04) : Colors.black.withOpacity(0.01),
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
              borderRadius: DesignSystem.borderL,
              child: Row(
                children: [
                  Icon(
                    Icons.search_rounded,
                    color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    AppLocalizations.of(context)!.searchPlaceholder,
                    style: TextStyle(
                      color: isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted,
                      fontSize: 14,
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    Icons.tune_rounded,
                    color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Horizontal Category list
          SizedBox(
            height: 44,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: state.categories.length + 1,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return CategoryChip(
                    label: AppLocalizations.of(context)!.allLaptops,
                    icon: Icons.laptop_chromebook_rounded,
                    isSelected: true,
                    onTap: () {
                      context.read<SearchCubit>().clearFilters();
                      context.go('/search');
                    },
                  );
                }
                final cat = state.categories[index - 1];
                return CategoryChip(
                  label: cat.name,
                  isSelected: false,
                  onTap: () {
                    context.read<SearchCubit>().clearFilters();
                    context.read<SearchCubit>().selectCategory(cat.name);
                    context.go('/search');
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 24),

          // Promo Banners Slider (Page View / Carousel)
          SizedBox(
            height: 180,
            child: PageView.builder(
              itemCount: state.banners.length,
              itemBuilder: (context, index) {
                final banner = state.banners[index];
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: GlowContainer(
                    blurRadius: 12,
                    glowColor: isDark ? DesignSystem.darkPrimary.withOpacity(0.08) : Colors.black.withOpacity(0.02),
                    borderRadius: DesignSystem.borderXXL,
                    child: Stack(
                      children: [
                        // Background image
                        Positioned.fill(
                          child: Container(
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: NetworkImage(banner['imageUrl']!),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        // Dark overlay
                        Positioned.fill(
                          child: Container(
                            color: Colors.black.withOpacity(0.55),
                          ),
                        ),
                        // Details text overlay
                        Padding(
                          padding: const EdgeInsets.all(24.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                banner['title']!,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                banner['subtitle']!,
                                style: TextStyle(
                                  color: Colors.grey.shade300,
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(height: 16),
                              // Shop Now Button
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                decoration: BoxDecoration(
                                  color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
                                  borderRadius: BorderRadius.circular(DesignSystem.radiusS),
                                  boxShadow: isDark ? DesignSystem.darkGlowCyan : [],
                                ),
                                child: Text(
                                  banner['tag']!,
                                  style: TextStyle(
                                    color: isDark ? Colors.black : Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 28),

          // Hot Deals Header
          _buildSectionHeader(
            context: context,
            title: AppLocalizations.of(context)!.hotDeals,
            onTap: () {
              context.read<SearchCubit>().clearFilters();
              context.go('/search');
            },
          ),
          const SizedBox(height: 16),

          // Hot Deals Horizontal list
          SizedBox(
            height: 248,
            child: BlocBuilder<WishlistCubit, WishlistState>(
              builder: (context, wishlistState) {
                return BlocBuilder<CompareCubit, CompareState>(
                  builder: (context, compareState) {
                    return ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: state.hotDeals.length,
                      itemBuilder: (context, index) {
                        final laptop = state.hotDeals[index];
                        final isFav = context.read<WishlistCubit>().isFavorite(laptop.id);
                        final isComp = context.read<CompareCubit>().isCompared(laptop.id);

                        return Container(
                          width: 180,
                          margin: const EdgeInsets.only(right: 16),
                          child: LaptopCard(
                            laptop: laptop,
                            isFavorite: isFav,
                            onFavoriteTap: () => context.read<WishlistCubit>().toggleWishlist(laptop),
                            isCompared: isComp,
                            onCompareTap: () => context.read<CompareCubit>().toggleCompare(laptop),
                            onTap: () => context.push('/product/${laptop.id}'),
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 28),

          // Brands header
          _buildSectionHeader(
            context: context,
            title: AppLocalizations.of(context)!.shopByBrands,
            onTap: () => context.push('/brands'),
          ),
          const SizedBox(height: 16),

          // Horizontal Brands logo list
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: state.brands.length,
              itemBuilder: (context, index) {
                final brand = state.brands[index];
                return Padding(
                  padding: const EdgeInsets.only(right: 12.0),
                  child: GestureDetector(
                    onTap: () {
                      context.read<SearchCubit>().clearFilters();
                      context.read<SearchCubit>().selectBrand(brand.name);
                      context.go('/search');
                    },
                    child: Container(
                      width: 90,
                      decoration: BoxDecoration(
                        color: isDark ? DesignSystem.darkSurface : Colors.white,
                        borderRadius: DesignSystem.borderL,
                        border: Border.all(
                          color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder,
                        ),
                      ),
                      padding: const EdgeInsets.all(8),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              image: DecorationImage(
                                image: NetworkImage(brand.logoUrl),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            brand.name,
                            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          )
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 28),

          // Featured Stores Header
          _buildSectionHeader(
            context: context,
            title: AppLocalizations.of(context)!.featuredStores,
            onTap: () => context.push('/stores'),
          ),
          const SizedBox(height: 16),

          // Stores vertical list (first 2 stores)
          Column(
            children: state.stores.take(2).map((store) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: StoreCard(
                  store: store,
                  onTap: () => context.push('/store/${store.id}'),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),

          // Recommended Laptops Header
          _buildSectionHeader(
            context: context,
            title: AppLocalizations.of(context)!.recommendedLaptops,
            onTap: () {
              context.read<SearchCubit>().clearFilters();
              context.go('/search');
            },
          ),
          const SizedBox(height: 16),

          // Recommended laptops Grid
          BlocBuilder<WishlistCubit, WishlistState>(
            builder: (context, wishlistState) {
              return BlocBuilder<CompareCubit, CompareState>(
                builder: (context, compareState) {
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: MediaQuery.of(context).size.width > 900
                          ? 4
                          : MediaQuery.of(context).size.width > 600
                              ? 3
                              : 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.72,
                    ),
                    itemCount: state.recommendedLaptops.length,
                    itemBuilder: (context, index) {
                      final laptop = state.recommendedLaptops[index];
                      final isFav = context.read<WishlistCubit>().isFavorite(laptop.id);
                      final isComp = context.read<CompareCubit>().isCompared(laptop.id);

                      return LaptopCard(
                        laptop: laptop,
                        isFavorite: isFav,
                        onFavoriteTap: () => context.read<WishlistCubit>().toggleWishlist(laptop),
                        isCompared: isComp,
                        onCompareTap: () => context.read<CompareCubit>().toggleCompare(laptop),
                        onTap: () => context.push('/product/${laptop.id}'),
                      );
                    },
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader({
    required BuildContext context,
    required String title,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: isDark ? DesignSystem.darkTextPrimary : DesignSystem.lightTextPrimary,
          ),
        ),
        GestureDetector(
          onTap: onTap,
          child: Row(
            children: [
              Text(
                AppLocalizations.of(context)!.viewAll,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 2),
              Icon(
                Icons.chevron_right_rounded,
                size: 16,
                color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
              )
            ],
          ),
        ),
      ],
    );
  }
}
