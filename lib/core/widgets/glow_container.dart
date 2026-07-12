import 'package:flutter/material.dart';
import '../theme/design_system.dart';

class GlowContainer extends StatelessWidget {
  final Widget child;
  final Color? glowColor;
  final double blurRadius;
  final double spreadRadius;
  final BorderRadius? borderRadius;
  final Offset offset;
  final BoxBorder? border;
  final Color? color;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;

  const GlowContainer({
    super.key,
    required this.child,
    this.glowColor,
    this.blurRadius = 16.0,
    this.spreadRadius = 1.0,
    this.borderRadius,
    this.offset = const Offset(0, 4),
    this.border,
    this.color,
    this.width,
    this.height,
    this.padding,
    this.margin,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    // Choose active glow color based on settings
    final resolvedGlowColor = glowColor ?? 
        (isDark ? DesignSystem.darkPrimary.withOpacity(0.2) : DesignSystem.lightAccent.withOpacity(0.15));

    return Container(
      width: width,
      height: height,
      margin: margin,
      decoration: BoxDecoration(
        color: color ?? (isDark ? DesignSystem.darkSurface : DesignSystem.lightSurface),
        borderRadius: borderRadius ?? DesignSystem.borderXL,
        border: border ?? Border.all(
          color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: resolvedGlowColor,
            blurRadius: blurRadius,
            spreadRadius: spreadRadius,
            offset: offset,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: borderRadius ?? DesignSystem.borderXL,
        child: Padding(
          padding: padding ?? EdgeInsets.zero,
          child: child,
        ),
      ),
    );
  }
}
