import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../theme/design_system.dart';
import 'glow_container.dart';

import '../../l10n/app_localizations.dart';

enum DashboardChartType { line, bar, pie }

class DashboardChartItem {
  final String label;
  final double value;
  final Color? color;

  const DashboardChartItem({
    required this.label,
    required this.value,
    this.color,
  });
}

class DashboardChart extends StatelessWidget {
  final String title;
  final DashboardChartType type;
  final List<DashboardChartItem> items;
  final Color primaryColor;
  final String valuePrefix;
  final String valueSuffix;
  final double height;

  const DashboardChart({
    super.key,
    required this.title,
    required this.type,
    required this.items,
    this.primaryColor = DesignSystem.lightAccent,
    this.valuePrefix = '',
    this.valueSuffix = '',
    this.height = 300,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final activePrimaryColor = isDark ? DesignSystem.darkPrimary : primaryColor;

    return GlowContainer(
      glowColor: activePrimaryColor.withOpacity(isDark ? 0.05 : 0.02),
      padding: const EdgeInsets.all(20),
      borderRadius: DesignSystem.borderXL,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: isDark ? DesignSystem.darkTextPrimary : DesignSystem.lightTextPrimary,
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: height - 60,
            child: items.isEmpty
                ? Center(child: Text(AppLocalizations.of(context)!.noDataAvailable))
                : _buildChart(context, isDark, activePrimaryColor),
          ),
        ],
      ),
    );
  }

  Widget _buildChart(BuildContext context, bool isDark, Color accentColor) {
    switch (type) {
      case DashboardChartType.line:
        return _buildLineChart(isDark, accentColor);
      case DashboardChartType.bar:
        return _buildBarChart(isDark, accentColor);
      case DashboardChartType.pie:
        return _buildPieChart(isDark, accentColor);
    }
  }

  Widget _buildLineChart(bool isDark, Color accentColor) {
    final gridColor = isDark ? DesignSystem.darkBorder.withOpacity(0.5) : DesignSystem.lightBorder;
    final textColor = isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary;

    final spots = <FlSpot>[];
    for (int i = 0; i < items.length; i++) {
      spots.add(FlSpot(i.toDouble(), items[i].value));
    }

    return LineChart(
      LineChartData(
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          getDrawingHorizontalLine: (value) => FlLine(
            color: gridColor,
            strokeWidth: 1,
            dashArray: [4, 4],
          ),
        ),
        titlesData: FlTitlesData(
          show: true,
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 30,
              interval: 1,
              getTitlesWidget: (value, meta) {
                final index = value.toInt();
                if (index < 0 || index >= items.length) return const SizedBox.shrink();
                return SideTitleWidget(
                  meta: meta,
                  child: Text(
                    items[index].label,
                    style: TextStyle(
                      color: textColor,
                      fontWeight: FontWeight.w500,
                      fontSize: 10,
                    ),
                  ),
                );
              },
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 55,
              getTitlesWidget: (value, meta) {
                return SideTitleWidget(
                  meta: meta,
                  child: Text(
                    '$valuePrefix${value.toInt()}$valueSuffix',
                    maxLines: 1,
                    softWrap: false,
                    overflow: TextOverflow.visible,
                    style: TextStyle(
                      color: textColor,
                      fontWeight: FontWeight.w500,
                      fontSize: 10,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        borderData: FlBorderData(show: false),
        minX: 0,
        maxX: (items.length - 1).toDouble(),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            color: accentColor,
            barWidth: 3,
            isStrokeCapRound: true,
            dotData: const FlDotData(show: true),
            belowBarData: BarAreaData(
              show: true,
              color: accentColor.withOpacity(0.15),
            ),
          ),
        ],
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            getTooltipColor: (_) => isDark ? DesignSystem.darkCard : Colors.white,
            getTooltipItems: (touchedSpots) {
              return touchedSpots.map((spot) {
                final item = items[spot.x.toInt()];
                return LineTooltipItem(
                  '${item.label}: $valuePrefix${spot.y.toStringAsFixed(1)}$valueSuffix',
                  TextStyle(
                    color: isDark ? DesignSystem.darkTextPrimary : DesignSystem.lightTextPrimary,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                );
              }).toList();
            },
          ),
        ),
      ),
    );
  }

  Widget _buildBarChart(bool isDark, Color accentColor) {
    final gridColor = isDark ? DesignSystem.darkBorder.withOpacity(0.5) : DesignSystem.lightBorder;
    final textColor = isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary;

    final barGroups = <BarChartGroupData>[];
    for (int i = 0; i < items.length; i++) {
      barGroups.add(
        BarChartGroupData(
          x: i,
          barRods: [
            BarChartRodData(
              toY: items[i].value,
              color: items[i].color ?? accentColor,
              width: 14,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(4),
                topRight: Radius.circular(4),
              ),
              backDrawRodData: BackgroundBarChartRodData(
                show: true,
                toY: items.map((e) => e.value).reduce((a, b) => a > b ? a : b) * 1.1,
                color: isDark ? DesignSystem.darkBorder.withOpacity(0.3) : DesignSystem.lightBorder.withOpacity(0.3),
              ),
            ),
          ],
        ),
      );
    }

    return BarChart(
      BarChartData(
        barGroups: barGroups,
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          getDrawingHorizontalLine: (value) => FlLine(
            color: gridColor,
            strokeWidth: 1,
            dashArray: [4, 4],
          ),
        ),
        titlesData: FlTitlesData(
          show: true,
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 30,
              getTitlesWidget: (value, meta) {
                final index = value.toInt();
                if (index < 0 || index >= items.length) return const SizedBox.shrink();
                return SideTitleWidget(
                  meta: meta,
                  child: Text(
                    items[index].label,
                    style: TextStyle(
                      color: textColor,
                      fontWeight: FontWeight.w500,
                      fontSize: 10,
                    ),
                  ),
                );
              },
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 55,
              getTitlesWidget: (value, meta) {
                return SideTitleWidget(
                  meta: meta,
                  child: Text(
                    '$valuePrefix${value.toInt()}$valueSuffix',
                    maxLines: 1,
                    softWrap: false,
                    overflow: TextOverflow.visible,
                    style: TextStyle(
                      color: textColor,
                      fontWeight: FontWeight.w500,
                      fontSize: 10,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        borderData: FlBorderData(show: false),
        barTouchData: BarTouchData(
          touchTooltipData: BarTouchTooltipData(
            getTooltipColor: (_) => isDark ? DesignSystem.darkCard : Colors.white,
            getTooltipItem: (group, groupIndex, rod, rodIndex) {
              final item = items[group.x.toInt()];
              return BarTooltipItem(
                '${item.label}\n$valuePrefix${rod.toY.toStringAsFixed(1)}$valueSuffix',
                TextStyle(
                  color: isDark ? DesignSystem.darkTextPrimary : DesignSystem.lightTextPrimary,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildPieChart(bool isDark, Color accentColor) {
    final colors = [
      accentColor,
      isDark ? DesignSystem.darkSecondary : DesignSystem.lightSecondary,
      const Color(0xFFF59E0B),
      const Color(0xFF10B981),
      const Color(0xFFEF4444),
      const Color(0xFF8B5CF6),
    ];

    final sections = <PieChartSectionData>[];
    for (int i = 0; i < items.length; i++) {
      final color = items[i].color ?? colors[i % colors.length];
      sections.add(
        PieChartSectionData(
          color: color,
          value: items[i].value,
          title: '${items[i].value.toInt()}%',
          radius: 40,
          titleStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      );
    }

    return Row(
      children: [
        Expanded(
          flex: 3,
          child: PieChart(
            PieChartData(
              sections: sections,
              centerSpaceRadius: 40,
              sectionsSpace: 2,
            ),
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          flex: 2,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(items.length, (index) {
              final color = items[index].color ?? colors[index % colors.length];
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child: Row(
                  children: [
                    Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        items[index].label,
                        style: TextStyle(
                          color: isDark ? DesignSystem.darkTextPrimary : DesignSystem.lightTextPrimary,
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}
