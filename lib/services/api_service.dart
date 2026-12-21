import 'package:dio/dio.dart';

import '../config/app_config.dart';
import '../modules/product/models/product.dart';

// Satu tempat untuk memanggil API. Alamat server diambil dari AppConfig.
// Dio baru dibuat saat pertama kali dipakai (late), setelah AppConfig diisi.
class ApiService {
  late final _dio = Dio(
    BaseOptions(
      baseUrl: AppConfig.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  Future<List<Product>> fetch() async {
    // Dio otomatis mengubah JSON jadi Map, dan melempar error kalau status bukan 2xx.
    final res = await _dio.get(
      '/products',
      queryParameters: {'limit': 20, 'select': 'title,price,thumbnail'},
    );
    final list = res.data['products'] as List;
    return list.map((e) => Product.fromJson(e as Map<String, dynamic>)).toList();
  }
}
