import 'package:get/get.dart';

import '../modules/counter/views/counter_page.dart';
import '../modules/home/views/home_page.dart';
import '../modules/product/bindings/product_binding.dart';
import '../modules/product/views/product_page.dart';

abstract class Routes {
  static const home = '/';
  static const counter = '/counter';
  static const product = '/product';

  static final pages = [
    GetPage(name: home, page: () => const HomePage()),
    GetPage(name: counter, page: () => const CounterPage()),
    GetPage(
      name: product,
      page: () => const ProductPage(),
      binding: ProductBinding(),
    ),
  ];
}
