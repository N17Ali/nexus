import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:nexus/features/dashboard/presentation/widgets/legend_item.dart';
import 'package:nexus/features/production/domain/entities/production_entry.dart';

class ProductionChart extends StatelessWidget {
  const ProductionChart({super.key, required this.entries});
  final List<ProductionEntry> entries;

  double _calculateMaxY(List<ProductionEntry> entries) {
    double maxVal = 0;
    for (var entry in entries) {
      if (entry.production > maxVal) maxVal = entry.production;
      if (entry.productionPlan > maxVal) maxVal = entry.productionPlan;
    }
    return maxVal * 1.2;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'تولید در مقابل برنامه',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                LegendItem(
                  color: Theme.of(context).colorScheme.secondary,
                  text: 'برنامه',
                ),
                const SizedBox(width: 16),
                LegendItem(
                  color: Theme.of(context).colorScheme.primary,
                  text: 'تولید',
                ),
              ],
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 300,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: _calculateMaxY(entries),
                  barTouchData: BarTouchData(
                    touchTooltipData: BarTouchTooltipData(
                      getTooltipColor: (_) =>
                          Theme.of(context).colorScheme.surface,
                      getTooltipItem: (group, groupIndex, rod, rodIndex) {
                        String siteName = entries[group.x.toInt()].siteName;
                        String label = rodIndex == 0 ? 'تولید' : 'برنامه';
                        return BarTooltipItem(
                          '$siteName\n',
                          TextStyle(
                            color: Theme.of(context).colorScheme.onSurface,
                            fontWeight: FontWeight.bold,
                          ),
                          children: <TextSpan>[
                            TextSpan(
                              text: '$label: ${rod.toY.round()}',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  titlesData: FlTitlesData(
                    show: true,
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (double value, TitleMeta meta) {
                          final style = Theme.of(context).textTheme.bodySmall;
                          return SideTitleWidget(
                            meta: meta,

                            space: 16,
                            child: Text(
                              entries[value.toInt()].siteName,
                              style: style,
                            ),
                          );
                        },
                        reservedSize: 38,
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 40,
                        getTitlesWidget: (value, meta) {
                          return Text(NumberFormat.compact().format(value));
                        },
                      ),
                    ),
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    horizontalInterval: _calculateMaxY(entries) / 5,
                    getDrawingHorizontalLine: (value) {
                      return FlLine(
                        color: Theme.of(context).dividerColor,
                        strokeWidth: 1,
                      );
                    },
                  ),
                  barGroups: List.generate(entries.length, (index) {
                    final entry = entries[index];
                    return BarChartGroupData(
                      x: index,
                      barRods: [
                        BarChartRodData(
                          toY: entry.production,
                          color: Theme.of(context).colorScheme.primary,
                          width: 16,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        BarChartRodData(
                          toY: entry.productionPlan,
                          color: Theme.of(context).colorScheme.secondary,
                          width: 16,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ],
                    );
                  }),
                ),
                duration: const Duration(milliseconds: 250),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
