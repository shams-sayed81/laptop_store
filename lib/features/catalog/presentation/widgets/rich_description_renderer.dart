import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/widgets/glow_container.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/description_block.dart';
import 'product_gallery_widget.dart';

class RichDescriptionRenderer extends StatelessWidget {
  final List<DescriptionBlock> blocks;
  final String laptopId;

  const RichDescriptionRenderer({
    super.key,
    required this.blocks,
    required this.laptopId,
  });

  @override
  Widget build(BuildContext context) {
    if (blocks.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 24.0),
        child: Center(
          child: Text(AppLocalizations.of(context)!.noDetailsAvailable),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: blocks.length,
      itemBuilder: (context, index) {
        final block = blocks[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 32.0),
          child: _buildBlock(context, block),
        );
      },
    );
  }

  Widget _buildBlock(BuildContext context, DescriptionBlock block) {
    switch (block.type) {
      case 'story':
        return _buildStoryBlock(context, block as StoryBlock);
      case 'feature':
        return _buildFeatureBlock(context, block as FeatureBlock);
      case 'gallery_block':
        return _buildGalleryBlock(context, block as GalleryBlock);
      case 'expandable_sections':
        return _buildExpandableSectionsBlock(context, block as ExpandableSectionsBlock);
      case 'visual_specs':
        return _buildVisualSpecsBlock(context, block as VisualSpecsBlock);
      case 'showcase':
        return _buildShowcaseBlock(context, block as ShowcaseBlock);
      case 'content_block':
        return _buildContentBlock(context, block as ContentBlock);
      default:
        return const SizedBox.shrink();
    }
  }

  // --- 1. STORY BLOCK ---
  Widget _buildStoryBlock(BuildContext context, StoryBlock block) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (block.imageUrl.isNotEmpty)
          ClipRRect(
            borderRadius: DesignSystem.borderXXL,
            child: Image.network(
              block.imageUrl,
              fit: BoxFit.cover,
              height: 220,
              width: double.infinity,
            ),
          ),
        const SizedBox(height: 16),
        Text(
          block.title,
          style: GoogleFonts.outfit(
            textStyle: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightPrimary,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          block.description,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  // --- 2. FEATURE BLOCK (Alternating Layout) ---
  Widget _buildFeatureBlock(BuildContext context, FeatureBlock block) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 700;

    final imageWidget = ClipRRect(
      borderRadius: DesignSystem.borderXL,
      child: Image.network(
        block.imageUrl,
        fit: BoxFit.cover,
        height: isMobile ? 180 : 160,
        width: isMobile ? double.infinity : 160,
      ),
    );

    final textWidget = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          children: [
            if (block.icon != null) ...[
              _buildFeatureIcon(block.icon!, isDark),
              const SizedBox(width: 8),
            ],
            Expanded(
              child: Text(
                block.title,
                style: GoogleFonts.outfit(
                  textStyle: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          block.description,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
            height: 1.4,
          ),
        ),
      ],
    );

    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          imageWidget,
          const SizedBox(height: 12),
          textWidget,
        ],
      );
    }

    // Alternating layout
    final imageLeft = block.layout == 'imageLeft';
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (imageLeft) ...[
          imageWidget,
          const SizedBox(width: 20),
          Expanded(child: textWidget),
        ] else ...[
          Expanded(child: textWidget),
          const SizedBox(width: 20),
          imageWidget,
        ]
      ],
    );
  }

  Widget _buildFeatureIcon(String iconName, bool isDark) {
    final IconData data = _mapIcon(iconName);
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: isDark 
            ? DesignSystem.darkPrimary.withOpacity(0.12)
            : DesignSystem.lightAccent.withOpacity(0.08),
        shape: BoxShape.circle,
      ),
      child: Icon(
        data,
        size: 16,
        color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
      ),
    );
  }

  // --- 3. GALLERY BLOCK ---
  Widget _buildGalleryBlock(BuildContext context, GalleryBlock block) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Product Media Gallery',
          style: GoogleFonts.outfit(
            textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 12),
        ProductGalleryWidget(
          fallbackImages: const [],
          galleryImages: block.images,
          laptopId: laptopId,
        ),
      ],
    );
  }

  // --- 4. EXPANDABLE SECTIONS BLOCK ---
  Widget _buildExpandableSectionsBlock(BuildContext context, ExpandableSectionsBlock block) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'More Details',
          style: GoogleFonts.outfit(
            textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 12),
        ...block.sections.map((sec) {
          return Container(
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: isDark ? DesignSystem.darkSurface : Colors.white,
              borderRadius: DesignSystem.borderM,
              border: Border.all(
                color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder,
              ),
            ),
            child: ExpansionTile(
              title: Text(
                sec.title,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              leading: Icon(
                _mapSectionIcon(sec.title),
                color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
                size: 20,
              ),
              shape: const Border(),
              childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              children: [
                Text(
                  sec.content,
                  style: TextStyle(
                    fontSize: 13,
                    color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  IconData _mapSectionIcon(String title) {
    final lower = title.toLowerCase();
    if (lower.contains('overview')) return Icons.info_outline_rounded;
    if (lower.contains('feature')) return Icons.star_outline_rounded;
    if (lower.contains('performance')) return Icons.bolt_rounded;
    if (lower.contains('display')) return Icons.screenshot_rounded;
    if (lower.contains('battery')) return Icons.battery_charging_full_rounded;
    if (lower.contains('design')) return Icons.palette_outlined;
    if (lower.contains('connectivity')) return Icons.wifi_rounded;
    if (lower.contains('box')) return Icons.inbox_rounded;
    if (lower.contains('warranty')) return Icons.verified_user_outlined;
    return Icons.arrow_right_alt_rounded;
  }

  // --- 5. VISUAL SPECS BLOCK ---
  Widget _buildVisualSpecsBlock(BuildContext context, VisualSpecsBlock block) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final int crossAxisCount = screenWidth > 600 ? 3 : 2;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Visual Specifications',
          style: GoogleFonts.outfit(
            textStyle: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1.3,
          ),
          itemCount: block.specs.length,
          itemBuilder: (context, index) {
            final spec = block.specs[index];
            final IconData iconData = _mapIcon(spec.icon ?? '');
            
            return GlassCard(
              borderRadius: DesignSystem.borderL,
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CircleAvatar(
                        radius: 14,
                        backgroundColor: isDark 
                            ? DesignSystem.darkPrimary.withOpacity(0.12)
                            : DesignSystem.lightAccent.withOpacity(0.08),
                        child: Icon(
                          iconData,
                          size: 14,
                          color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
                        ),
                      ),
                      if (spec.isComparisonChip)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: DesignSystem.success.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text(
                            'PRO',
                            style: TextStyle(
                              color: DesignSystem.success,
                              fontSize: 8,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          spec.value,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          spec.label,
                          style: TextStyle(
                            color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  // --- 6. SHOWCASE BLOCK ---
  Widget _buildShowcaseBlock(BuildContext context, ShowcaseBlock block) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return GlowContainer(
      blurRadius: 16,
      borderRadius: DesignSystem.borderXXL,
      glowColor: isDark 
          ? DesignSystem.darkSecondary.withOpacity(0.08) 
          : Colors.black.withOpacity(0.03),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: DesignSystem.borderXXL,
          border: Border.all(
            color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder,
          ),
        ),
        child: ClipRRect(
          borderRadius: DesignSystem.borderXXL - const BorderRadius.all(Radius.circular(1)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(
                block.imageUrl,
                fit: BoxFit.cover,
                height: 180,
                width: double.infinity,
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  gradient: isDark 
                      ? const LinearGradient(
                          colors: [Color(0xFF0F172A), Color(0xFF1E1E30)],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        )
                      : LinearGradient(
                          colors: [Colors.white, Colors.grey.shade50],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      block.title,
                      style: GoogleFonts.outfit(
                        textStyle: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      block.description,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- 7. CONTENT BLOCK ---
  Widget _buildContentBlock(BuildContext context, ContentBlock block) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Card(
      elevation: 0,
      color: isDark ? DesignSystem.darkSurface : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: DesignSystem.borderXL,
        side: BorderSide(
          color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (block.imageUrl.isNotEmpty)
              Stack(
                alignment: Alignment.center,
                children: [
                  ClipRRect(
                    borderRadius: DesignSystem.borderL,
                    child: Image.network(
                      block.imageUrl,
                      fit: BoxFit.cover,
                      height: 180,
                      width: double.infinity,
                    ),
                  ),
                  // If videoUrl exists, overlay a play button
                  if (block.videoUrl != null && block.videoUrl!.isNotEmpty)
                    GestureDetector(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(AppLocalizations.of(context)!.startingStreaming(block.videoUrl!)),
                            behavior: SnackBarBehavior.floating,
                            backgroundColor: DesignSystem.success,
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.55),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white30, width: 2),
                        ),
                        child: const Icon(
                          Icons.play_arrow_rounded,
                          color: Colors.white,
                          size: 36,
                        ),
                      ),
                    ),
                ],
              ),
            const SizedBox(height: 16),
            if (block.subtitle != null && block.subtitle!.isNotEmpty)
              Text(
                block.subtitle!.toUpperCase(),
                style: TextStyle(
                  color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            const SizedBox(height: 4),
            Text(
              block.title,
              style: GoogleFonts.outfit(
                textStyle: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              block.description,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
                height: 1.4,
              ),
            ),
            if (block.buttonText != null && block.buttonText!.isNotEmpty) ...[
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(AppLocalizations.of(context)!.triggeredAction(block.buttonAction ?? 'Learn More')),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
                child: Text(block.buttonText!),
              ),
            ]
          ],
        ),
      ),
    );
  }

  IconData _mapIcon(String icon) {
    switch (icon.toLowerCase()) {
      case 'cpu':
      case 'processor':
        return Icons.memory_rounded;
      case 'gpu':
      case 'graphics':
        return Icons.developer_board_rounded;
      case 'ram':
      case 'memory':
        return Icons.sd_storage_rounded;
      case 'ssd':
      case 'storage':
        return Icons.storage_rounded;
      case 'battery':
      case 'power':
        return Icons.battery_charging_full_rounded;
      case 'screen':
      case 'display':
        return Icons.screenshot_rounded;
      case 'weight':
        return Icons.monitor_weight_rounded;
      case 'connectivity':
      case 'wifi':
        return Icons.wifi_rounded;
      case 'ports':
      case 'hdmi':
        return Icons.settings_input_hdmi_rounded;
      case 'warranty':
        return Icons.verified_user_outlined;
      case 'keyboard':
        return Icons.keyboard_rounded;
      case 'chassis':
        return Icons.window_rounded;
      default:
        return Icons.widgets_outlined;
    }
  }
}
