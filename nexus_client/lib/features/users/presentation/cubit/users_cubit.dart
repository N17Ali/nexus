import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nexus/features/users/domain/entities/user.dart';
import 'package:nexus/features/users/domain/usecases/create_user.dart';
import 'package:nexus/features/users/domain/usecases/get_all_permissions.dart';
import 'package:nexus/features/users/domain/usecases/get_users.dart';
import 'package:nexus/features/users/domain/usecases/update_user.dart';
import 'package:nexus/features/users/presentation/cubit/users_state.dart';

class UsersCubit extends Cubit<UsersState> {
  final GetUsers getUsers;
  final CreateUser createUser;
  final UpdateUser updateUser;
  final GetAllPermissions getAllPermissions;

  UsersCubit({
    required this.getUsers,
    required this.createUser,
    required this.updateUser,
    required this.getAllPermissions,
  }) : super(UsersInitial());

  /// Fetches the initial list of users and all available permissions.
  Future<void> fetchUsers() async {
    emit(UsersLoading());
    final usersResult = await getUsers();
    usersResult.fold((failure) => emit(UsersError(message: failure.message)), (
      users,
    ) async {
      final permissionsResult = await getAllPermissions();
      permissionsResult.fold(
        (failure) => emit(UsersError(message: failure.message)),
        (permissions) =>
            emit(UsersLoaded(users: users, allPermissions: permissions)),
      );
    });
  }

  /// Adds a new user and updates the state with a success or error message.
  Future<void> addUser(User user) async {
    if (state is! UsersLoaded) return;
    final currentState = state as UsersLoaded;

    final result = await createUser(user);

    result.fold(
      (failure) {
        emit(currentState.copyWith(errorMessage: failure.message));
      },
      (_) async {
        final usersResult = await getUsers();
        usersResult.fold(
          (fetchFailure) {
            emit(currentState.copyWith(errorMessage: fetchFailure.message));
          },
          (updatedUsers) {
            final sortedUsers = _sortUsers(
              updatedUsers,
              currentState.sortColumnIndex,
              currentState.sortAscending,
            );
            emit(
              currentState.copyWith(
                users: sortedUsers,
                successMessage: 'کاربر با موفقیت اضافه شد',
              ),
            );
          },
        );
      },
    );
  }

  /// Edits an existing user and updates the state with a success or error message.
  Future<void> editUser(User user) async {
    if (state is! UsersLoaded) return;
    final currentState = state as UsersLoaded;

    final result = await updateUser(user);

    result.fold(
      (failure) {
        emit(currentState.copyWith(errorMessage: failure.message));
      },
      (_) async {
        final usersResult = await getUsers();
        usersResult.fold(
          (fetchFailure) {
            emit(currentState.copyWith(errorMessage: fetchFailure.message));
          },
          (updatedUsers) {
            final sortedUsers = _sortUsers(
              updatedUsers,
              currentState.sortColumnIndex,
              currentState.sortAscending,
            );
            emit(
              currentState.copyWith(
                users: sortedUsers,
                successMessage: 'کاربر با موفقیت ویرایش شد',
              ),
            );
          },
        );
      },
    );
  }

  /// A private helper to apply sorting to a list of users.
  List<User> _sortUsers(List<User> users, int? columnIndex, bool ascending) {
    if (columnIndex == null) {
      return users;
    }
    final sortedList = List<User>.from(users);
    sortedList.sort((a, b) {
      int comparison;
      switch (columnIndex) {
        case 0:
          comparison = a.userName.compareTo(b.userName);
          break;
        case 2:
          comparison = a.isActive.toString().compareTo(b.isActive.toString());
          break;
        default:
          return 0;
      }
      return ascending ? comparison : -comparison;
    });
    return sortedList;
  }

  /// Sorts the user list based on a column index.
  void sort(int columnIndex) {
    if (state is! UsersLoaded) return;

    final currentState = state as UsersLoaded;
    bool newAscending = currentState.sortAscending;
    if (currentState.sortColumnIndex == columnIndex) {
      newAscending = !currentState.sortAscending;
    } else {
      newAscending = true;
    }

    final sortedUsers = _sortUsers(
      currentState.users,
      columnIndex,
      newAscending,
    );

    emit(
      currentState.copyWith(
        users: sortedUsers,
        sortColumnIndex: columnIndex,
        sortAscending: newAscending,
      ),
    );
  }

  /// Clears any success or error messages from the state.
  void clearMessages() {
    if (state is UsersLoaded) {
      final currentState = state as UsersLoaded;
      emit(currentState.copyWith(successMessage: null, errorMessage: null));
    }
  }

  void reset() {
    emit(UsersInitial());
  }
}
