import 'package:flutter/material.dart';
import '../theme/design_system.dart';
import 'glow_container.dart';

class DashboardKpiCard extends StatefulWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final String? subtitle;
  final String? trend;
  final bool isTrendPositive;

  const DashboardKpiCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    this.subtitle,
    this.trend,
    this.isTrendPositive = true,
  });

  @override
  State<DashboardKpiCard> createState() => _DashboardKpiCardState();
}

class _DashboardKpiCardState extends State<DashboardKpiCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedScale(
        scale: _isHovered ? 1.02 : 1.0,
        duration: const Duration(milliseconds: 200),
        child: GlowContainer(
          glowColor: widget.color.withOpacity(isDark ? 0.08 : 0.05),
          blurRadius: _isHovered ? 24.0 : 16.0,
          spreadRadius: _isHovered ? 2.0 : 1.0,
          padding: const EdgeInsets.all(20),
          borderRadius: DesignSystem.borderXL,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      widget.title,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: widget.color.withOpacity(0.12),
                      borderRadius: DesignSystem.borderM,
                    ),
                    child: Icon(
                      widget.icon,
                      color: widget.color,
                      size: 20,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                widget.value,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  letterSpacing: -0.5,
                  fontSize: 26,
                  color: isDark ? DesignSystem.darkTextPrimary : DesignSystem.lightTextPrimary,
                ),
              ),
              if (widget.trend != null || widget.subtitle != null) ...[
                const SizedBox(height: 8),
                Row(
                  children: [
                    if (widget.trend != null) ...[
                      Icon(
                        widget.isTrendPositive ? Icons.trending_up_rounded : Icons.trending_down_rounded,
                        color: widget.isTrendPositive ? DesignSystem.success : DesignSystem.error,
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        widget.trend!,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: widget.isTrendPositive ? DesignSystem.success : DesignSystem.error,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                    if (widget.subtitle != null)
                      Expanded(
                        child: Text(
                          widget.subtitle!,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
