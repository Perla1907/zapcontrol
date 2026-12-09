import 'package:intl/intl.dart';

<<<<<<< HEAD
String formatearPrecio(num precio) {
=======
String formatearPrecio(int precio) {
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
  final formato = NumberFormat.currency(
    locale: 'es_MX',
    symbol: '\$',
    decimalDigits: 2,
  );

<<<<<<< HEAD
  return formato.format(precio);
=======
  return formato.format(precio / 100);
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
}