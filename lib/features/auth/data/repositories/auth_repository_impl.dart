import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';
import '../../../../core/auth/token_storage.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remote;
  final TokenStorage _tokenStorage;

  AuthRepositoryImpl(this._remote, this._tokenStorage);

  String? _extractToken(Map<String, dynamic> data, String key) {
    // Tokens come from the auth response data alongside user
    return data['${key}Token'] as String? ?? data[key] as String?;
  }

  @override
  Future<User> loginByPassword(String phone, String password) async {
    final user = await _remote.loginByPassword(phone, password);
    return user;
  }

  @override
  Future<User> loginBySms(String phone, String code) async {
    final user = await _remote.loginBySms(phone, code);
    return user;
  }

  @override
  Future<User> register(String phone, String code, String password) async {
    final user = await _remote.register(phone, code, password);
    return user;
  }

  @override
  Future<void> sendSmsCode(String phone) => _remote.sendSmsCode(phone);

  @override
  Future<User?> getCurrentUser() async {
    try {
      return await _remote.getCurrentUser();
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> logout() => _tokenStorage.clearAll();

  @override
  Future<void> forgotPassword(
          String phone, String code, String newPassword) =>
      _remote.forgotPassword(phone, code, newPassword);
}
