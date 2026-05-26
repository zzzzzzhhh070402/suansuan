sealed class AppException implements Exception {
  final String message;
  const AppException(this.message);

  @override
  String toString() => message;
}

class NetworkException extends AppException {
  const NetworkException([super.message = '网络连接失败，请检查网络']);
}

class AuthException extends AppException {
  const AuthException([super.message = '登录过期，请重新登录']);
}

class ServerException extends AppException {
  final int code;
  const ServerException(this.code, [super.message = '服务器繁忙，请稍后再试']);
}

class ValidationException extends AppException {
  final Map<String, String> errors;
  const ValidationException(this.errors, [super.message = '请检查输入信息']);
}

class PaymentRequiredException extends AppException {
  const PaymentRequiredException([super.message = '该内容需要会员才能查看']);
}
