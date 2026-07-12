import 'package:flutter/material.dart';
import '../theme/design_system.dart';

class PriceWidget extends StatelessWidget {
  final double price;
  final double? oldPrice;
  final double fontSize;
  final Color? color;
  final bool isBold;

  const PriceWidget({
    super.key,
    required this.price,
    this.oldPrice,
    this.fontSize = 16.0,
    this.color,
    this.isBold = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final resolvedColor = color ?? 
        (isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent);

    final showDiscount = oldPrice != null && oldPrice! > price;

    return Wrap(
      alignment: WrapAlignment.start,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 6,
      runSpacing: 2,
      children: [
        Text(
          '\$${price.toStringAsFixed(2)}',
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: resolvedColor,
          ),
        ),
        if (showDiscount)
          Text(
            '\$${oldPrice!.toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: fontSize * 0.75,
              fontWeight: FontWeight.normal,
              color: isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted,
              decoration: TextDecoration.lineThrough,
            ),
          ),
      ],
    );
  }
}
