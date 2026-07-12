import 'package:flutter/material.dart';
import '../../features/catalog/domain/entities/store.dart';
import '../theme/design_system.dart';
import 'glow_container.dart';

class StoreCard extends StatelessWidget {
  final Store store;
  final VoidCallback onTap;

  const StoreCard({
    super.key,
    required this.store,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return GlowContainer(
      blurRadius: 10,
      glowColor: isDark ? DesignSystem.darkPrimary.withOpacity(0.04) : Colors.black.withOpacity(0.01),
      borderRadius: DesignSystem.borderXL,
      child: InkWell(
        onTap: onTap,
        borderRadius: DesignSystem.borderXL,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              // Store Logo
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
              // Store details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          store.name,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (store.isCertified) ...[
                          const SizedBox(width: 6),
                          Icon(
                            Icons.verified_rounded,
                            color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
                            size: 16,
                          ),
                        ]
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      store.description,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 6),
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
                            color: isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted,
                            fontSize: 11,
                          ),
                        ),
                        const Spacer(),
                        Icon(
                          Icons.star_rounded,
                          color: DesignSystem.gold,
                          size: 14,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          store.rating.toStringAsFixed(1),
                          style: theme.textTheme.labelLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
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
    );
  }
}
