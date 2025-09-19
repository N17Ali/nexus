import 'package:dio/dio.dart';
import 'package:nexus/core/config/dependency_injection.dart';
import 'package:nexus/features/auth/domain/repositories/auth_repository.dart';

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (options.path == '/auth/login') {
      return super.onRequest(options, handler);
    }

    final authRepository = getIt<AuthRepository>();
    final token = await authRepository.getToken();

    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    super.onRequest(options, handler);
  }
}
