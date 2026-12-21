import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:getx_demo/modules/product/models/product.dart';
import 'package:getx_demo/modules/product/controllers/product_controller.dart';
import 'package:getx_demo/services/api_service.dart';

class FakeApi extends ApiService {
  FakeApi(this.result);
  final Future<List<Product>> Function() result;
  @override
  Future<List<Product>> fetch() => result();
}

Future<ProductController> load(Future<List<Product>> Function() result) async {
  Get.put<ApiService>(FakeApi(result));
  final c = ProductController();
  await c.load();
  return c;
}

void main() {
  tearDown(Get.reset);
  const p = Product(title: 'Phone', price: 10, thumbnail: '');

  test('data berhasil dimuat', () async {
    final c = await load(() async => [p]);
    expect(c.products, [p]);
    expect(c.error.value, isNull);
    expect(c.isLoading.value, isFalse);
  });

  test('API gagal mengisi error', () async {
    final c = await load(() async => throw DioException.connectionError(
          requestOptions: RequestOptions(path: '/products'),
          reason: 'offline',
        ));
    expect(c.error.value, 'Tidak ada koneksi internet');
    expect(c.products, isEmpty);
    expect(c.isLoading.value, isFalse);
  });

  test('data kosong', () async {
    final c = await load(() async => []);
    expect(c.products, isEmpty);
    expect(c.error.value, isNull);
  });
}
