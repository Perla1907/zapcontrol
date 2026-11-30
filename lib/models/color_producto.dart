import 'variante.dart';
import 'color_catalogo.dart';

class ColorProducto {
  final int idColorProducto;
  final String imagen;
  final List<ColorCatalogo> colores;
  final List<Variante> variantes;

  // Constructor normal
  ColorProducto({
    required this.idColorProducto,
    required this.imagen,
    required this.colores,
    required this.variantes
  });

  // Recibir datos desde Flask (GET)
  factory ColorProducto.fromJson(Map<String, dynamic> json) {
    return ColorProducto(
      idColorProducto: json['idColorProducto'],
      imagen: json['imagen'],
      colores: (json['colores'] as List<dynamic>? ?? []).map((item) => ColorCatalogo.fromJson(item)).toList(),
      variantes: (json['tallas'] as List<dynamic>).map((item) => Variante.fromJson(item)).toList(),);
  }

  // Constructor para agregar un color
  ColorProducto.nuevo({
    required this.colores,
    required this.imagen,
  }) : idColorProducto = 0,
       variantes = [];
}