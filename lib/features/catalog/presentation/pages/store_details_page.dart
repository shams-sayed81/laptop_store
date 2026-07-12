import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/mock/mock_database.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../core/widgets/custom_scaffold.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/glow_container.dart';
import '../../../../core/widgets/laptop_card.dart';
import '../../../cart_wishlist/presentation/cubit/wishlist_cubit.dart';
import '../../../cart_wishlist/presentation/cubit/wishlist_state.dart';
import '../cubit/compare_cubit.dart';
import '../cubit/compare_state.dart';

class StoreDetailsPage extends StatelessWidget {
  final String storeId;

  const StoreDetailsPage({super.key, required this.storeId});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // Load store details
    final store = MockDatabase.stores.firstWhere(
      (s) => s.id == storeId,
      orElse: () => MockDatabase.stores.first,
    );

    // Load laptops by store
    final storeLaptops = MockDatabase.laptops.where((l) => l.storeId == storeId).toList();

    return CustomScaffold(
      safeAreaTop: true,
      appBar: CustomAppBar(titleText: store.name),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // Store Info Card
          GlowContainer(
            blurRadius: 10,
            glowColor: isDark ? DesignSystem.darkPrimary.withOpacity(0.04) : Colors.black.withOpacity(0.01),
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(DesignSystem.radiusM),
                        image: DecorationImage(
                          image: NetworkImage(store.logoUrl),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                store.name,
                                style: theme.textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                              ),
                              if (store.isCertified) ...[
                                const SizedBox(width: 6),
                                Icon(
                                  Icons.verified_rounded,
                                  color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
                                  size: 18,
                                ),
                              ]
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(
                                Icons.location_on_rounded,
                                color: isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted,
                                size: 14,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                store.location,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  store.description,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 16),
                const Divider(),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStat(context, AppLocalizations.of(context)!.rating, store.rating.toStringAsFixed(1), Icons.star_rounded, DesignSystem.gold),
                    _buildStat(context, AppLocalizations.of(context)!.reviews, '${store.reviewsCount}', Icons.rate_review_rounded, isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent),
                    _buildStat(context, AppLocalizations.of(context)!.products, '${storeLaptops.length}', Icons.inventory_2_rounded, isDark ? DesignSystem.darkSecondary : DesignSystem.lightAccent),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),

          // Laptops header
          Text(
            AppLocalizations.of(context)!.laptopsOnSale,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 16),

          // Laptops grid
          BlocBuilder<WishlistCubit, WishlistState>(
            builder: (context, wishlistState) {
              return BlocBuilder<CompareCubit, CompareState>(
                builder: (context, compareState) {
                  if (storeLaptops.isEmpty) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 40.0),
                      child: Center(
                        child: Text(AppLocalizations.of(context)!.noLaptopsFromStore),
                      ),
                    );
                  }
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
                    itemCount: storeLaptops.length,
                    itemBuilder: (context, index) {
                      final laptop = storeLaptops[index];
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

  Widget _buildStat(BuildContext context, String label, String value, IconData icon, Color iconColor) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Column(
      children: [
        Row(
          children: [
            Icon(icon, color: iconColor, size: 16),
            const SizedBox(width: 4),
            Text(
              value,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted,
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}
