import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/design_system.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final double blur;
  final double opacity;
  final Color? color;
  final BorderRadius? borderRadius;
  final Border? border;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;

  const GlassCard({
    super.key,
    required this.child,
    this.blur = 12.0,
    this.opacity = 0.5,
    this.color,
    this.borderRadius,
    this.border,
    this.width,
    this.height,
    this.padding,
    this.margin,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final resolvedColor = color ?? 
        (isDark 
            ? DesignSystem.darkSurfaceGlass.withOpacity(opacity) 
            : DesignSystem.lightSurfaceGlass.withOpacity(opacity));

    final resolvedBorder = border ?? Border.all(
      color: isDark 
          ? Colors.white.withOpacity(0.08) 
          : Colors.white.withOpacity(0.4),
      width: 1.2,
    );

    final resolvedRadius = borderRadius ?? DesignSystem.borderXL;

    return Container(
      width: width,
      height: height,
      margin: margin,
      decoration: BoxDecoration(
        boxShadow: isDark 
            ? [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 24,
                  offset: const Offset(0, 10),
                )
              ]
            : [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                )
              ],
      ),
      child: ClipRRect(
        borderRadius: resolvedRadius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
          child: Container(
            padding: padding,
            decoration: BoxDecoration(
              color: resolvedColor,
              borderRadius: resolvedRadius,
              border: resolvedBorder,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
