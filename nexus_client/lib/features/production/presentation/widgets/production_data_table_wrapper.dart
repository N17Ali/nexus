import 'package:flutter/material.dart';
import 'package:nexus/features/production/domain/entities/production_entry.dart';
import 'package:nexus/features/production/presentation/controllers/production_page_controller.dart';
import 'package:nexus/features/production/presentation/cubit/production_state.dart';
import 'package:nexus/features/production/presentation/widgets/production_data_table.dart';
import 'package:nexus/features/production/presentation/widgets/production_state_widgets.dart';

class ProductionDataTableWrapper extends StatelessWidget {
  final ProductionState state;
  final List<ProductionEntry> entries;
  final ProductionPageController controller;

  const ProductionDataTableWrapper({
    super.key,
    required this.state,
    required this.entries,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Expanded(
            child: entries.isEmpty
                ? const ProductionEmptyWidget()
                : ProductionDataTable(
                    state: state,
                    entries: entries,
                    controller: controller,
                  ),
          ),
          if (state.entries.isNotEmpty)
            _PaginationControls(state: state, controller: controller),
        ],
      ),
    );
  }
}

class _PaginationControls extends StatelessWidget {
  const _PaginationControls({required this.state, required this.controller});

  final ProductionState state;
  final ProductionPageController controller;

  @override
  Widget build(BuildContext context) {
    if (state.status == ProductionStatus.loading && state.entries.isNotEmpty) {
      return const Padding(
        padding: EdgeInsets.only(top: 16.0, bottom: 8.0),
        child: CircularProgressIndicator(),
      );
    }

    if (state.page == 1 && state.hasReachedMax) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            icon: const Icon(Icons.keyboard_arrow_right_outlined, size: 36),
            tooltip: 'صفحه قبل',

            onPressed: state.page > 1
                ? () => controller.previousPage(context)
                : null,
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              'صفحه ${state.page} از ${state.totalPages}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),

          IconButton(
            icon: const Icon(Icons.keyboard_arrow_left_outlined, size: 36),
            tooltip: 'صفحه بعد',

            onPressed: !state.hasReachedMax
                ? () => controller.nextPage(context)
                : null,
          ),
        ],
      ),
    );
  }
}
