import 'package:data_table_2/data_table_2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nexus/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:nexus/features/production/domain/entities/production_entry.dart';
import 'package:nexus/features/production/presentation/controllers/production_page_controller.dart';
import 'package:nexus/features/production/presentation/cubit/production_cubit.dart';
import 'package:nexus/features/production/presentation/cubit/production_state.dart';
import 'package:nexus/features/sites/presentation/cubit/sites_cubit.dart';

class ProductionDataTable extends StatelessWidget {
  final ProductionState state;
  final List<ProductionEntry> entries;
  final ProductionPageController controller;

  const ProductionDataTable({
    super.key,
    required this.state,
    required this.entries,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return DataTable2(
      columnSpacing: 12,
      horizontalMargin: 12,
      minWidth: 800,
      sortColumnIndex: state.sortColumnIndex,
      sortAscending: state.sortAscending,
      columns: _buildColumns(context),
      rows: _buildRows(context),
    );
  }

  List<DataColumn2> _buildColumns(BuildContext context) {
    return [
      DataColumn2(
        label: const ProductionTableHeader(text: 'سایت'),
        size: ColumnSize.L,
        onSort: (i, a) => context.read<ProductionCubit>().sort(i),
      ),
      DataColumn2(
        label: const ProductionTableHeader(text: 'ماه/سال'),
        numeric: true,
        onSort: (i, a) => context.read<ProductionCubit>().sort(i),
      ),
      DataColumn2(
        label: const ProductionTableHeader(text: 'تولید'),
        numeric: true,
        onSort: (i, a) => context.read<ProductionCubit>().sort(i),
      ),
      DataColumn2(
        label: const ProductionTableHeader(text: 'برنامه تولید'),
        numeric: true,
        onSort: (i, a) => context.read<ProductionCubit>().sort(i),
      ),
      DataColumn2(
        label: const ProductionTableHeader(text: 'خوراک'),
        numeric: true,
        onSort: (i, a) => context.read<ProductionCubit>().sort(i),
      ),
      DataColumn2(
        label: const ProductionTableHeader(text: 'برنامه خوراک'),
        numeric: true,
        onSort: (i, a) => context.read<ProductionCubit>().sort(i),
      ),
      const DataColumn2(label: ProductionTableHeader(text: 'عملیات')),
    ];
  }

  List<DataRow> _buildRows(BuildContext context) {
    final canManage = context.read<AuthCubit>().hasPermission(
      "Permissions.Production.Manage",
    );

    return entries.map((entry) {
      return DataRow(
        cells: [
          DataCell(ProductionTableCell(text: entry.siteName)),
          DataCell(ProductionTableCell(text: '${entry.year}/${entry.month}')),
          DataCell(ProductionTableCell(text: entry.production.toString())),
          DataCell(ProductionTableCell(text: entry.productionPlan.toString())),
          DataCell(ProductionTableCell(text: entry.feed.toString())),
          DataCell(ProductionTableCell(text: entry.feedPlan.toString())),
          DataCell(
            ProductionActionButtons(
              entry: entry,
              canManage: canManage,
              controller: controller,
            ),
          ),
        ],
      );
    }).toList();
  }
}

class ProductionTableHeader extends StatelessWidget {
  final String text;

  const ProductionTableHeader({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontFamily: 'Vazirmatn',
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

class ProductionTableCell extends StatelessWidget {
  final String text;

  const ProductionTableCell({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(text, style: const TextStyle(fontFamily: 'Vazirmatn'));
  }
}

class ProductionActionButtons extends StatelessWidget {
  final ProductionEntry entry;
  final bool canManage;
  final ProductionPageController controller;

  const ProductionActionButtons({
    super.key,
    required this.entry,
    required this.canManage,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    if (!canManage) return const SizedBox.shrink();

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ProductionEditButton(entry: entry, controller: controller),
        ProductionDeleteButton(entry: entry, controller: controller),
      ],
    );
  }
}

class ProductionEditButton extends StatelessWidget {
  final ProductionEntry entry;
  final ProductionPageController controller;

  const ProductionEditButton({
    super.key,
    required this.entry,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.edit_outlined),
      onPressed: () => controller.showEntryBottomSheet(
        context,
        sites: context.read<SitesCubit>().state.sites,
        entry: entry,
      ),
      tooltip: 'ویرایش',
    );
  }
}

class ProductionDeleteButton extends StatelessWidget {
  final ProductionEntry entry;
  final ProductionPageController controller;

  const ProductionDeleteButton({
    super.key,
    required this.entry,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        Icons.delete_outline,
        color: Theme.of(context).colorScheme.error,
      ),
      onPressed: () => controller.showDeleteConfirmation(context, entry.id),
      tooltip: 'حذف',
    );
  }
}
