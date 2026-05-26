import 'package:dio/dio.dart';
import '../../core/config/app_config.dart';
import '../../core/config/env.dart';
import 'interceptors/auth_interceptor.dart';
import 'interceptors/error_interceptor.dart';
import 'interceptors/logging_interceptor.dart';

Dio createDioClient({
  required Future<String?> Function() tokenProvider,
  required Future<String?> Function() refreshTokenProvider,
  required Future<void> Function(String access, String refresh) onTokenRefreshed,
  required Future<void> Function() onAuthExpired,
}) {
  final dio = Dio(BaseOptions(
    baseUrl: AppConfig.apiBaseUrl,
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 30),
    sendTimeout: const Duration(seconds: 15),
    headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    },
  ));

  dio.interceptors.addAll([
    AuthInterceptor(
      tokenProvider: tokenProvider,
      refreshTokenProvider: refreshTokenProvider,
      onTokenRefreshed: onTokenRefreshed,
      onAuthExpired: onAuthExpired,
    ),
    ErrorInterceptor(),
    if (!Env.isProd) LoggingInterceptor(),
  ]);

  return dio;
}
