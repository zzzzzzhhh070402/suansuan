import 'package:dio/dio.dart';

class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    print('[HTTP] ${options.method} ${options.uri}');
    print('[HTTP] Headers: ${options.headers}');
    if (options.data != null) {
      print('[HTTP] Body: ${options.data}');
    }
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    print('[HTTP] Response ${response.statusCode}: ${response.data}');
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    print('[HTTP] Error: ${err.message}');
    handler.next(err);
  }
}
