import 'package:dio/dio.dart';
import 'package:nexus/core/error/error_mapper.dart';
import 'package:nexus/core/error/exceptions.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    ServerException serverException;

    if (err.type == DioExceptionType.connectionError ||
        err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.sendTimeout ||
        err.type == DioExceptionType.receiveTimeout) {
      serverException = ServerException(
        message: 'خطا در ارتباط با سرور. لطفا اتصال اینترنت خود را بررسی کنید.',
      );
    } else if (err.response != null) {
      final responseData = err.response!.data;
      String? detail;

      if (responseData is Map<String, dynamic>) {
        detail = responseData['detail'] as String?;
      }

      if (detail != null) {
        serverException = ServerException(
          message: mapBackendErrorToPersian(detail),
        );
      } else {
        final statusCode = err.response?.statusCode;
        serverException = ServerException(
          message:
              'خطای غیرمنتظره از سرور. کد: $statusCode, پاسخ: $responseData',
        );
      }
    } else {
      serverException = ServerException(
        message: 'یک خطای ناشناخته در شبکه رخ داد. لطفا دوباره تلاش کنید.',
      );
    }

    final newError = DioException(
      requestOptions: err.requestOptions,
      error: serverException,
    );

    super.onError(newError, handler);
  }
}
