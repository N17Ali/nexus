import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:nexus/features/dashboard/presentation/widgets/summary_card.dart';
import 'package:nexus/features/production/domain/entities/production_entry.dart';

class SummarySection extends StatelessWidget {
  const SummarySection({super.key, required this.entries});
  final List<ProductionEntry> entries;

  @override
  Widget build(BuildContext context) {
    final totalProduction = entries.fold<double>(
      0,
      (sum, item) => sum + item.production,
    );
    final totalFeed = entries.fold<double>(0, (sum, item) => sum + item.feed);
    final totalPlan = entries.fold<double>(
      0,
      (sum, item) => sum + item.productionPlan,
    );
    final achievement = totalPlan > 0 ? (totalProduction / totalPlan) * 100 : 0;

    final summaryCards = <Widget>[
      SummaryCard(
        title: 'مجموع تولید',
        value: NumberFormat.compact().format(totalProduction),
        icon: Icons.precision_manufacturing_outlined,
        color: const Color(0xFFB22234),
      ),
      SummaryCard(
        title: 'مجموع خوراک',
        value: NumberFormat.compact().format(totalFeed),
        icon: Icons.local_gas_station_outlined,
        color: const Color(0xFFF5A623),
      ),
      SummaryCard(
        title: 'درصد تحقق برنامه',
        value: '${achievement.toStringAsFixed(1)}%',
        icon: Icons.show_chart_outlined,
        color: const Color(0xFF1ABC9C),
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 850) {
          return Row(
            children: [
              Expanded(child: summaryCards[0]),
              const SizedBox(width: 16),
              Expanded(child: summaryCards[1]),
              const SizedBox(width: 16),
              Expanded(child: summaryCards[2]),
            ],
          );
        } else {
          return Wrap(
            spacing: 16.0,
            runSpacing: 16.0,
            alignment: WrapAlignment.center,
            children: summaryCards,
          );
        }
      },
    );
  }
}
