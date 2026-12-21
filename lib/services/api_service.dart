import 'package:dio/dio.dart';
import 'package:get/get.dart';

import '../config/app_config.dart';
import '../modules/product/models/product.dart';

// Satu tempat untuk semua pemanggilan API, memakai Dio.
// Contoh lengkap: GET (list, detail, query), POST, PUT, PATCH, dan DELETE.
//
// GetxService, bukan GetxController: controller ikut dihapus saat halamannya
// ditutup, sedangkan service tetap hidup selama aplikasi berjalan.
// Cocok untuk hal yang dipakai banyak halaman: API, penyimpanan, login.
//
// Catatan: dummyjson.com hanya mensimulasikan POST, PUT, PATCH, dan DELETE.
// Responsnya benar, tapi datanya tidak benar-benar tersimpan di server.
class ApiService extends GetxService {
  // `dio` bisa diisi dari luar, misalnya Dio palsu saat testing.
  ApiService({Dio? dio}) : _injected = dio;

  final Dio? _injected;

  // Token login. Di proyek sungguhan biasanya dibaca dari penyimpanan lokal.
  String? token;

  // Dio baru dibuat saat pertama kali dipakai (late), setelah AppConfig diisi.
  late final Dio _dio = (_injected ?? _createDio())
    // Interceptor: dijalankan untuk SETIAP request, jadi header token
    // cukup ditulis sekali di sini, tidak di setiap fungsi.
    ..interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          if (token != null) options.headers['Authorization'] = 'Bearer $token';
          handler.next(options);
        },
      ),
    );

  Dio _createDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: AppConfig.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {'Accept': 'application/json'},
      ),
    );

    // Cetak request ke console, hanya di versi dev.
    if (AppConfig.isDev) {
      dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: false));
    }
    return dio;
  }

  // GET: ambil daftar. Dipakai di halaman produk.
  // GET /products?limit=20&select=title,price,thumbnail
  Future<List<Product>> fetch() async {
    final res = await _dio.get(
      '/products',
      queryParameters: {'limit': 20, 'select': 'title,price,thumbnail'},
    );
    return _toList(res.data['products']);
  }

  // GET dengan path parameter: ambil satu produk.
  // GET /products/1
  Future<Product> getProduct(int id) async {
    final res = await _dio.get('/products/$id');
    return Product.fromJson(res.data);
  }

  // GET dengan query parameter: cari produk.
  // GET /products/search?q=phone
  Future<List<Product>> search(String keyword) async {
    final res = await _dio.get('/products/search', queryParameters: {'q': keyword});
    return _toList(res.data['products']);
  }

  // POST: tambah data baru. Body dikirim sebagai JSON.
  // POST /products/add  {"title": "...", "price": 25}
  Future<Product> addProduct(Product product) async {
    final res = await _dio.post('/products/add', data: product.toJson());
    return Product.fromJson(res.data);
  }

  // PUT: ganti seluruh data produk.
  // PUT /products/1  {"title": "...", "price": 30}
  Future<Product> updateProduct(Product product) async {
    final res = await _dio.put('/products/${product.id}', data: product.toJson());
    return Product.fromJson(res.data);
  }

  // PATCH: ubah sebagian data saja, misalnya harga.
  // PATCH /products/1  {"price": 99}
  Future<Product> updatePrice(int id, num price) async {
    final res = await _dio.patch('/products/$id', data: {'price': price});
    return Product.fromJson(res.data);
  }

  // DELETE: hapus data.
  // DELETE /products/1
  Future<bool> deleteProduct(int id) async {
    final res = await _dio.delete('/products/$id');
    return res.data['isDeleted'] == true;
  }

  List<Product> _toList(dynamic data) => (data as List)
      .map((e) => Product.fromJson(e as Map<String, dynamic>))
      .toList();

  // Ubah error Dio menjadi pesan yang mudah dipahami pengguna.
  // Pakai di controller: catch (e) { error.value = ApiService.messageOf(e); }
  static String messageOf(Object error) {
    if (error is! DioException) return 'Terjadi kesalahan';
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'Koneksi lambat, coba lagi';
      case DioExceptionType.connectionError:
        return 'Tidak ada koneksi internet';
      case DioExceptionType.badResponse:
        return switch (error.response?.statusCode) {
          401 => 'Sesi habis, silakan login lagi',
          404 => 'Data tidak ditemukan',
          int code when code >= 500 => 'Server sedang bermasalah',
          _ => 'Permintaan gagal',
        };
      default:
        return 'Terjadi kesalahan';
    }
  }
}
