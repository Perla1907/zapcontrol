<<<<<<< HEAD
import 'package:zapcontrol/models/producto_color.dart';
=======

import 'color_producto.dart';
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5

class Producto {
  final int idProducto;
  final String sku;
  final String marca;
  final String modelo;
<<<<<<< HEAD
  final num precio;
=======
  final int precio;
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
  final int idCategoria;
  final String categoria;
  final String estado;
  final int stockTotal;
<<<<<<< HEAD
  final List<ProductoColor> colores;

  Producto({
    this.idProducto = 0,
    this.sku = '',
    required this.marca,
    required this.modelo,
    required this.precio,
    this.idCategoria = 0,
    this.categoria = '',
    this.estado = 'Activo',
    int? stockTotal,
    required this.colores,
  }) : stockTotal =
           stockTotal ??
           colores.fold(0, (total, color) => total + color.stockTotal);

  factory Producto.fromJson(Map<String, dynamic> json) {
    final coloresJson = json['colores'] as List<dynamic>? ?? [];

    final colores = coloresJson.map((item) {
      return ProductoColor.fromJson(Map<String, dynamic>.from(item));
    }).toList();

    return Producto(
      idProducto: _toInt(json['idProducto']),
      sku: (json['sku'] ?? '').toString(),
      marca: (json['marca'] ?? '').toString(),
      modelo: (json['modelo'] ?? '').toString(),
      precio: _toNum(json['precio']),
      idCategoria: _toInt(json['idCategoria']),
      categoria: (json['categoria'] ?? '').toString(),
      estado: (json['estado'] ?? 'Activo').toString(),
      stockTotal: json['stockTotal'] == null
          ? null
          : _toInt(json['stockTotal']),
      colores: colores,
    );
  }

=======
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
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
  Producto.nuevo({
    required this.marca,
    required this.modelo,
    required this.precio,
    required this.idCategoria,
    required this.colores,
<<<<<<< HEAD
    this.categoria = '',
  }) : idProducto = 0,
       sku = '',
       estado = 'Activo',
       stockTotal = colores.fold(0, (total, color) => total + color.stockTotal);

=======
  })  : idProducto = 0,
        sku = '',
        categoria = '',
        estado = 'Activo',
        stockTotal = 0;

  // Preparar los datos que Flutter enviará a Flask.
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
  Map<String, dynamic> toJson() {
    return {
      'marca': marca,
      'modelo': modelo,
      'precio': precio,
      'idCategoria': idCategoria,
    };
  }
<<<<<<< HEAD

  static int _toInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  static num _toNum(dynamic value) {
    if (value is num) return value;
    return num.tryParse(value?.toString() ?? '') ?? 0;
  }
=======
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
}
