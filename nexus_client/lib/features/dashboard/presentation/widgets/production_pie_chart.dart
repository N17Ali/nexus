import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:nexus/features/dashboard/presentation/widgets/legend_item.dart';
import 'package:nexus/features/production/domain/entities/production_entry.dart';

class ProductionPieChart extends StatefulWidget {
  const ProductionPieChart({super.key, required this.entries});
  final List<ProductionEntry> entries;

  @override
  State<ProductionPieChart> createState() => _ProductionPieChartState();
}

class _ProductionPieChartState extends State<ProductionPieChart> {
  int touchedIndex = -1;
  @override
  Widget build(BuildContext context) {
    final Map<String, double> productionBySite = {};
    double totalProduction = 0;
    for (var entry in widget.entries) {
      productionBySite.update(
        entry.siteName,
        (value) => value + entry.production,
        ifAbsent: () => entry.production,
      );
      totalProduction += entry.production;
    }

    if (totalProduction == 0) {
      return const SizedBox.shrink();
    }

    final List<PieChartSectionData> sections = [];
    final List<LegendItem> legendItems = [];
    int i = 0;
    final colors = [
      const Color(0xFFB22234),
      const Color(0xFF1ABC9C),
      const Color(0xFF7ED321),
      const Color(0xFFF5A623),
      const Color(0xFF4A90E2),
      const Color(0xFF8E44AD),
      const Color(0xFFFF6F61),
      const Color(0xFFD0021B),
      const Color(0xFF50E3C2),
      const Color(0xFFBD10E0),
    ];

    productionBySite.forEach((siteName, production) {
      final isTouched = i == touchedIndex;
      final fontSize = isTouched ? 16.0 : 12.0;
      final radius = isTouched ? 80.0 : 70.0;
      final color = colors[i % colors.length];

      sections.add(
        PieChartSectionData(
          color: color,
          value: production,
          title: '${(production / totalProduction * 100).toStringAsFixed(1)}%',
          radius: radius,
          titleStyle: TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.bold,
            color: const Color(0xffffffff),
          ),
        ),
      );
      legendItems.add(LegendItem(color: color, text: siteName));
      i++;
    });

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              'سهم تولید هر سایت',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 300,
              child: PieChart(
                PieChartData(
                  pieTouchData: PieTouchData(
                    touchCallback: (FlTouchEvent event, pieTouchResponse) {
                      setState(() {
                        if (!event.isInterestedForInteractions ||
                            pieTouchResponse == null ||
                            pieTouchResponse.touchedSection == null) {
                          touchedIndex = -1;
                          return;
                        }
                        touchedIndex = pieTouchResponse
                            .touchedSection!
                            .touchedSectionIndex;
                      });
                    },
                  ),
                  borderData: FlBorderData(show: false),
                  sectionsSpace: 2,
                  centerSpaceRadius: 40,
                  sections: sections,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Wrap(
              spacing: 16,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: legendItems,
            ),
          ],
        ),
      ),
    );
  }
}
