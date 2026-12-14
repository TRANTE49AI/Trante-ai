class AppConfig {
  // Android emulator address. Replace with your deployed HTTPS backend URL
  // before installing on a physical phone.
  static const String apiBaseUrl = String.fromEnvironment(
    'TRANTE_API_URL',
    defaultValue: 'http://10.0.2.2:8080',
  );
}
