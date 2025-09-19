import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nexus/features/dashboard/presentation/cubit/dashboard_cubit.dart';
import 'package:nexus/features/dashboard/presentation/cubit/dashboard_state.dart';
import 'package:nexus/features/dashboard/presentation/widgets/production_chart.dart';
import 'package:nexus/features/dashboard/presentation/widgets/production_pie_chart.dart';
import 'package:nexus/features/dashboard/presentation/widgets/summary_section.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int touchedIndex = -1;

  @override
  void initState() {
    super.initState();
    context.read<DashboardCubit>().fetchDashboardData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('داشبورد'),
        actionsPadding: const EdgeInsets.symmetric(horizontal: 16),
        actions: [
          IconButton.filled(
            icon: Icon(
              Icons.refresh,
              color: Theme.of(context).colorScheme.onPrimary,
            ),
            tooltip: 'بروزرسانی',
            onPressed: () =>
                context.read<DashboardCubit>().fetchDashboardData(),
          ),
        ],
      ),
      body: Container(
        margin: const EdgeInsets.only(bottom: 16, left: 16, right: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: Theme.of(context).colorScheme.surface,
        ),
        child: BlocBuilder<DashboardCubit, DashboardState>(
          builder: (context, state) {
            if (state is DashboardLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is DashboardError) {
              return Center(child: Text(state.message));
            }
            if (state is DashboardLoaded) {
              if (state.entries.isEmpty) {
                return const Center(
                  child: Text('داده ای برای نمایش وجود ندارد.'),
                );
              }
              return SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: MediaQuery.of(context).size.height * .85,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SummarySection(entries: state.entries),
                      const SizedBox(height: 24),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          if (constraints.maxWidth < 800) {
                            return Column(
                              children: [
                                ProductionChart(entries: state.entries),
                                const SizedBox(height: 24),
                                ProductionPieChart(entries: state.entries),
                              ],
                            );
                          } else {
                            return IntrinsicHeight(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    flex: 2,
                                    child: ProductionChart(
                                      entries: state.entries,
                                    ),
                                  ),
                                  const SizedBox(width: 24),
                                  Expanded(
                                    flex: 1,
                                    child: ProductionPieChart(
                                      entries: state.entries,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }
                        },
                      ),
                    ],
                  ),
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
