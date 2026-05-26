abstract class AppConfig {
  // Calculation backend (排盘引擎)
  static const calcApiBaseUrl = String.fromEnvironment(
    'CALC_API_BASE_URL',
    defaultValue: '',
  );

  // DeepSeek AI (解读)
  static const deepseekApiKey = String.fromEnvironment(
    'DEEPSEEK_API_KEY',
    defaultValue: 'sk-ab9ee27cd0294f3ab98e853fb4706db1',
  );
  static const deepseekBaseUrl = 'https://api.deepseek.com';
  static const deepseekModel = 'deepseek-chat';

  static const appName = '命理阁';
  static const appVersion = '1.0.0';
  static const appDescription = '传统命理学AI辅助解读工具';
}
