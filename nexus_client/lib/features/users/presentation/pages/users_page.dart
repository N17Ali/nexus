import 'package:data_table_2/data_table_2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:nexus/core/utils/toast_service.dart';
import 'package:nexus/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:nexus/features/users/domain/entities/user.dart';
import 'package:nexus/features/users/presentation/cubit/users_cubit.dart';
import 'package:nexus/features/users/presentation/cubit/users_state.dart';
import 'package:nexus/features/users/presentation/widgets/user_modal_bottom_sheet.dart';
import 'package:nexus/features/users/presentation/widgets/permission_chips.dart';

class UsersPage extends StatefulWidget {
  const UsersPage({super.key});

  @override
  State<UsersPage> createState() => _UsersPageState();
}

class _UsersPageState extends State<UsersPage> {
  @override
  void initState() {
    super.initState();
    context.read<UsersCubit>().fetchUsers();
  }

  void _showUserSheet({User? user}) {
    final state = context.read<UsersCubit>().state;
    if (state is UsersLoaded) {
      UserModalBottomSheet.show(
        context,
        user: user,
        allPermissions: state.allPermissions,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final canManage = context.read<AuthCubit>().hasPermission(
      "Permissions.Users.Manage",
    );
    return Scaffold(
      appBar: AppBar(
        title: const Text('کاربران'),
        actionsPadding: const EdgeInsets.symmetric(horizontal: 16),
        actions: [
          IconButton.filled(
            onPressed: canManage ? _showUserSheet : null,
            tooltip: 'افزودن کاربر جدید',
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
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: BlocConsumer<UsersCubit, UsersState>(
            listener: (context, state) {
              if (state is UsersLoaded) {
                if (state.successMessage != null) {
                  ToastService.showSuccessToast(
                    context,
                    title: 'موفقیت',
                    description: state.successMessage!,
                  );
                  context.read<UsersCubit>().clearMessages();
                }

                if (state.errorMessage != null) {
                  ToastService.showErrorToast(
                    context,
                    title: 'خطا',
                    description: state.errorMessage!,
                  );
                  context.read<UsersCubit>().clearMessages();
                }
              }
            },
            builder: (context, state) {
              if (state is UsersInitial || state is UsersLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state is UsersLoaded) {
                if (state.users.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Lottie.asset('assets/lotties/empty_state.json'),
                        const SizedBox(height: 16),
                        const Text('هیچ رکوردی یافت نشد.'),
                      ],
                    ),
                  );
                }
                return DataTable2(
                  columnSpacing: 12,
                  horizontalMargin: 12,
                  minWidth: 600,
                  sortColumnIndex: state.sortColumnIndex,
                  sortAscending: state.sortAscending,
                  columns: [
                    DataColumn2(
                      label: const Text('کاربر'),
                      size: ColumnSize.S,
                      onSort: (i, asc) => context.read<UsersCubit>().sort(i),
                    ),
                    const DataColumn2(
                      label: Text('دسترسی ها'),
                      size: ColumnSize.L,
                    ),
                    DataColumn2(
                      label: const Text('وضعیت'),
                      onSort: (i, asc) => context.read<UsersCubit>().sort(i),
                      size: ColumnSize.S,
                    ),
                    const DataColumn2(
                      label: Text('عملیات'),
                      size: ColumnSize.S,
                    ),
                  ],
                  rows: state.users.map((user) {
                    return DataRow(
                      cells: [
                        DataCell(Row(children: [Text(user.userName)])),
                        DataCell(
                          PermissionChips(permissions: user.permissions),
                        ),
                        DataCell(
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: user.isActive
                                  ? Theme.of(context).colorScheme.secondary
                                  : Theme.of(context).colorScheme.primary,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              user.isActive ? 'فعال' : 'غیرفعال',
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.onPrimary,
                              ),
                            ),
                          ),
                        ),
                        DataCell(
                          canManage
                              ? IconButton(
                                  icon: const Icon(Icons.edit_outlined),
                                  onPressed: () => _showUserSheet(user: user),
                                )
                              : const SizedBox(),
                        ),
                      ],
                    );
                  }).toList(),
                );
              }
              if (state is UsersError) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Lottie.asset('assets/lotties/alert.json'),
                      const SizedBox(height: 16),
                      Text(state.message, textAlign: TextAlign.center),
                    ],
                  ),
                );
              }
              return const SizedBox.shrink(); // Should not be reached
            },
          ),
        ),
      ),
    );
  }
}
