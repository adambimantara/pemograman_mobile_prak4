import 'package:flutter/material.dart';

/// Mengembalikan ikon dan label kategori yang sesuai untuk nama produk.
({IconData icon, String category}) productMetadata(String name) {
  switch (name.toLowerCase()) {
    case 'laptop':
      return (icon: Icons.laptop_mac_rounded, category: 'Komputer & Laptop');
    case 'mouse':
      return (icon: Icons.mouse_rounded, category: 'Aksesoris');
    case 'keyboard':
      return (icon: Icons.keyboard_rounded, category: 'Periferal');
    default:
      return (icon: Icons.devices_other_rounded, category: 'Elektronik');
  }
}
