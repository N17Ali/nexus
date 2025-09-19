import 'package:data_table_2/data_table_2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:nexus/core/utils/toast_service.dart';
import 'package:nexus/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:nexus/features/sites/domain/entities/site.dart';
import 'package:nexus/features/sites/presentation/cubit/sites_cubit.dart';
import 'package:nexus/features/sites/presentation/cubit/sites_state.dart';
import 'package:nexus/features/sites/presentation/widgets/site_sheet.dart';

class SitesPage extends StatefulWidget {
  const SitesPage({super.key});

  @override
  State<SitesPage> createState() => _SitesPageState();
}

class _SitesPageState extends State<SitesPage> {
  @override
  void initState() {
    super.initState();
    context.read<SitesCubit>().fetchSites();
  }

  void _showSiteSheet({Site? site}) {
    showModalBottomSheet(
      isDismissible: true,
      context: context,
      builder: (context) {
        return SiteSheet(
          site: site,
          onSave: (name) {
            if (site == null) {
              context.read<SitesCubit>().addSite(name);
            } else {
              context.read<SitesCubit>().editSite(site.id, name);
            }
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final canManage = context.read<AuthCubit>().hasPermission(
      "Permissions.Sites.Manage",
    );
    return Scaffold(
      appBar: AppBar(
        title: const Text('مدیریت سایت‌ها'),
        actionsPadding: const EdgeInsets.symmetric(horizontal: 16),
        actions: [
          IconButton.filled(
            onPressed: canManage ? _showSiteSheet : null,
            tooltip: 'افزودن سایت جدید',
            icon: Icon(
              Icons.add,
              color: Theme.of(context).colorScheme.onPrimary,
            ),
          ),
        ],
      ),
      body: Container(
        margin: const EdgeInsets.only(bottom: 16, left: 16, right: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: Theme.of(context).colorScheme.surface,
        ),
        child: BlocConsumer<SitesCubit, SitesState>(
          listener: (context, state) {
            if (state is SitesError) {
              ToastService.showErrorToast(
                context,
                title: 'خطا',
                description: state.message,
              );
            }
            if (state is SitesLoaded && state.successMessage != null) {
              ToastService.showSuccessToast(
                context,
                title: 'موفقیت',
                description: state.successMessage!,
              );
            }
          },
          builder: (context, state) {
            if (state is SitesLoading && state.sites.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is SitesLoaded && state.sites.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Lottie.asset('assets/lotties/empty_state.json'),
                    const Text('هیچ سایتی یافت نشد.'),
                  ],
                ),
              );
            }

            if (state.sites.isNotEmpty) {
              return Padding(
                padding: const EdgeInsets.all(16),
                child: DataTable2(
                  columnSpacing: 12,
                  horizontalMargin: 12,
                  minWidth: 750,
                  columns: const [
                    DataColumn2(
                      label: Text('شناسه سایت'),
                      numeric: true,
                      size: ColumnSize.S,
                    ),
                    DataColumn2(label: Text('نام سایت'), size: ColumnSize.M),
                    DataColumn2(label: Text('عملیات'), size: ColumnSize.S),
                  ],
                  rows: List<DataRow>.generate(state.sites.length, (index) {
                    final site = state.sites[index];
                    return DataRow(
                      cells: [
                        DataCell(Text(site.id.toString())),
                        DataCell(Text(site.name)),
                        DataCell(
                          canManage
                              ? Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.edit_outlined),
                                      onPressed: () =>
                                          _showSiteSheet(site: site),
                                      tooltip: 'ویرایش',
                                    ),
                                  ],
                                )
                              : const SizedBox(),
                        ),
                      ],
                    );
                  }),
                ),
              );
            }
            return Center(child: Lottie.asset('assets/lotties/alert.json'));
          },
        ),
      ),
    );
  }
}
