import 'package:get/get.dart';

import '../models/product.dart';
import '../../../services/api_service.dart';

// Langkah 3: satu controller, tiga keadaan (loading, error, data).
class ProductController extends GetxController {
  final api = Get.find<ApiService>();
  final products = <Product>[].obs;
  final isLoading = false.obs;
  final error = RxnString();

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    isLoading.value = true;
    error.value = null;
    try {
      products.assignAll(await api.fetch());
    } catch (e) {
      error.value = ApiService.messageOf(e);
    }
    isLoading.value = false;
  }
}
