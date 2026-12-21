import 'package:flutter/material.dart';

import '../helpers/currency_helper.dart';
import '../modules/product/models/product.dart';

class Loader extends StatelessWidget {
  const Loader({super.key});

  @override
  Widget build(BuildContext context) =>
      const Center(child: CircularProgressIndicator());
}

class ErrorView extends StatelessWidget {
  const ErrorView(this.message, {super.key, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off, size: 48),
            const SizedBox(height: 12),
            Text(message),
            const SizedBox(height: 12),
            FilledButton(onPressed: onRetry, child: const Text('Coba lagi')),
          ],
        ),
      );
}

class EmptyView extends StatelessWidget {
  const EmptyView({super.key});

  @override
  Widget build(BuildContext context) =>
      const Center(child: Text('Belum ada produk'));
}

class ProductList extends StatelessWidget {
  const ProductList(this.products, {super.key});

  final List<Product> products;

  @override
  Widget build(BuildContext context) => ListView.separated(
        itemCount: products.length,
        separatorBuilder: (_, _) => const Divider(height: 1),
        itemBuilder: (_, i) {
          final p = products[i];
          return ListTile(
            leading: Image.network(p.thumbnail, width: 56, height: 56,
                errorBuilder: (_, _, _) => const Icon(Icons.image)),
            title: Text(p.title),
            trailing: Text(CurrencyHelper.usd(p.price)),
          );
        },
      );
}
