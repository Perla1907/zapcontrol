
import 'color_producto.dart';

class Producto {
  final int idProducto;
  final String sku;
  final String marca;
  final String modelo;
  final int precio;
  final int idCategoria;
  final String categoria;
  final String estado;
  final int stockTotal;
  final List<ColorProducto> colores;

  // Constructor para productos existentes.
  Producto({
    required this.idProducto,
    required this.sku,
    required this.marca,
    required this.modelo,
    required this.precio,
    required this.idCategoria,
    required this.categoria,
    required this.estado,
    required this.stockTotal,
    required this.colores,
  });

  // Recibir los datos de un producto desde Flask.
  factory Producto.fromJson(Map<String, dynamic> json) {
    return Producto(
      idProducto: json['idProducto'],
      sku: json['sku'],
      marca: json['marca'],
      modelo: json['modelo'],
      precio: json['precio'],
      idCategoria: json['idCategoria'],
      categoria: json['categoria'],
      estado: json['estado'],
      stockTotal: json['stockTotal'],
      colores: (json['colores'] as List<dynamic>? ?? [])
          .map((item) => ColorProducto.fromJson(item))
          .toList(),
    );
  }

  // Constructor para registrar un producto nuevo.
  Producto.nuevo({
    required this.marca,
    required this.modelo,
    required this.precio,
    required this.idCategoria,
    required this.colores,
  })  : idProducto = 0,
        sku = '',
        categoria = '',
        estado = 'Activo',
        stockTotal = 0;

  // Preparar los datos que Flutter enviará a Flask.
  Map<String, dynamic> toJson() {
    return {
      'marca': marca,
      'modelo': modelo,
      'precio': precio,
      'idCategoria': idCategoria,
    };
  }
}
