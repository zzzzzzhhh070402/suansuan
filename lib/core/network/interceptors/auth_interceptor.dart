import 'package:dio/dio.dart';

class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required this.tokenProvider,
    required this.refreshTokenProvider,
    required this.onTokenRefreshed,
    required this.onAuthExpired,
  });

  final Future<String?> Function() tokenProvider;
  final Future<String?> Function() refreshTokenProvider;
  final Future<void> Function(String access, String refresh) onTokenRefreshed;
  final Future<void> Function() onAuthExpired;

  bool _isRefreshing = false;

  @override
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    final token = await tokenProvider();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      if (_isRefreshing) {
        handler.next(err);
        return;
      }
      _isRefreshing = true;
      try {
        final refreshToken = await refreshTokenProvider();
        if (refreshToken == null) {
          await onAuthExpired();
          handler.next(err);
          return;
        }

        final response = await Dio(BaseOptions(
          baseUrl: err.requestOptions.baseUrl,
        )).post('/auth/refresh', data: {'refreshToken': refreshToken});

        final newAccess = response.data['data']['accessToken'] as String;
        final newRefresh = response.data['data']['refreshToken'] as String;

        await onTokenRefreshed(newAccess, newRefresh);

        // Retry the original request with the new token
        final opts = err.requestOptions;
        opts.headers['Authorization'] = 'Bearer $newAccess';
        final retryResponse = await Dio().fetch(opts);
        handler.resolve(retryResponse);
        _isRefreshing = false;
        return;
      } catch (e) {
        _isRefreshing = false;
        await onAuthExpired();
        handler.next(err);
        return;
      }
    }
    handler.next(err);
  }
}
