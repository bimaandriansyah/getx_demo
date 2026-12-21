import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../widgets/state_views.dart';
import '../controllers/product_controller.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Sudah dibuat oleh ProductBinding, tinggal diambil.
    final c = Get.find<ProductController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Produk dari API')),
      // Satu Obx, empat tampilan. Urutan dicek dari atas.
      body: Obx(() {
        if (c.isLoading.value) {
          return const Loader();
        }
        if (c.error.value != null) {
          return ErrorView(c.error.value!, onRetry: c.load);
        }
        if (c.products.isEmpty) {
          return const EmptyView();
        }
        return ProductList(c.products);
      }),
    );
  }
}
