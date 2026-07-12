import 'package:flutter/material.dart';
import '../../features/catalog/domain/entities/laptop.dart';
import '../theme/design_system.dart';
import 'glow_container.dart';
import 'price_widget.dart';
import 'rating_widget.dart';

class LaptopCard extends StatefulWidget {
  final Laptop laptop;
  final VoidCallback onTap;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;
  final bool isCompared;
  final VoidCallback onCompareTap;

  const LaptopCard({
    super.key,
    required this.laptop,
    required this.onTap,
    this.isFavorite = false,
    required this.onFavoriteTap,
    this.isCompared = false,
    required this.onCompareTap,
  });

  @override
  State<LaptopCard> createState() => _LaptopCardState();
}

class _LaptopCardState extends State<LaptopCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final laptop = widget.laptop;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        transform: _isHovered
            ? (Matrix4.identity()..translate(0.0, -4.0))
            : Matrix4.identity(),
        child: GlowContainer(
          blurRadius: _isHovered ? 20 : 12,
          glowColor: isDark
              ? DesignSystem.darkPrimary.withOpacity(_isHovered ? 0.12 : 0.06)
              : Colors.black.withOpacity(_isHovered ? 0.06 : 0.02),
          borderRadius: DesignSystem.borderXL,
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: DesignSystem.borderXL,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
            // Laptop Image section with badges
            AspectRatio(
              aspectRatio: 1.45,
              child: Stack(
                children: [
                  Hero(
                    tag: 'laptop_img_${laptop.id}',
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF151D2A) : Colors.grey.shade100,
                        image: DecorationImage(
                          image: NetworkImage(laptop.imageUrl),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  // Hot deal / discount badge
                  if (laptop.hasDiscount)
                    Positioned(
                      top: 10,
                      left: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: DesignSystem.error,
                          borderRadius: BorderRadius.circular(DesignSystem.radiusXS),
                        ),
                        child: Text(
                          '${laptop.discountPercent.toStringAsFixed(0)}% OFF',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    )
                  else if (laptop.isHotDeal)
                    Positioned(
                      top: 10,
                      left: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          gradient: isDark ? DesignSystem.darkPurpleGradient : DesignSystem.lightPrimaryGradient,
                          borderRadius: BorderRadius.circular(DesignSystem.radiusXS),
                        ),
                        child: const Text(
                          'HOT',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  // Favorite Button
                  Positioned(
                    top: 6,
                    right: 6,
                    child: ClipOval(
                      child: Material(
                        color: Colors.black.withOpacity(0.4),
                        child: InkWell(
                          onTap: widget.onFavoriteTap,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Icon(
                              widget.isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                              color: widget.isFavorite ? DesignSystem.error : Colors.white,
                              size: 18,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Compare Button
                  Positioned(
                    bottom: 6,
                    right: 6,
                    child: ClipOval(
                      child: Material(
                        color: widget.isCompared 
                            ? (isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent) 
                            : Colors.black.withOpacity(0.4),
                        child: InkWell(
                          onTap: widget.onCompareTap,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Icon(
                              Icons.compare_arrows_rounded,
                              color: widget.isCompared ? (isDark ? Colors.black : Colors.white) : Colors.white,
                              size: 18,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Details section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    laptop.brand,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    laptop.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    laptop.storeName,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: PriceWidget(
                          price: laptop.price,
                          oldPrice: laptop.oldPrice,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(width: 4),
                      RatingWidget(
                        rating: laptop.rating,
                        count: laptop.reviewsCount,
                        size: 11,
                      ),
                    ],
                  ),
                ],
              ),
            ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
