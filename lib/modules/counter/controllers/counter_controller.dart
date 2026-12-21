import 'package:get/get.dart';

// Langkah 2: state dan logika pindah ke controller, terpisah dari UI.
class CounterController extends GetxController {
  final count = 0.obs; // RxInt
  void increment() => count.value++;
}
