# Demo GetX: dari counter ke data API

Kode live demo untuk kuliah tamu Mobile Programming, Prodi Teknologi Informasi, Politeknik Negeri Ketapang.

Setiap langkah demo ada di branch tersendiri, jadi kalian bisa membandingkan perubahannya:

| Branch | Isi |
|---|---|
| `langkah-1-setstate` | Counter dengan `setState`. State dan logika ada di dalam widget. |
| `langkah-2-getx` | Counter yang sama, logika pindah ke `CounterController` (`.obs` + `Obx`). |
| `langkah-3-api` | Daftar produk dari API: loading, error, kosong, dan data. Juga route, config dev/prod, dan struktur folder lengkap. |

`main` sama dengan langkah 3.

## Menjalankan

```bash
git checkout langkah-1-setstate   # atau langkah-2-getx, langkah-3-api
flutter pub get
flutter run
```

Lihat perbedaan antar langkah:

```bash
git diff langkah-1-setstate langkah-2-getx
```

## Struktur (langkah 3)

Polanya sama dengan proyek VocaGame v2 di slide "Struktur folder yang rapi".

```
lib/
├── modules/                  // satu fitur, satu folder
│   ├── home/views/
│   ├── counter/
│   │   ├── controllers/      // CounterController
│   │   └── views/
│   └── product/
│       ├── bindings/         // ProductBinding: dipasang di route
│       ├── controllers/      // ProductController: loading, error, data
│       ├── models/           // Product
│       └── views/
├── services/api_service.dart // memanggil API dengan Dio
├── config/app_config.dart    // alamat server, dev atau prod
├── routes/routes.dart
├── helpers/currency_helper.dart
├── widgets/state_views.dart  // Loader, ErrorView, EmptyView, ProductList
├── themes/app_theme.dart
├── main.dart                 // App dan runDemo()
├── main_dev.dart
└── main_prod.dart
```

Jalankan versi dev atau prod:

```bash
flutter run -t lib/main_dev.dart
flutter run -t lib/main_prod.dart
```

Di demo ini keduanya memakai dummyjson.com. Di proyek sungguhan, prod mengarah ke server production.

## Contoh lengkap Dio (GET, POST, PUT, PATCH, DELETE)

`services/api_service.dart` berisi contoh semua method HTTP:

| Method | Fungsi | Endpoint |
|---|---|---|
| GET | `fetch()` | `/products?limit=20` |
| GET | `getProduct(id)` | `/products/1` |
| GET | `search(keyword)` | `/products/search?q=phone` |
| POST | `addProduct(product)` | `/products/add` |
| PUT | `updateProduct(product)` | `/products/1` |
| PATCH | `updatePrice(id, price)` | `/products/1` |
| DELETE | `deleteProduct(id)` | `/products/1` |

`ApiService` adalah `GetxService`, bukan `GetxController`. Controller ikut dihapus saat halamannya ditutup, sedangkan service tetap hidup selama aplikasi berjalan. Karena itu service cocok untuk hal yang dipakai banyak halaman, seperti API, penyimpanan, dan data login. Tes `test/service_lifecycle_test.dart` menunjukkan perbedaannya.

Ada juga interceptor untuk header token, `LogInterceptor` khusus dev, dan `ApiService.messageOf(e)` untuk mengubah error Dio menjadi pesan yang mudah dipahami.

Coba semuanya ke server sungguhan tanpa membuka aplikasi:

```bash
dart run tool/coba_api.dart
```

dummyjson hanya mensimulasikan POST, PUT, PATCH, dan DELETE: responsnya benar, tapi data tidak benar-benar tersimpan.

## Coba sendiri

- Matikan internet lalu buka halaman produk: `ErrorView` muncul. Nyalakan lagi, tekan **Coba lagi**.
- Ubah `'limit': 20` di `services/api_service.dart` menjadi `'limit': 0`: `EmptyView` muncul.
- Jalankan tes: `flutter test`.

Data produk dari [dummyjson.com](https://dummyjson.com), API contoh yang gratis dan tanpa API key.
