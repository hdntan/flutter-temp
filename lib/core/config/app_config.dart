enum Flavor { dev, staging, prod }

class AppConfig {
  static late Flavor flavor;

  static void init(Flavor f) => flavor = f;

  static String get apiBaseUrl => switch (flavor) {
    Flavor.dev => 'https://api.dev.example.com',
    Flavor.staging => 'https://api.staging.example.com',
    Flavor.prod => 'https://api.example.com',
  };

  static String get appName => switch (flavor) {
    Flavor.dev => 'AppName Dev',
    Flavor.staging => 'AppName Staging',
    Flavor.prod => 'AppName',
  };

  // dev uses mock by default; override: --dart-define=USE_MOCK=false
  static bool get useMock =>
      flavor == Flavor.dev &&
      const String.fromEnvironment('USE_MOCK', defaultValue: 'true') == 'true';
}
