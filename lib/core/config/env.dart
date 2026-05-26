abstract class Env {
  static const dev = 'dev';
  static const staging = 'staging';
  static const prod = 'prod';

  static const current = String.fromEnvironment('ENV', defaultValue: dev);

  static bool get isDev => current == dev;
  static bool get isProd => current == prod;
}
