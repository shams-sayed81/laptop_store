import 'package:flutter/material.dart';
import '../theme/design_system.dart';

class CategoryChip extends StatelessWidget {
  final String label;
  final IconData? icon;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryChip({
    super.key,
    required this.label,
    this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final Color resolvedBgColor = isSelected
        ? (isDark ? DesignSystem.darkPrimary.withOpacity(0.15) : DesignSystem.lightAccent.withOpacity(0.1))
        : (isDark ? DesignSystem.darkSurface : Colors.white);

    final Color resolvedBorderColor = isSelected
        ? (isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent)
        : (isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder);

    final Color resolvedTextColor = isSelected
        ? (isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent)
        : (isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      margin: const EdgeInsets.only(right: 8.0),
      child: Material(
        color: resolvedBgColor,
        borderRadius: DesignSystem.borderM,
        child: InkWell(
          onTap: onTap,
          borderRadius: DesignSystem.borderM,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: DesignSystem.borderM,
              border: Border.all(
                color: resolvedBorderColor,
                width: 1.2,
              ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: isDark 
                            ? DesignSystem.darkPrimary.withOpacity(0.1) 
                            : DesignSystem.lightAccent.withOpacity(0.08),
                        blurRadius: 8,
                        spreadRadius: 1,
                      )
                    ]
                  : [],
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  Icon(
                    icon,
                    size: 16,
                    color: resolvedTextColor,
                  ),
                  const SizedBox(width: 8),
                ],
                Text(
                  label,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: resolvedTextColor,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                    fontSize: 13,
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
