import 'package:zapcontrol/models/producto.dart';
import 'package:zapcontrol/models/color_producto.dart';
import 'package:zapcontrol/models/color_catalogo.dart';
import 'package:zapcontrol/models/variante.dart';

class DetalleApartadoNuevo {
  final Producto producto;
  final ColorProducto colorProducto;
  final ColorCatalogo color;
  final Variante variante;

  int cantidad;

  DetalleApartadoNuevo({
    required this.producto,
    required this.colorProducto,
    required this.color,
    required this.variante,
    required this.cantidad,
  });

  // Importe del producto según su precio y cantidad.
  double get importe => (producto.precio * cantidad).toDouble();

  // Identificador real de la variante en SQL Server.
  int get idVariante => variante.idVariante ?? 0;

  // Preparar información para enviar al backend.
  Map<String, dynamic> toJson() {
    final id = variante.idVariante;

    if (id == null || id <= 0) {
      throw Exception(
        'No se puede registrar el producto: falta un idVariante válido.',
      );
    }

    if (cantidad <= 0) {
      throw Exception(
        'La cantidad del producto debe ser mayor que cero.',
      );
    }

    return {
      'idVariante': id,
      'cantidad': cantidad,
    };
  }
}