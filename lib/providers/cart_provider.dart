import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/item.dart';

/// State-nya adalah daftar Item. State bersifat immutable: setiap perubahan
/// membuat list baru, lalu Riverpod memberi tahu widget yang mendengarkan.
class CartNotifier extends Notifier<List<Item>> {
  @override
  List<Item> build() => const [];

  void addItem(Item item) {
    state = [...state, item];
  }

  void removeItem(Item item) {
    final index = state.indexOf(item);
    if (index < 0) return;
    state = [...state]..removeAt(index);
  }

  void clearCart() {
    state = const [];
  }
}

final cartProvider =
    NotifierProvider<CartNotifier, List<Item>>(CartNotifier.new);

/// Provider turunan: total harga dihitung otomatis dari isi keranjang.
final cartTotalProvider = Provider<int>((ref) {
  final items = ref.watch(cartProvider);
  return items.fold(0, (sum, item) => sum + item.price);
});
