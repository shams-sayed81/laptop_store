import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../core/widgets/custom_scaffold.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/laptop_card.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../catalog/domain/entities/laptop.dart';
import 'package:laptop_store/features/catalog/presentation/cubit/compare_cubit.dart';
import 'package:laptop_store/features/catalog/presentation/cubit/compare_state.dart';
import '../../../../l10n/app_localizations.dart';
import '../cubit/wishlist_cubit.dart';
import '../cubit/wishlist_state.dart';

class WishlistPage extends StatelessWidget {
  const WishlistPage({super.key});

  void _shareWishlist(BuildContext context, List<Laptop> items) {
    final ids = items.map((item) => item.id).join(',');
    final shareUrl = 'https://voltluxe.com/shared-wishlist?items=$ids';
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (bottomSheetCtx) {
        return Container(
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF0F172A) : Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white.withOpacity(0.2) : Colors.grey.shade300,
                    borderRadius: const BorderRadius.all(Radius.circular(2)),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                AppLocalizations.of(context)!.shareYourWishlist,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                AppLocalizations.of(context)!.shareWishlistDescription,
                style: const TextStyle(color: Colors.grey, fontSize: 13),
              ),
              const SizedBox(height: 20),
              
              // Share Link Display & Copy
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isDark ? DesignSystem.darkSurface : Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(DesignSystem.radiusM),
                  border: Border.all(color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        shareUrl,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      icon: const Icon(Icons.copy_rounded, size: 18),
                      onPressed: () {
                        Clipboard.setData(ClipboardData(text: shareUrl));
                        Navigator.of(bottomSheetCtx).pop();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(AppLocalizations.of(context)!.linkCopied),
                            backgroundColor: DesignSystem.success,
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Share Actions
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildShareOption(
                    context,
                    icon: Icons.email_outlined,
                    label: AppLocalizations.of(context)!.shareEmail,
                    onTap: () async {
                      final emailUri = Uri(
                        scheme: 'mailto',
                        queryParameters: {
                          'subject': AppLocalizations.of(context)!.emailShareSubject,
                          'body': '${AppLocalizations.of(context)!.emailShareBody}$shareUrl',
                        },
                      );
                      if (await canLaunchUrl(emailUri)) {
                        await launchUrl(emailUri);
                      }
                      if (context.mounted) Navigator.of(bottomSheetCtx).pop();
                    },
                  ),
                  _buildShareOption(
                    context,
                    icon: Icons.chat_outlined,
                    label: AppLocalizations.of(context)!.whatsapp,
                    onTap: () async {
                      final encodedText = Uri.encodeComponent('${AppLocalizations.of(context)!.whatsappShareText}$shareUrl');
                      final whatsappUri = Uri.parse('https://api.whatsapp.com/send?text=$encodedText');
                      if (await canLaunchUrl(whatsappUri)) {
                        await launchUrl(whatsappUri, mode: LaunchMode.externalApplication);
                      }
                      if (context.mounted) Navigator.of(bottomSheetCtx).pop();
                    },
                  ),
                  _buildShareOption(
                    context,
                    icon: Icons.alternate_email_outlined,
                    label: AppLocalizations.of(context)!.twitter,
                    onTap: () async {
                      final encodedText = Uri.encodeComponent('${AppLocalizations.of(context)!.twitterShareText}$shareUrl');
                      final twitterUri = Uri.parse('https://twitter.com/intent/tweet?text=$encodedText');
                      if (await canLaunchUrl(twitterUri)) {
                        await launchUrl(twitterUri, mode: LaunchMode.externalApplication);
                      }
                      if (context.mounted) Navigator.of(bottomSheetCtx).pop();
                    },
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildShareOption(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: isDark ? DesignSystem.darkSurface : Colors.grey.shade100,
            foregroundColor: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
            child: Icon(icon),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final crossAxisCount = screenWidth > 900
        ? 4
        : screenWidth > 600
            ? 3
            : 2;

    return CustomScaffold(
      safeAreaTop: true,
      safeAreaBottom: false,
      appBar: CustomAppBar(
        titleText: AppLocalizations.of(context)!.myFavorites,
        showBackButton: false,
        actions: [
          BlocBuilder<WishlistCubit, WishlistState>(
            builder: (context, state) {
              if (state.items.isNotEmpty) {
                return IconButton(
                  icon: const Icon(Icons.share_rounded),
                  onPressed: () => _shareWishlist(context, state.items),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
      body: BlocBuilder<WishlistCubit, WishlistState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.items.isEmpty) {
            return EmptyState(
              icon: Icons.favorite_border_rounded,
              title: AppLocalizations.of(context)!.emptyWishlist,
              description: AppLocalizations.of(context)!.emptyWishlistDescription,
              actionText: AppLocalizations.of(context)!.exploreLaptops,
              onActionPressed: () => context.go('/search'),
            );
          }

          return BlocBuilder<CompareCubit, CompareState>(
            builder: (context, compareState) {
              return GridView.builder(
                padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 96.0), // clear bottom nav
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.72,
                ),
                itemCount: state.items.length,
                itemBuilder: (context, index) {
                  final laptop = state.items[index];
                  final isComp = context.read<CompareCubit>().isCompared(laptop.id);

                  return LaptopCard(
                    laptop: laptop,
                    isFavorite: true,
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
    );
  }
}
