import 'package:intl/intl.dart';

final NumberFormat _rupiahFormatter = NumberFormat.currency(
  locale: 'id_ID',
  symbol: 'Rp ',
  decimalDigits: 0,
);

/// Memformat angka integer ke format mata uang Rupiah (contoh: `Rp 10.000.000`).
String formatRupiah(int amount) => _rupiahFormatter.format(amount);
