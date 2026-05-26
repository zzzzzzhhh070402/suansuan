import 'package:dio/dio.dart';
import '../../core/constants/api_endpoints.dart';
import 'token_storage.dart';
import '../../features/auth/domain/entities/user.dart';

class AuthService {
  final Dio _dio;
  final TokenStorage _tokenStorage;
  User? _currentUser;

  AuthService(this._dio, this._tokenStorage);

  User? get currentUser => _currentUser;

  Future<User> loginByPassword(String phone, String password) async {
    final response = await _dio.post(
      ApiEndpoints.login,
      data: {'phone': phone, 'password': password},
    );
    final data = response.data['data'];
    final access = data['accessToken'] as String;
    final refresh = data['refreshToken'] as String;
    await _tokenStorage.saveTokens(access: access, refresh: refresh);
    _currentUser = User.fromJson(data['user']);
    return _currentUser!;
  }

  Future<User> loginBySms(String phone, String code) async {
    final response = await _dio.post(
      ApiEndpoints.login,
      data: {'phone': phone, 'smsCode': code, 'type': 'sms'},
    );
    final data = response.data['data'];
    final access = data['accessToken'] as String;
    final refresh = data['refreshToken'] as String;
    await _tokenStorage.saveTokens(access: access, refresh: refresh);
    _currentUser = User.fromJson(data['user']);
    return _currentUser!;
  }

  Future<User> register(String phone, String code, String password) async {
    final response = await _dio.post(
      ApiEndpoints.register,
      data: {'phone': phone, 'smsCode': code, 'password': password},
    );
    final data = response.data['data'];
    final access = data['accessToken'] as String;
    final refresh = data['refreshToken'] as String;
    await _tokenStorage.saveTokens(access: access, refresh: refresh);
    _currentUser = User.fromJson(data['user']);
    return _currentUser!;
  }

  Future<void> sendSmsCode(String phone) async {
    await _dio.post(ApiEndpoints.sendSmsCode, data: {'phone': phone});
  }

  Future<User> getCurrentUser() async {
    final response = await _dio.get(ApiEndpoints.currentUser);
    _currentUser = User.fromJson(response.data['data']);
    return _currentUser!;
  }

  Future<void> logout() async {
    await _tokenStorage.clearAll();
    _currentUser = null;
  }

  Future<void> forgotPassword(String phone, String code, String newPassword) async {
    await _dio.post(ApiEndpoints.forgotPassword, data: {
      'phone': phone,
      'smsCode': code,
      'newPassword': newPassword,
    });
  }
}
