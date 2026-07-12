import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../core/widgets/custom_scaffold.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/glow_container.dart';
import '../cubit/catalog_cubit.dart';
import '../cubit/catalog_state.dart';
import '../cubit/search_cubit.dart';

class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return CustomScaffold(
      safeAreaTop: true,
      appBar: CustomAppBar(titleText: AppLocalizations.of(context)!.categories),
      body: BlocBuilder<CatalogCubit, CatalogState>(
        builder: (context, state) {
          if (state is CatalogLoaded) {
            return ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: state.categories.length,
              itemBuilder: (context, index) {
                final category = state.categories[index];

                // Map string key to icon
                IconData iconData = Icons.laptop_mac_rounded;
                if (category.iconName == 'gamecontroller') {
                  iconData = Icons.sports_esports_rounded;
                } else if (category.iconName == 'brush') {
                  iconData = Icons.brush_rounded;
                } else if (category.iconName == 'laptop') {
                  iconData = Icons.laptop_windows_rounded;
                } else if (category.iconName == 'briefcase') {
                  iconData = Icons.business_center_rounded;
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: GlowContainer(
                    blurRadius: 8,
                    glowColor: isDark ? DesignSystem.darkPrimary.withOpacity(0.03) : Colors.black.withOpacity(0.01),
                    borderRadius: DesignSystem.borderL,
                    child: InkWell(
                      onTap: () {
                        context.read<SearchCubit>().clearFilters();
                        context.read<SearchCubit>().selectCategory(category.name);
                        context.go('/search');
                      },
                      borderRadius: DesignSystem.borderL,
                      child: Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Row(
                          children: [
                            Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                color: isDark 
                                    ? DesignSystem.darkPrimary.withOpacity(0.08) 
                                    : DesignSystem.lightAccent.withOpacity(0.05),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                iconData,
                                color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    category.name,
                                    style: theme.textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    AppLocalizations.of(context)!.systemsListed(category.laptopCount),
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              Icons.arrow_forward_ios_rounded,
                              size: 16,
                              color: isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
