import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:getx_demo/modules/product/models/product.dart';
import 'package:getx_demo/services/api_service.dart';

// Server palsu: mencatat request terakhir dan mengembalikan JSON yang kita tentukan.
class FakeServer implements HttpClientAdapter {
  FakeServer(this.status, this.body);
  final int status;
  final Object body;
  late RequestOptions request;

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? _, Future<void>? _) async {
    request = options;
    return ResponseBody.fromString(jsonEncode(body), status, headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    });
  }

  @override
  void close({bool force = false}) {}
}

(ApiService, FakeServer) api(Object body, {int status = 200}) {
  final server = FakeServer(status, body);
  final dio = Dio(BaseOptions(baseUrl: 'https://contoh.test'))..httpClientAdapter = server;
  return (ApiService(dio: dio), server);
}

const phone = {'id': 1, 'title': 'Phone', 'price': 10, 'thumbnail': 'x.png'};

void main() {
  test('GET daftar produk', () async {
    final (s, server) = api({'products': [phone]});
    final list = await s.fetch();
    expect(server.request.method, 'GET');
    expect(server.request.path, '/products');
    expect(server.request.queryParameters['limit'], 20);
    expect(list.single.title, 'Phone');
  });

  test('GET satu produk', () async {
    final (s, server) = api(phone);
    final p = await s.getProduct(1);
    expect(server.request.path, '/products/1');
    expect(p.id, 1);
  });

  test('GET dengan query', () async {
    final (s, server) = api({'products': [phone]});
    await s.search('phone');
    expect(server.request.path, '/products/search');
    expect(server.request.queryParameters['q'], 'phone');
  });

  test('POST tambah produk', () async {
    final (s, server) = api({'id': 195, 'title': 'Kopi', 'price': 25});
    final p = await s.addProduct(const Product(title: 'Kopi', price: 25));
    expect(server.request.method, 'POST');
    expect(server.request.path, '/products/add');
    expect(server.request.data, {'title': 'Kopi', 'price': 25});
    expect(p.id, 195);
    expect(p.thumbnail, '');
  });

  test('PUT ganti produk', () async {
    final (s, server) = api({...phone, 'title': 'Baru'});
    final p = await s.updateProduct(const Product(id: 1, title: 'Baru', price: 10));
    expect(server.request.method, 'PUT');
    expect(server.request.path, '/products/1');
    expect(p.title, 'Baru');
  });

  test('PATCH ubah harga', () async {
    final (s, server) = api({...phone, 'price': 99});
    final p = await s.updatePrice(1, 99);
    expect(server.request.method, 'PATCH');
    expect(server.request.data, {'price': 99});
    expect(p.price, 99);
  });

  test('DELETE hapus produk', () async {
    final (s, server) = api({...phone, 'isDeleted': true});
    expect(await s.deleteProduct(1), isTrue);
    expect(server.request.method, 'DELETE');
    expect(server.request.path, '/products/1');
  });

  test('token dikirim lewat header', () async {
    final (s, server) = api(phone);
    await s.getProduct(1);
    expect(server.request.headers['Authorization'], isNull);

    s.token = 'abc';
    await s.getProduct(1);
    expect(server.request.headers['Authorization'], 'Bearer abc');
  });

  test('404 jadi pesan yang mudah dipahami', () async {
    final (s, _) = api({'message': 'not found'}, status: 404);
    try {
      await s.getProduct(99999);
      fail('harusnya error');
    } catch (e) {
      expect(ApiService.messageOf(e), 'Data tidak ditemukan');
    }
  });
}
