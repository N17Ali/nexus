import 'package:equatable/equatable.dart';
import 'package:nexus/features/users/domain/entities/user.dart';

abstract class UsersState extends Equatable {
  const UsersState();
  @override
  List<Object?> get props => [];
}

class UsersInitial extends UsersState {}

class UsersLoading extends UsersState {}

class UsersLoaded extends UsersState {
  final List<User> users;
  final List<String> allPermissions;
  final int? sortColumnIndex;
  final bool sortAscending;
  final String? successMessage;
  final String? errorMessage;

  const UsersLoaded({
    required this.users,
    this.allPermissions = const [],
    this.sortColumnIndex,
    this.sortAscending = true,
    this.successMessage,
    this.errorMessage,
  });

  /// Creates a copy of the current state with updated values.
  UsersLoaded copyWith({
    List<User>? users,
    List<String>? allPermissions,
    int? sortColumnIndex,
    bool? sortAscending,
    String? successMessage,
    String? errorMessage,
  }) {
    return UsersLoaded(
      users: users ?? this.users,
      allPermissions: allPermissions ?? this.allPermissions,
      sortColumnIndex: sortColumnIndex ?? this.sortColumnIndex,
      sortAscending: sortAscending ?? this.sortAscending,
      successMessage: successMessage,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    users,
    allPermissions,
    sortColumnIndex,
    sortAscending,
    successMessage,
    errorMessage,
  ];
}

/// This state represents a critical failure, usually during the initial data fetch.
class UsersError extends UsersState {
  final String message;
  const UsersError({required this.message});

  @override
  List<Object> get props => [message];
}
