import 'package:nexus/features/users/domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.id,
    required super.userName,
    super.password,
    required super.permissions,
    required super.isActive,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      userName: json['userName'],
      permissions: List<String>.from(json['permissions']),
      isActive: json['isActive'],
    );
  }

  Map<String, dynamic> toJsonForCreate() {
    return {
      'userName': userName,
      'password': password,
      'permissions': permissions,
    };
  }

  Map<String, dynamic> toJsonForUpdate() {
    return {
      'userName': userName,
      'password': password,
      'permissions': permissions,
      'isActive': isActive,
    };
  }
}
