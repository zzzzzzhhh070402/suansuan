import 'package:dio/dio.dart';
import '../api_exception.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.connectionError:
        handler.next(DioException(
          requestOptions: err.requestOptions,
          error: const NetworkException(),
          type: err.type,
        ));
        return;
      case DioExceptionType.badResponse:
        final statusCode = err.response?.statusCode ?? 0;
        final data = err.response?.data;
        final message = data is Map ? data['message'] as String? : null;

        if (statusCode == 401) {
          // Will be handled by AuthInterceptor
          handler.next(err);
          return;
        }
        if (statusCode == 402) {
          handler.next(DioException(
            requestOptions: err.requestOptions,
            error: const PaymentRequiredException(),
            type: err.type,
          ));
          return;
        }
        if (statusCode >= 500) {
          handler.next(DioException(
            requestOptions: err.requestOptions,
            error: ServerException(statusCode, message ?? '服务器繁忙，请稍后再试'),
            type: err.type,
          ));
          return;
        }
        handler.next(DioException(
          requestOptions: err.requestOptions,
          error: ServerException(statusCode, message ?? '请求失败'),
          type: err.type,
        ));
        return;
      default:
        handler.next(err);
    }
  }
}
