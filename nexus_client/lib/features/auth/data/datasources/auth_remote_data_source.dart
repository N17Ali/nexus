import 'package:dio/dio.dart';
import 'package:nexus/core/error/exceptions.dart';

abstract class AuthRemoteDataSource {
  Future<String> login(String username, String password);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSourceImpl({required this.dio});

  @override
  Future<String> login(String username, String password) async {
    try {
      final response = await dio.post(
        '/auth/login',
        data: {'userName': username, 'password': password},
      );

      if (response.statusCode == 200 && response.data['accessToken'] != null) {
        return response.data['accessToken'];
      } else {
        throw ServerException(
          message: 'خطایی رخ داده است. لطفاً دوباره تلاش کنید',
        );
      }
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
