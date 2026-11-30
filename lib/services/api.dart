import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:zapcontrol/models/categoria.dart';
import 'package:zapcontrol/models/color_catalogo.dart';
import 'package:zapcontrol/models/color_producto.dart';
import 'package:zapcontrol/models/producto.dart';
import 'package:zapcontrol/models/talla.dart';
import 'package:zapcontrol/models/variante.dart';

class Api {
  static const String baseUrl = 'http://192.168.45.111:5000/api';

  // Obtener todas las categorías
  static Future<List<Categoria>> obtenerCategorias() async {
    final url = Uri.parse('$baseUrl/categorias');

    final respuesta = await http.get(url);

    if (respuesta.statusCode == 200) {
      final List<dynamic> datos = jsonDecode(respuesta.body);
      return datos.map((json) => Categoria.fromJson(json)).toList();
    } else {
      throw Exception('Error al consultar las categorías');
    }
  }

  // Registrar una categoría
  static Future<void> registrarCategoria(Categoria categoria) async {
    final url = Uri.parse('$baseUrl/categorias');

    final respuesta = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode(categoria.toJson()),
    );

    if (respuesta.statusCode != 201) {
      throw Exception('No fue posible registrar la categoría');
    }
  }

  // Consultar productos generales con filtros
  static Future<List<Producto>> obtenerProductos({
    String? estado,
    String? disponibilidad,
  }) async {
    final parametros = <String, String>{};

    if (estado != null) {
      parametros['estado'] = estado;
    }

    if (disponibilidad != null) {
      parametros['disponibilidad'] = disponibilidad;
    }

    final url = Uri.parse('$baseUrl/productos').replace(
      queryParameters: parametros.isEmpty ? null : parametros,
    );

    final respuesta = await http.get(url);

    if (respuesta.statusCode == 200) {
      final List<dynamic> datos = jsonDecode(respuesta.body);

      return datos
          .map((json) => Producto.fromJson(json))
          .toList();
    } else {
      throw Exception('Error al consultar los productos');
    }
  }

  // Consultar todos los productos con colores y variantes
  static Future<List<Producto>> obtenerProductosCompletos() async {
    final url = Uri.parse('$baseUrl/productos/completos');

    final respuesta = await http.get(url);

    final datos = jsonDecode(respuesta.body);

    if (respuesta.statusCode == 200) {
      final List<dynamic> productos = datos;

      return productos.map((json) => Producto.fromJson(json)).toList();
    } else {
      final mensaje = datos is Map
          ? datos['error'] ?? 'Error al consultar los productos'
          : 'Error al consultar los productos';

      throw Exception(mensaje);
    }
  }

  // Registrar los datos generales de un producto
  static Future<int> registrarProducto(Producto producto) async {
    final url = Uri.parse('$baseUrl/productos');

    final respuesta = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode(producto.toJson()),
    );

    final datos = jsonDecode(respuesta.body);

    if (respuesta.statusCode == 201) {
      return datos['idProducto'];
    } else {
      final mensaje = datos is Map
          ? datos['error'] ?? 'Error al registrar el producto'
          : 'Error al registrar el producto';

      throw Exception(mensaje);
    }
  }

  // Registrar una presentación de colores con su imagen
  static Future<int> agregarColorProducto({
    required int idProducto,
    required ColorProducto colorProducto,
  }) async {
    final url = Uri.parse(
      '$baseUrl/productos/$idProducto/colores',
    );

    final solicitud = http.MultipartRequest('POST', url);

    // Enviar los IDs de los colores seleccionados
    solicitud.fields.addAll({
      for (final color in colorProducto.colores)
        'idsColores': color.idColor.toString(),
    });

    // Adjuntar la imagen
    solicitud.files.add(
      await http.MultipartFile.fromPath(
        'imagen',
        colorProducto.imagen,
      ),
    );

    // Enviar la solicitud
    final respuesta = await solicitud.send();

    final cuerpo = await respuesta.stream.bytesToString();
    final datos = jsonDecode(cuerpo);

    if (respuesta.statusCode == 201) {
      return datos['idColorProducto'];
    } else {
      final mensaje = datos is Map
          ? datos['error'] ?? 'Error al registrar la presentación'
          : 'Error al registrar la presentación';

      throw Exception(mensaje);
    }
  }

  // Registrar una variante de producto
  static Future<int> agregarVariante({
    required int idColorProducto,
    required Variante variante,
  }) async {
    final url = Uri.parse(
      '$baseUrl/colores-producto/$idColorProducto/variantes',
    );

    final respuesta = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode(variante.toJson()),
    );

    final datos = jsonDecode(respuesta.body);

    if (respuesta.statusCode == 201) {
      return datos['idVariante'];
    } else {
      final mensaje = datos is Map
          ? datos['error'] ?? 'Error al registrar la variante'
          : 'Error al registrar la variante';

      throw Exception(mensaje);
    }
  }

  // Consultar colores
  static Future<List<ColorCatalogo>> obtenerColores() async {
    final url = Uri.parse('$baseUrl/colores');

    final respuesta = await http.get(url);

    final datos = jsonDecode(respuesta.body);

    if (respuesta.statusCode == 200) {
      return (datos as List)
          .map((json) => ColorCatalogo.fromJson(json))
          .toList();
    } else {
      final mensaje = datos is Map
          ? datos['error'] ?? 'Error al consultar los colores'
          : 'Error al consultar los colores';

      throw Exception(mensaje);
    }
  }

  // Consultar tallas
  static Future<List<Talla>> obtenerTallas() async {
    final url = Uri.parse('$baseUrl/tallas');

    final respuesta = await http.get(url);

    final datos = jsonDecode(respuesta.body);

    if (respuesta.statusCode == 200) {
      return (datos as List)
          .map((json) => Talla.fromJson(json))
          .toList();
    } else {
      final mensaje = datos is Map
          ? datos['error'] ?? 'Error al consultar las tallas'
          : 'Error al consultar las tallas';

      throw Exception(mensaje);
    }
  }
}