import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:state_management_demo/main.dart';
import 'package:state_management_demo/providers/cart_provider.dart';

void main() {
  testWidgets('Tambah barang lalu checkout mengosongkan keranjang',
      (tester) async {
    await tester.pumpWidget(ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: const MyApp(),
    ));

    await tester.tap(find.byIcon(Icons.add).first); // tambah Laptop
    await tester.pumpAndSettle(); // animasi SnackBar muncul
    await tester.pump(const Duration(seconds: 5)); // tunggu SnackBar hilang
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.shopping_cart));
    await tester.pumpAndSettle();

    expect(find.text('Laptop'), findsOneWidget);
    await tester.tap(find.text('Checkout'));
    await tester.pump();
    expect(find.text('Keranjang kosong'), findsOneWidget);
  });

  testWidgets('Hapus item dari keranjang menggunakan tombol delete',
      (tester) async {
    await tester.pumpWidget(ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: const MyApp(),
    ));

    await tester.tap(find.byIcon(Icons.add).first);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.shopping_cart));
    await tester.pumpAndSettle();

    expect(find.text('Laptop'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.delete));
    await tester.pumpAndSettle();

    expect(find.text('Keranjang kosong'), findsOneWidget);
    expect(find.text('Rp 0'), findsOneWidget);
  });

  testWidgets('Format harga Rupiah dan badge jumlah item berfungsi dengan benar',
      (tester) async {
    await tester.pumpWidget(ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: const MyApp(),
    ));

    expect(find.text('Rp 10.000.000'), findsOneWidget);
    expect(find.text('Rp 200.000'), findsOneWidget);
    expect(find.text('Rp 500.000'), findsOneWidget);

    final badgeBefore = tester.widget<Badge>(find.byType(Badge));
    expect(badgeBefore.isLabelVisible, isFalse);

    await tester.tap(find.byIcon(Icons.add).at(0)); // Laptop
    await tester.pump();
    await tester.tap(find.byIcon(Icons.add).at(1)); // Mouse
    await tester.pumpAndSettle();

    final badgeAfter = tester.widget<Badge>(find.byType(Badge));
    expect(badgeAfter.isLabelVisible, isTrue);
    expect(find.text('2'), findsOneWidget);

    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.shopping_cart));
    await tester.pumpAndSettle();

    expect(find.text('Rp 10.200.000'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.delete).last); // hapus Mouse
    await tester.pumpAndSettle();

    expect(find.text('Rp 10.000.000'), findsNWidgets(2));
  });
}
