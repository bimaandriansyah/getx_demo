import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/routes.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Demo GetX')),
        body: ListView(
          children: [
            ListTile(
              leading: const Icon(Icons.add_circle_outline),
              title: const Text('Counter + GetX'),
              onTap: () => Get.toNamed(Routes.counter),
            ),
            ListTile(
              leading: const Icon(Icons.cloud_download_outlined),
              title: const Text('Produk dari API'),
              onTap: () => Get.toNamed(Routes.product),
            ),
          ],
        ),
      );
}
