import 'package:flutter/foundation.dart';

import '../models/item.dart';

/// Mengelola state daftar belanja dan perhitungan total harga keranjang.
class CartProvider extends ChangeNotifier {
  final List<Item> _items = [];

  /// Daftar item yang saat ini berada di keranjang (read-only).
  List<Item> get items => List.unmodifiable(_items);

  /// Total harga seluruh item di keranjang.
  int get totalPrice => _items.fold(0, (sum, item) => sum + item.price);

  /// Menambahkan satu [item] ke keranjang.
  void addItem(Item item) {
    _items.add(item);
    notifyListeners();
  }

  /// Menghapus satu [item] dari keranjang.
  void removeItem(Item item) {
    _items.remove(item);
    notifyListeners();
  }

  /// Mengosongkan seluruh item di keranjang.
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
