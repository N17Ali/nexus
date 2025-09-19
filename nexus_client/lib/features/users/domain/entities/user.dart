import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String id;
  final String userName;
  final String? password;
  final List<String> permissions;
  final bool isActive;

  const User({
    required this.id,
    required this.userName,
    this.password,
    required this.permissions,
    required this.isActive,
  });

  @override
  List<Object?> get props => [id, userName, password, permissions, isActive];
}
