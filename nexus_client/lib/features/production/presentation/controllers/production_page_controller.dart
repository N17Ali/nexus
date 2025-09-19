import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nexus/features/production/domain/entities/production_entry.dart';
import 'package:nexus/features/production/presentation/cubit/production_cubit.dart';
import 'package:nexus/features/production/presentation/widgets/production_delete_dialog.dart';
import 'package:nexus/features/production/presentation/widgets/production_entry_sheet.dart';
import 'package:nexus/features/sites/domain/entities/site.dart';
import 'package:nexus/features/sites/presentation/cubit/sites_cubit.dart';
import 'package:nexus/features/sites/presentation/cubit/sites_state.dart';

class ProductionPageController {
  final TextEditingController filterController = TextEditingController();
  final FocusNode searchFocusNode = FocusNode();

  Timer? _debounce;

  void initialize(BuildContext context) {
    _initializeData(context);
    _setupListeners(context);
  }

  void dispose() {
    filterController.dispose();
    searchFocusNode.dispose();
    _debounce?.cancel();
  }

  void _initializeData(BuildContext context) {
    context.read<ProductionCubit>().fetchInitialEntries();

    if (context.read<SitesCubit>().state is SitesInitial) {
      context.read<SitesCubit>().fetchSites();
    }
  }

  void _setupListeners(BuildContext context) {
    filterController.addListener(() => _onFilterChanged(context));
  }

  void _onFilterChanged(BuildContext context) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () {
      context.read<ProductionCubit>().filter(filterController.text);
    });
  }

  void nextPage(BuildContext context) {
    final cubit = context.read<ProductionCubit>();
    if (!cubit.state.hasReachedMax) {
      cubit.fetchPage(cubit.state.page + 1);
    }
  }

  void previousPage(BuildContext context) {
    final cubit = context.read<ProductionCubit>();
    if (cubit.state.page > 1) {
      cubit.fetchPage(cubit.state.page - 1);
    }
  }

  void onSearchClose(BuildContext context) {
    context.read<ProductionCubit>().filter('');
  }

  void unfocusSearch() {
    searchFocusNode.unfocus();
  }

  void showEntryBottomSheet(
    BuildContext context, {
    required List<Site> sites,
    ProductionEntry? entry,
  }) {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.0)),
      ),
      clipBehavior: Clip.antiAliasWithSaveLayer,
      builder: (_) => BlocProvider.value(
        value: context.read<ProductionCubit>(),
        child: ProductionEntrySheet(sites: sites, entry: entry),
      ),
    );
  }

  void showDeleteConfirmation(BuildContext context, int id) {
    showDialog(
      context: context,
      builder: (dialogContext) => ProductionDeleteDialog(
        onConfirm: () {
          final navigator = Navigator.of(dialogContext);
          if (dialogContext.mounted) {
            navigator.pop();
          }
          context.read<ProductionCubit>().removeEntry(id);
        },
      ),
    );
  }
}
