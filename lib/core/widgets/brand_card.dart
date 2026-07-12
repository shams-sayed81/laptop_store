import 'package:flutter/material.dart';
import '../../features/catalog/domain/entities/brand.dart';
import '../theme/design_system.dart';
import 'glass_card.dart';

class BrandCard extends StatelessWidget {
  final Brand brand;
  final VoidCallback onTap;

  const BrandCard({
    super.key,
    required this.brand,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return GlassCard(
      opacity: 0.25,
      borderRadius: DesignSystem.borderL,
      child: InkWell(
        onTap: onTap,
        borderRadius: DesignSystem.borderL,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder,
                    width: 1,
                  ),
                  image: DecorationImage(
                    image: NetworkImage(brand.logoUrl),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                brand.name,
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '${brand.laptopCount} models',
                style: theme.textTheme.bodySmall?.copyWith(
                  fontSize: 10,
                  color: isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
