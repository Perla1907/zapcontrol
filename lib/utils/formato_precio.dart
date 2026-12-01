import 'package:intl/intl.dart';

String formatearPrecio(int precio) {
  final formato = NumberFormat.currency(
    locale: 'es_MX',
    symbol: '\$',
    decimalDigits: 2,
  );

  return formato.format(precio / 100);
}