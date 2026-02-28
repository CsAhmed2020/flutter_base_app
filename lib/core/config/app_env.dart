enum Flavor { dev, prod }

class AppEnv {
  final Flavor flavor;
  final String baseUrl;
  final bool enableLogs;

  static late AppEnv instance;

  AppEnv._internal({
    required this.flavor,
    required this.baseUrl,
    required this.enableLogs,
  });

  /// Public initializer
  static void init({
    required Flavor flavor,
    required String baseUrl,
    required bool enableLogs,
  }) {
    if (_initialized) return;
    instance = AppEnv._internal(
      flavor: flavor,
      baseUrl: baseUrl,
      enableLogs: enableLogs,
    );
    _initialized = true;
  }

  static bool _initialized = false;
}