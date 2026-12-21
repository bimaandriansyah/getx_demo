// ignore_for_file: avoid_print
// Contoh memakai semua method ApiService ke server sungguhan.
// Jalankan: dart run tool/coba_api.dart
import 'package:getx_demo/config/app_config.dart';
import 'package:getx_demo/modules/product/models/product.dart';
import 'package:getx_demo/services/api_service.dart';

Future<void> main() async {
  AppConfig.init(flavor: Flavor.prod, baseUrl: 'https://dummyjson.com');
  final api = ApiService();

  final list = await api.fetch();
  print('GET    daftar  : ${list.length} produk, pertama "${list.first.title}"');

  final one = await api.getProduct(1);
  print('GET    detail  : #${one.id} ${one.title}');

  final found = await api.search('phone');
  print('GET    cari    : ${found.length} hasil untuk "phone"');

  final added = await api.addProduct(const Product(title: 'Kopi Ketapang', price: 25));
  print('POST   tambah  : #${added.id} ${added.title}');

  final replaced = await api.updateProduct(const Product(id: 1, title: 'Nama baru', price: 30));
  print('PUT    ganti   : #${replaced.id} ${replaced.title}, ${replaced.price}');

  final patched = await api.updatePrice(1, 99);
  print('PATCH  harga   : #${patched.id} sekarang ${patched.price}');

  final deleted = await api.deleteProduct(1);
  print('DELETE hapus   : $deleted');

  try {
    await api.getProduct(99999);
  } catch (e) {
    print('Error  404     : ${ApiService.messageOf(e)}');
  }
}
