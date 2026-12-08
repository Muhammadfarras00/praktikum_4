import 'package:intl/intl.dart';

/// Format Rupiah: 10000000 -> "Rp 10.000.000"
final NumberFormat rupiah = NumberFormat.currency(
  locale: 'id_ID',
  symbol: 'Rp ',
  decimalDigits: 0,
);
