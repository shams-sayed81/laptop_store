import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../core/widgets/custom_scaffold.dart';
import '../../../../core/widgets/glow_container.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/widgets/laptop_card.dart';
import '../../../../core/widgets/loading_skeleton.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../cart_wishlist/presentation/cubit/wishlist_cubit.dart';
import '../../../cart_wishlist/presentation/cubit/wishlist_state.dart';
import '../cubit/compare_cubit.dart';
import '../cubit/compare_state.dart';
import '../cubit/search_cubit.dart';
import '../cubit/search_state.dart';
import '../cubit/catalog_cubit.dart';
import '../cubit/catalog_state.dart';
import 'package:laptop_store/core/mock/mock_database.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _searchController.text = context.read<SearchCubit>().state.query;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showFiltersBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return const _FilterBottomSheetContent();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return CustomScaffold(
      safeAreaTop: true,
      safeAreaBottom: false,
      body: Column(
        children: [
          // Header Search bar block
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: GlowContainer(
                    blurRadius: 10,
                    glowColor: isDark ? DesignSystem.darkPrimary.withOpacity(0.04) : Colors.black.withOpacity(0.01),
                    child: TextField(
                      controller: _searchController,
                      onChanged: (val) => context.read<SearchCubit>().updateQuery(val),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: isDark ? DesignSystem.darkSurface : Colors.white,
                        hintText: AppLocalizations.of(context)!.searchPlaceholder,
                        prefixIcon: const Icon(Icons.search_rounded),
                        suffixIcon: _searchController.text.isNotEmpty
                            ? IconButton(
                                icon: const Icon(Icons.clear_rounded),
                                onPressed: () {
                                  _searchController.clear();
                                  context.read<SearchCubit>().updateQuery('');
                                },
                              )
                            : null,
                        border: OutlineInputBorder(
                          borderRadius: DesignSystem.borderL,
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: DesignSystem.borderL,
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: DesignSystem.borderL,
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                // Filter Button
                BlocBuilder<SearchCubit, SearchState>(
                  builder: (context, state) {
                    final hasFilters = state.selectedBrand != null ||
                        state.selectedCategory != null ||
                        state.selectedStoreId != null ||
                        state.minPrice > 0 ||
                        state.maxPrice < 5000;

                    return GestureDetector(
                      onTap: () => _showFiltersBottomSheet(context),
                      child: GlowContainer(
                        width: 52,
                        height: 52,
                        blurRadius: 8,
                        glowColor: hasFilters
                            ? (isDark ? DesignSystem.darkPrimary.withOpacity(0.3) : DesignSystem.lightAccent.withOpacity(0.2))
                            : Colors.transparent,
                        borderRadius: DesignSystem.borderL,
                        child: Icon(
                          Icons.tune_rounded,
                          color: hasFilters
                              ? (isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent)
                              : (isDark ? DesignSystem.darkTextPrimary : DesignSystem.lightTextPrimary),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),

          // Active filters chip summary row
          _buildActiveFiltersSummary(context, isDark),

          // Results list block
          Expanded(
            child: BlocBuilder<SearchCubit, SearchState>(
              builder: (context, state) {
                if (state.isLoading) {
                  return _buildGridLoadingSkeleton();
                }

                if (state.results.isEmpty) {
                  return EmptyState(
                    icon: Icons.search_off_rounded,
                    title: AppLocalizations.of(context)!.noLaptopsFound,
                    description: AppLocalizations.of(context)!.noLaptopsFoundDesc,
                  );
                }

                return BlocBuilder<WishlistCubit, WishlistState>(
                  builder: (context, wishlistState) {
                    return BlocBuilder<CompareCubit, CompareState>(
                      builder: (context, compareState) {
                        return GridView.builder(
                          padding: const EdgeInsets.fromLTRB(16.0, 8.0, 16.0, 96.0), // Padding to clear bottom nav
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
                          itemCount: state.results.length,
                          itemBuilder: (context, index) {
                            final laptop = state.results[index];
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
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActiveFiltersSummary(BuildContext context, bool isDark) {
    return BlocBuilder<SearchCubit, SearchState>(
      builder: (context, state) {
        final searchCubit = context.read<SearchCubit>();
        final List<Widget> chips = [];

        if (state.selectedCategory != null) {
          chips.add(_buildActiveFilterChip(state.selectedCategory!, () => searchCubit.selectCategory(null), isDark));
        }
        if (state.selectedBrand != null) {
          chips.add(_buildActiveFilterChip(state.selectedBrand!, () => searchCubit.selectBrand(null), isDark));
        }
        if (state.selectedStoreId != null) {
          final storeName = MockDatabase.stores.firstWhere((s) => s.id == state.selectedStoreId).name;
          chips.add(_buildActiveFilterChip(storeName, () => searchCubit.selectStore(null), isDark));
        }
        if (state.minPrice > 0 || state.maxPrice < 5000) {
          chips.add(_buildActiveFilterChip(
            '\$${state.minPrice.toStringAsFixed(0)} - \$${state.maxPrice.toStringAsFixed(0)}',
            () => searchCubit.updatePriceRange(0, 5000),
            isDark,
          ));
        }

        if (chips.isEmpty) return const SizedBox.shrink();

        return Container(
          height: 38,
          margin: const EdgeInsets.only(bottom: 8),
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            children: chips,
          ),
        );
      },
    );
  }

  Widget _buildActiveFilterChip(String label, VoidCallback onDelete, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(right: 8.0),
      child: Chip(
        label: Text(label, style: const TextStyle(fontSize: 11)),
        deleteIcon: const Icon(Icons.close, size: 12),
        onDeleted: onDelete,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: isDark ? DesignSystem.darkSurface : Colors.grey.shade200,
      ),
    );
  }

  Widget _buildGridLoadingSkeleton() {
    return GridView.builder(
      padding: const EdgeInsets.all(16.0),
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
      itemCount: 4,
      itemBuilder: (context, index) {
        return const LoadingSkeleton(width: double.infinity, height: 220);
      },
    );
  }
}

class _FilterBottomSheetContent extends StatefulWidget {
  const _FilterBottomSheetContent();

  @override
  State<_FilterBottomSheetContent> createState() => _FilterBottomSheetContentState();
}

class _FilterBottomSheetContentState extends State<_FilterBottomSheetContent> {
  String? _category;
  String? _brand;
  String? _storeId;
  RangeValues _priceRange = const RangeValues(0, 5000);
  String _sortBy = 'rating';

  @override
  void initState() {
    super.didUpdateWidget(widget);
    final state = context.read<SearchCubit>().state;
    _category = state.selectedCategory;
    _brand = state.selectedBrand;
    _storeId = state.selectedStoreId;
    _priceRange = RangeValues(state.minPrice, state.maxPrice);
    _sortBy = state.sortBy;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return GlassCard(
      blur: 24,
      opacity: 0.45,
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(DesignSystem.radiusXXL),
        topRight: Radius.circular(DesignSystem.radiusXXL),
      ),
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Drag handle
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: isDark ? Colors.white24 : Colors.black26,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Title row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppLocalizations.of(context)!.filterLaptops,
                style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () {
                  context.read<SearchCubit>().clearFilters();
                  context.pop();
                },
                child: Text(AppLocalizations.of(context)!.resetAll),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Sort Section
          Text(AppLocalizations.of(context)!.sortBy, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Row(
            children: [
              _buildChoiceChip(AppLocalizations.of(context)!.rating, _sortBy == 'rating', () => setState(() => _sortBy = 'rating'), isDark),
              _buildChoiceChip(AppLocalizations.of(context)!.priceLowToHigh, _sortBy == 'price_asc', () => setState(() => _sortBy = 'price_asc'), isDark),
              _buildChoiceChip(AppLocalizations.of(context)!.priceHighToLow, _sortBy == 'price_desc', () => setState(() => _sortBy = 'price_desc'), isDark),
            ],
          ),
          const SizedBox(height: 20),

          // Price slider section
          Text(AppLocalizations.of(context)!.priceRange, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          RangeSlider(
            values: _priceRange,
            min: 0,
            max: 5000,
            divisions: 50,
            activeColor: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
            labels: RangeLabels(
              '\$${_priceRange.start.toStringAsFixed(0)}',
              '\$${_priceRange.end.toStringAsFixed(0)}',
            ),
            onChanged: (values) {
              setState(() {
                _priceRange = values;
              });
            },
          ),
          const SizedBox(height: 20),

          // Category dropdown
          Text(AppLocalizations.of(context)!.categories, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            value: _category,
            hint: Text(AppLocalizations.of(context)!.selectCategory),
            items: MockDatabase.categories.map((c) {
              return DropdownMenuItem(value: c.name, child: Text(c.name));
            }).toList(),
            onChanged: (val) => setState(() => _category = val),
          ),
          const SizedBox(height: 20),

          // Brand dropdown
          Text(AppLocalizations.of(context)!.brands, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            value: _brand,
            hint: Text(AppLocalizations.of(context)!.selectBrand),
            items: MockDatabase.brands.map((b) {
              return DropdownMenuItem(value: b.name, child: Text(b.name));
            }).toList(),
            onChanged: (val) => setState(() => _brand = val),
          ),
          const SizedBox(height: 32),

          // Apply Button
          SizedBox(
            width: double.infinity,
            height: 54,
            child: ElevatedButton(
              onPressed: () {
                final searchCubit = context.read<SearchCubit>();
                searchCubit.selectCategory(_category);
                searchCubit.selectBrand(_brand);
                searchCubit.selectStore(_storeId);
                searchCubit.updatePriceRange(_priceRange.start, _priceRange.end);
                searchCubit.updateSort(_sortBy);
                context.pop();
              },
              child: Text(AppLocalizations.of(context)!.applyFilters),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChoiceChip(String label, bool isSelected, VoidCallback onTap, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(right: 8.0),
      child: ChoiceChip(
        label: Text(label, style: const TextStyle(fontSize: 12)),
        selected: isSelected,
        onSelected: (_) => onTap(),
        selectedColor: isDark ? DesignSystem.darkPrimary.withOpacity(0.15) : DesignSystem.lightAccent.withOpacity(0.1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}
