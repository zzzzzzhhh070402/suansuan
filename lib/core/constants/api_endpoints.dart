abstract class ApiEndpoints {
  // Auth
  static const login = '/auth/login';
  static const register = '/auth/register';
  static const refreshToken = '/auth/refresh';
  static const currentUser = '/auth/me';
  static const forgotPassword = '/auth/forgot-password';
  static const sendSmsCode = '/auth/sms/send';
  static const verifySmsCode = '/auth/sms/verify';

  // Bazi
  static const baziChart = '/bazi/chart';
  static String baziReport(String id) => '/bazi/report/$id';

  // Ziwei
  static const ziweiChart = '/ziwei/chart';
  static String ziweiReport(String id) => '/ziwei/report/$id';

  // Divination
  static const liuyaoDivination = '/divination/liuyao';
  static const plumBlossomDivination = '/divination/plum';
  static const qimenDivination = '/divination/qimen';

  // Tarot
  static const tarotDeck = '/tarot/deck';
  static const tarotReading = '/tarot/reading';

  // History
  static const history = '/history';
  static String historyItem(String id) => '/history/$id';
}
