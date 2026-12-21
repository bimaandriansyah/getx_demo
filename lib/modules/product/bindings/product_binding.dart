import 'package:get/get.dart';

import '../controllers/product_controller.dart';

// Daftar controller untuk halaman produk. Dipasang di route (routes.dart):
// dibuat saat halaman dibuka, dibersihkan saat halaman ditutup.
// ApiService tidak didaftarkan di sini karena ia GetxService di main.dart.
class ProductBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProductController());
  }
}
