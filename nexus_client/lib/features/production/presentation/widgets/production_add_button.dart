import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nexus/features/production/presentation/controllers/production_page_controller.dart';
import 'package:nexus/features/sites/presentation/cubit/sites_cubit.dart';
import 'package:nexus/features/sites/presentation/cubit/sites_state.dart';

class ProductionAddButton extends StatelessWidget {
  final ProductionPageController controller;

  const ProductionAddButton({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SitesCubit, SitesState>(
      builder: (context, sitesState) {
        final bool isSitesReady = sitesState is SitesLoaded;

        return IconButton.filled(
          onPressed: isSitesReady
              ? () => controller.showEntryBottomSheet(
                  context,
                  sites: sitesState.sites,
                )
              : null,
          tooltip: 'افزودن رکورد جدید',
          icon: Icon(Icons.add, color: Theme.of(context).colorScheme.onPrimary),
        );
      },
    );
  }
}
