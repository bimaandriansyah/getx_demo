import 'config/app_config.dart';
import 'main.dart';

// flutter run -t lib/main_prod.dart
// Di proyek sungguhan, alamat ini adalah server production.
void main() => runDemo(flavor: Flavor.prod, baseUrl: 'https://dummyjson.com');
