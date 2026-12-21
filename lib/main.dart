import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'config/app_config.dart';
import 'routes/routes.dart';
import 'services/api_service.dart';
import 'themes/app_theme.dart';

// `flutter run` tanpa -t memakai server dev.
void main() => runDemo(flavor: Flavor.dev, baseUrl: 'https://dummyjson.com');

void runDemo({required Flavor flavor, required String baseUrl}) {
  AppConfig.init(flavor: flavor, baseUrl: baseUrl);
  // GetxService: didaftarkan sekali, hidup selama aplikasi berjalan.
  // Diambil di controller mana pun dengan Get.find<ApiService>().
  Get.put(ApiService());
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Demo GetX',
      debugShowCheckedModeBanner: AppConfig.isDev,
      theme: AppTheme.light,
      initialRoute: Routes.home,
      getPages: Routes.pages,
    );
  }
}
