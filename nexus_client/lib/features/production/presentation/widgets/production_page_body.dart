import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nexus/core/utils/toast_service.dart';
import 'package:nexus/features/production/presentation/controllers/production_page_controller.dart';
import 'package:nexus/features/production/presentation/cubit/production_cubit.dart';
import 'package:nexus/features/production/presentation/cubit/production_state.dart';
import 'package:nexus/features/production/presentation/widgets/production_content_switcher.dart';

class ProductionPageBody extends StatelessWidget {
  final ProductionPageController controller;

  const ProductionPageBody({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16, left: 16, right: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: Theme.of(context).colorScheme.surface,
      ),
      child: BlocConsumer<ProductionCubit, ProductionState>(
        listener: (context, state) => _handleStateChanges(context, state),
        builder: (context, state) => _buildContent(context, state),
      ),
    );
  }

  void _handleStateChanges(BuildContext context, ProductionState state) {
    if (state.successMessage != null) {
      ToastService.showSuccessToast(
        context,
        title: 'موفقیت',
        description: state.successMessage!,
      );
      context.read<ProductionCubit>().clearMessages();
    }

    if (state.errorMessage != null) {
      ToastService.showErrorToast(
        context,
        title: 'خطا',
        description: state.errorMessage!,
      );
      context.read<ProductionCubit>().clearMessages();
    }
  }

  Widget _buildContent(BuildContext context, ProductionState state) {
    return ProductionContentSwitcher(state: state, controller: controller);
  }
}
