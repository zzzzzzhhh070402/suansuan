import 'package:dio/dio.dart';
import '../../../core/constants/api_endpoints.dart';
import '../../domain/entities/user.dart';

class AuthRemoteDataSource {
  final Dio _dio;

  AuthRemoteDataSource(this._dio);

  Future<Map<String, dynamic>> _authRequest(Map<String, dynamic> data) async {
    final response = await _dio.post(ApiEndpoints.login, data: data);
    return response.data['data'] as Map<String, dynamic>;
  }

  Future<User> loginByPassword(String phone, String password) async {
    final data = await _authRequest({
      'phone': phone,
      'password': password,
    });
    return User.fromJson(data['user']);
  }

  Future<User> loginBySms(String phone, String code) async {
    final data = await _authRequest({
      'phone': phone,
      'smsCode': code,
      'type': 'sms',
    });
    return User.fromJson(data['user']);
  }

  Future<User> register(String phone, String code, String password) async {
    final response = await _dio.post(
      ApiEndpoints.register,
      data: {
        'phone': phone,
        'smsCode': code,
        'password': password,
      },
    );
    final data = response.data['data'];
    return User.fromJson(data['user']);
  }

  Future<void> sendSmsCode(String phone) async {
    await _dio.post(ApiEndpoints.sendSmsCode, data: {'phone': phone});
  }

  Future<User> getCurrentUser() async {
    final response = await _dio.get(ApiEndpoints.currentUser);
    return User.fromJson(response.data['data']);
  }

  Future<void> forgotPassword(
      String phone, String code, String newPassword) async {
    await _dio.post(ApiEndpoints.forgotPassword, data: {
      'phone': phone,
      'smsCode': code,
      'newPassword': newPassword,
    });
  }
}
