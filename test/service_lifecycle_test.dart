import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:getx_demo/services/api_service.dart';

class PageController extends GetxController {}

void main() {
  test('controller dihapus, service tetap hidup', () async {
    Get.put(ApiService());
    Get.put(PageController());

    // Seperti saat halaman ditutup: GetX menghapus yang tidak permanen.
    await Get.delete<PageController>();
    await Get.delete<ApiService>();

    expect(Get.isRegistered<PageController>(), isFalse);
    expect(Get.isRegistered<ApiService>(), isTrue);
  });
}
