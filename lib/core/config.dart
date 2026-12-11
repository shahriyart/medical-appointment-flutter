abstract final class AppConfig {
  /// قابل تغییر با `--dart-define=API_BASE_URL=...`
  static const apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://api.talaei.net/api',
  );
}
