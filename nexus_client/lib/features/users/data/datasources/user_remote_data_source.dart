import 'package:dio/dio.dart';
import 'package:nexus/core/error/exceptions.dart';
import 'package:nexus/features/users/data/models/user_model.dart';

abstract class UserRemoteDataSource {
  Future<List<UserModel>> getUsers();
  Future<void> createUser(UserModel user);
  Future<void> updateUser(UserModel user);
  Future<List<String>> getAllPermissions();
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final Dio dio;

  UserRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<UserModel>> getUsers() async {
    try {
      final response = await dio.get('/users');
      return (response.data as List)
          .map((user) => UserModel.fromJson(user))
          .toList();
    } on DioException catch (e) {
      if (e.error is ServerException) {
        throw e.error as ServerException;
      }
      throw ServerException(
        message: 'خطایی رخ داده است. لطفاً دوباره تلاش کنید',
      );
    }
  }

  @override
  Future<void> createUser(UserModel user) async {
    try {
      await dio.post('/users', data: user.toJsonForCreate());
    } on DioException catch (e) {
      if (e.error is ServerException) {
        throw e.error as ServerException;
      }
      throw ServerException(
        message: 'خطایی رخ داده است. لطفاً دوباره تلاش کنید',
      );
    }
  }

  @override
  Future<void> updateUser(UserModel user) async {
    try {
      await dio.put('/users/${user.id}', data: user.toJsonForUpdate());
    } on DioException catch (e) {
      if (e.error is ServerException) {
        throw e.error as ServerException;
      }
      throw ServerException(
        message: 'خطایی رخ داده است. لطفاً دوباره تلاش کنید',
      );
    }
  }

  @override
  Future<List<String>> getAllPermissions() async {
    try {
      final response = await dio.get('/users/permissions');
      return List<String>.from(response.data);
    } on DioException catch (e) {
      if (e.error is ServerException) {
        throw e.error as ServerException;
      }
      throw ServerException(
        message: 'خطایی رخ داده است. لطفاً دوباره تلاش کنید',
      );
    }
  }
}
