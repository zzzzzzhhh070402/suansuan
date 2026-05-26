import '../entities/user.dart';

abstract class AuthRepository {
  Future<User> loginByPassword(String phone, String password);
  Future<User> loginBySms(String phone, String code);
  Future<User> register(String phone, String code, String password);
  Future<void> sendSmsCode(String phone);
  Future<User?> getCurrentUser();
  Future<void> logout();
  Future<void> forgotPassword(String phone, String code, String newPassword);
}
