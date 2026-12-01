import 'package:zapcontrol/models/color_producto.dart';
import 'package:zapcontrol/models/producto.dart';


class Venta {
  final Producto producto;
  final ColorProducto color;
  int cantidad;
  String talla;

  Venta({
    required this.producto,
    required this.color,
    required this.cantidad,
    required this.talla
  });
}