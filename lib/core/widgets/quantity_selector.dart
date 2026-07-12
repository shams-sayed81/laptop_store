import 'package:flutter/material.dart';
import '../theme/design_system.dart';

class QuantitySelector extends StatelessWidget {
  final int quantity;
  final ValueChanged<int> onChanged;
  final int minQuantity;
  final int maxQuantity;

  const QuantitySelector({
    super.key,
    required this.quantity,
    required this.onChanged,
    this.minQuantity = 1,
    this.maxQuantity = 99,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final btnBgColor = isDark 
        ? Colors.white.withOpacity(0.05) 
        : Colors.black.withOpacity(0.03);

    return Container(
      decoration: BoxDecoration(
        color: isDark ? DesignSystem.darkSurface : DesignSystem.lightSurface,
        borderRadius: BorderRadius.circular(DesignSystem.radiusM),
        border: Border.all(
          color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder,
          width: 1,
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildButton(
            icon: Icons.remove,
            enabled: quantity > minQuantity,
            onPressed: () => onChanged(quantity - 1),
            bgColor: btnBgColor,
            isDark: isDark,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              '$quantity',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          _buildButton(
            icon: Icons.add,
            enabled: quantity < maxQuantity,
            onPressed: () => onChanged(quantity + 1),
            bgColor: btnBgColor,
            isDark: isDark,
          ),
        ],
      ),
    );
  }

  Widget _buildButton({
    required IconData icon,
    required bool enabled,
    required VoidCallback onPressed,
    required Color bgColor,
    required bool isDark,
  }) {
    return SizedBox(
      width: 32,
      height: 32,
      child: Material(
        color: enabled ? bgColor : Colors.transparent,
        borderRadius: BorderRadius.circular(DesignSystem.radiusS),
        child: InkWell(
          borderRadius: BorderRadius.circular(DesignSystem.radiusS),
          onTap: enabled ? onPressed : null,
          child: Icon(
            icon,
            size: 16,
            color: enabled 
                ? (isDark ? DesignSystem.darkTextPrimary : DesignSystem.lightTextPrimary)
                : (isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted),
          ),
        ),
      ),
    );
  }
}
