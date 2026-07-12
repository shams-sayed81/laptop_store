import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../core/widgets/custom_scaffold.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/glow_container.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/price_widget.dart';
import '../../domain/entities/laptop.dart';
import '../cubit/compare_cubit.dart';
import '../cubit/compare_state.dart';

class ComparePage extends StatelessWidget {
  const ComparePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return CustomScaffold(
      safeAreaTop: true,
      appBar: CustomAppBar(
        titleText: AppLocalizations.of(context)!.compareProducts,
        actions: [
          BlocBuilder<CompareCubit, CompareState>(
            builder: (context, state) {
              if (state.items.isNotEmpty) {
                return TextButton(
                  onPressed: () => context.read<CompareCubit>().clearCompare(),
                  child: Text(AppLocalizations.of(context)!.clearAll),
                );
              }
              return const SizedBox.shrink();
            },
          )
        ],
      ),
      body: BlocBuilder<CompareCubit, CompareState>(
        builder: (context, state) {
          if (state.items.isEmpty) {
            return EmptyState(
              icon: Icons.compare_arrows_rounded,
              title: AppLocalizations.of(context)!.noLaptopsToCompare,
              description: AppLocalizations.of(context)!.compareLaptopsDesc,
              actionText: AppLocalizations.of(context)!.browseLaptops,
              onActionPressed: () => context.go('/search'),
            );
          }

          return ListView(
            padding: const EdgeInsets.all(16.0),
            children: [
              // Laptops Card Row
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Column labels spacer
                    const SizedBox(width: 100),
                    ...state.items.map((laptop) => _buildProductHeader(context, laptop, isDark, theme)),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Specs Rows
              _buildSpecsComparison(context, state.items, isDark, theme),
            ],
          );
        },
      ),
    );
  }

  Widget _buildProductHeader(BuildContext context, Laptop laptop, bool isDark, ThemeData theme) {
    return Container(
      width: 150,
      margin: const EdgeInsets.symmetric(horizontal: 8.0),
      child: GlowContainer(
        blurRadius: 8,
        glowColor: isDark ? DesignSystem.darkPrimary.withOpacity(0.04) : Colors.black.withOpacity(0.01),
        padding: const EdgeInsets.all(12),
        borderRadius: DesignSystem.borderL,
        child: Column(
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: DesignSystem.borderM,
                  child: Image.network(
                    laptop.imageUrl,
                    height: 80,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 0,
                  right: 0,
                  child: GestureDetector(
                    onTap: () => context.read<CompareCubit>().removeFromCompare(laptop.id),
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.black54,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.close, size: 12, color: Colors.white),
                    ),
                  ),
                )
              ],
            ),
            const SizedBox(height: 8),
            Text(
              laptop.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            PriceWidget(price: laptop.price, fontSize: 13),
          ],
        ),
      ),
    );
  }

  Widget _buildSpecsComparison(BuildContext context, List<Laptop> laptops, bool isDark, ThemeData theme) {
    // Get unique list of keys across all compared items
    final keys = ['Processor', 'Memory', 'Storage', 'Graphics', 'Display', 'Weight', 'OS', 'Warranty'];

    return Container(
      decoration: BoxDecoration(
        color: isDark ? DesignSystem.darkSurface : Colors.white,
        borderRadius: DesignSystem.borderL,
        border: Border.all(color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder),
      ),
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: keys.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final specName = keys[index];
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Spec Label
                  Container(
                    width: 100,
                    padding: const EdgeInsets.only(left: 16.0),
                    alignment: Alignment.centerLeft,
                    child: Text(
                      _getLocalizedSpecKey(context, specName),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
                      ),
                    ),
                  ),
                  // Values
                  ...laptops.map((laptop) {
                    final specVal = laptop.specs[specName] ?? 'N/A';
                    return Container(
                      width: 150,
                      margin: const EdgeInsets.symmetric(horizontal: 8.0),
                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                      child: Text(
                        specVal,
                        style: TextStyle(
                          fontSize: 12,
                          color: isDark ? DesignSystem.darkTextPrimary : DesignSystem.lightTextPrimary,
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  String _getLocalizedSpecKey(BuildContext context, String key) {
    switch (key) {
      case 'Processor': return AppLocalizations.of(context)!.specProcessor;
      case 'Memory': return AppLocalizations.of(context)!.specMemory;
      case 'Storage': return AppLocalizations.of(context)!.specStorage;
      case 'Graphics': return AppLocalizations.of(context)!.specGraphics;
      case 'Display': return AppLocalizations.of(context)!.specDisplay;
      case 'Weight': return AppLocalizations.of(context)!.specWeight;
      case 'OS': return AppLocalizations.of(context)!.specOS;
      case 'Warranty': return AppLocalizations.of(context)!.specWarranty;
      default: return key;
    }
  }
}
