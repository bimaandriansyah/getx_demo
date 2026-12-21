enum Flavor { dev, prod }

// Diisi sekali di main_dev.dart atau main_prod.dart.
class AppConfig {
  static late final Flavor flavor;
  static late final String baseUrl;

  static void init({required Flavor flavor, required String baseUrl}) {
    AppConfig.flavor = flavor;
    AppConfig.baseUrl = baseUrl;
  }

  static bool get isDev => flavor == Flavor.dev;
}
