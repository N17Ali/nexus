import 'package:flutter/material.dart';
import 'package:nexus/features/production/presentation/controllers/production_page_controller.dart';
import 'package:nexus/features/production/presentation/cubit/production_state.dart';
import 'package:nexus/features/production/presentation/widgets/production_data_table_wrapper.dart';
import 'package:nexus/features/production/presentation/widgets/production_state_widgets.dart';

class ProductionContentSwitcher extends StatelessWidget {
  final ProductionState state;
  final ProductionPageController controller;

  const ProductionContentSwitcher({
    super.key,
    required this.state,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    if (state.status == ProductionStatus.initial ||
        (state.status == ProductionStatus.loading && state.entries.isEmpty)) {
      return const ProductionLoadingWidget();
    }

    if (state.status == ProductionStatus.error && state.entries.isEmpty) {
      return ProductionErrorWidget(
        message: state.errorMessage ?? 'خطا در بارگذاری اطلاعات',
      );
    }

    return ProductionDataTableWrapper(
      state: state,
      entries: state.filteredEntries,
      controller: controller,
    );
  }
}
