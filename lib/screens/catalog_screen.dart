import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/item.dart';
import '../providers/cart_provider.dart';
import '../utils/rupiah.dart';

class CatalogScreen extends ConsumerWidget {
  const CatalogScreen({super.key});

  static const List<Item> catalog = [
    Item(name: 'Laptop', price: 10000000),
    Item(name: 'Mouse', price: 200000),
    Item(name: 'Keyboard', price: 500000),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // ref.watch: widget dibangun ulang saat keranjang berubah (untuk badge).
    final count = ref.watch(cartProvider).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog Barang'),
        actions: [
          IconButton(
            onPressed: () => Navigator.pushNamed(context, '/cart'),
            icon: Badge(
              isLabelVisible: count > 0,
              label: Text('$count'),
              child: const Icon(Icons.shopping_cart),
            ),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: catalog.length,
        itemBuilder: (context, index) {
          final item = catalog[index];
          return ListTile(
            title: Text(item.name),
            subtitle: Text(rupiah.format(item.price)),
            trailing: IconButton(
              icon: const Icon(Icons.add),
              onPressed: () {
                // ref.read: hanya memanggil fungsi, tanpa mendengarkan.
                ref.read(cartProvider.notifier).addItem(item);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${item.name} ditambahkan!')),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
