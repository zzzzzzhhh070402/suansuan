import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../network/dio_client.dart';
import '../network/api_exception.dart';
import 'token_storage.dart';
import 'auth_service.dart';
import '../../features/auth/domain/entities/user.dart';

class AuthState {
  final User? user;
  final bool isLoading;
  final String? error;

  const AuthState({
    this.user,
    this.isLoading = false,
    this.error,
  });

  bool get isAuthenticated => user != null;

  AuthState copyWith({User? user, bool? isLoading, String? error}) =>
      AuthState(
        user: user ?? this.user,
        isLoading: isLoading ?? this.isLoading,
        error: error,
      );
}

class AuthProvider {
  final TokenStorage _tokenStorage;
  final AuthService _authService;
  final Dio _dio;

  AuthProvider()
      : _tokenStorage = const TokenStorage(FlutterSecureStorage()),
        _dio = Dio(),
        _authService = AuthService(_dio, const TokenStorage(FlutterSecureStorage())) {
    _dio.interceptors.addAll([]);
  }

  TokenStorage get tokenStorage => _tokenStorage;
  AuthService get authService => _authService;

  Future<User> login(String phone, {String? password, String? smsCode}) async {
    if (password != null) {
      return _authService.loginByPassword(phone, password);
    }
    if (smsCode != null) {
      return _authService.loginBySms(phone, smsCode);
    }
    throw const ValidationException({});
  }

  Future<User> register(String phone, String code, String password) =>
      _authService.register(phone, code, password);

  Future<void> sendSmsCode(String phone) => _authService.sendSmsCode(phone);

  Future<void> logout() => _authService.logout();

  Future<User?> checkAuth() async {
    final token = await _tokenStorage.getAccessToken();
    if (token == null) return null;
    try {
      return await _authService.getCurrentUser();
    } catch (_) {
      return null;
    }
  }

  Future<void> forgotPassword(
      String phone, String code, String newPassword) =>
      _authService.forgotPassword(phone, code, newPassword);
}
