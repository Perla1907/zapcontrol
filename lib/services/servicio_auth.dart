<<<<<<< HEAD
import 'package:zapcontrol/data/usuarios.dart';
import 'package:zapcontrol/models/usuarios.dart';

class ServicioAuth {
  static Usuarios? usuarioActual; 

  Usuarios? iniciarSesion(String identificador, String password) {

    final id = identificador.trim().toLowerCase();

    for (final u in usuariosData) {
      final coincideId =
          u.usuario.toLowerCase() == id || u.correo.toLowerCase() == id;

      if (coincideId && u.password == password) {
        usuarioActual = u;
        return u;
      }
    }
    return null;
  }

  void cerrarSesion() {
    usuarioActual = null;
  }
=======
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:zapcontrol/models/usuarios.dart';

class ServicioAuth {


  static const String _url = 'https://kept-raging-growing.ngrok-free.dev';

  static Usuarios? usuarioActual;
  static String? _cookieSesion;

  Future<Usuarios?> iniciarSesion(String identificador, String password) async {
    final respuesta = await http.post(
      Uri.parse('$_url/api/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'usuario': identificador.trim(),
        'contrasena': password,
      }),
    );

    if (respuesta.statusCode != 200) {
      return null;
    }

    final cookie = respuesta.headers['set-cookie'];

    if (cookie != null) {
      _cookieSesion = cookie.split(';').first;
    }

    final datos = jsonDecode(respuesta.body);

    usuarioActual = Usuarios.fromJson(datos);

    return usuarioActual;
  }

  Future<void> cerrarSesion() async {
    final cookie = _cookieSesion;

    try {
      if (cookie != null) {
        debugPrint('AUTH: solicitando cierre de sesión a Flask...');

        final respuesta = await http
            .post(
              Uri.parse('$_url/api/auth/logout'),
              headers: {'Cookie': cookie},
            )
            .timeout(const Duration(seconds: 8));

        debugPrint(
          'AUTH: respuesta del cierre de sesión: '
          '${respuesta.statusCode}',
        );
      }
    } catch (e) {
      debugPrint('AUTH: no se pudo completar el cierre de sesión en Flask: $e');
    } finally {
      _cookieSesion = null;
      usuarioActual = null;

      debugPrint('AUTH: sesión local eliminada.');
    }
  }

  static Map<String, String> obtenerHeaders() {
    return {
      'Content-Type': 'application/json',
      if (_cookieSesion != null) 'Cookie': _cookieSesion!,
    };
  }

  // Obtener usuarios.
  Future<List<Usuarios>> obtenerUsuarios() async {
    final respuesta = await http.get(
      Uri.parse('$_url/api/usuarios'),
      headers: obtenerHeaders(),
    );

    if (respuesta.statusCode != 200) {
      throw Exception(
        'No se pudieron cargar los usuarios: ${respuesta.statusCode}',
      );
    }

    final List<dynamic> datos = jsonDecode(respuesta.body);

    return datos.map((usuario) {
      return Usuarios.fromJson(usuario);
    }).toList();
  }

  // Obtener un usuario por su ID.
  Future<Usuarios?> obtenerUsuario(int idUsuario) async {
    final respuesta = await http.get(
      Uri.parse('$_url/api/usuarios/$idUsuario'),
      headers: obtenerHeaders(),
    );

    if (respuesta.statusCode != 200) {
      throw Exception('No se pudo consultar el usuario.');
    }

    final Map<String, dynamic> datos = Map<String, dynamic>.from(
      jsonDecode(respuesta.body),
    );

    return Usuarios.fromJson(datos);
  }

  // Obtener roles.
  Future<List<Map<String, dynamic>>> obtenerRoles() async {
    final respuesta = await http.get(
      Uri.parse('$_url/api/roles'),
      headers: obtenerHeaders(),
    );

    if (respuesta.statusCode != 200) {
      throw Exception('No se pudieron cargar los roles.');
    }

    final List<dynamic> datos = jsonDecode(respuesta.body);

    return datos.map((rol) {
      return Map<String, dynamic>.from(rol);
    }).toList();
  }

  // Registrar usuario.
  Future<Map<String, dynamic>> crearUsuario({
    required String nombreCompleto,
    required String usuario,
    required String correo,
    required String contrasena,
    required int idRol,
    required bool activo,
  }) async {
    final respuesta = await http.post(
      Uri.parse('$_url/api/usuarios'),
      headers: obtenerHeaders(),
      body: jsonEncode({
        'nombreCompleto': nombreCompleto,
        'usuario': usuario,
        'correo': correo,
        'contrasena': contrasena,
        'idRol': idRol,
        'estado': activo ? 'Activo' : 'Inactivo',
      }),
    );

    if (respuesta.statusCode != 201) {
      final datos = jsonDecode(respuesta.body);
      throw Exception(datos['error'] ?? 'No se pudo registrar el usuario.');
    }

    return Map<String, dynamic>.from(jsonDecode(respuesta.body));
  }

  // Editar usuario.
  Future<Map<String, dynamic>> actualizarUsuario({
    required int idUsuario,
    required String nombreCompleto,
    required String usuario,
    required String correo,
    required int idRol,
    String contrasena = '',
  }) async {
    final respuesta = await http.put(
      Uri.parse('$_url/api/usuarios/$idUsuario'),
      headers: obtenerHeaders(),
      body: jsonEncode({
        'nombreCompleto': nombreCompleto,
        'usuario': usuario,
        'correo': correo,
        'idRol': idRol,
        'contrasena': contrasena,
      }),
    );

    if (respuesta.statusCode != 200) {
      final datos = jsonDecode(respuesta.body);
      throw Exception(datos['error'] ?? 'No se pudo actualizar el usuario.');
    }

    return Map<String, dynamic>.from(jsonDecode(respuesta.body));
  }

  // Actualizar estado.
  Future<bool> actualizarEstado(int idUsuario, bool activo) async {
    final respuesta = await http.put(
      Uri.parse('$_url/api/usuarios/$idUsuario/estado'),
      headers: obtenerHeaders(),
      body: jsonEncode({'estado': activo ? 'Activo' : 'Inactivo'}),
    );

    if (respuesta.statusCode == 200) {
      return true;
    }

    final datos = jsonDecode(respuesta.body);

    final mensaje = datos is Map
        ? datos['error'] ?? datos['mensaje'] ?? respuesta.body
        : respuesta.body;

    throw Exception(mensaje);
  }

  // Obtener resumen del dashboard.
  Future<Map<String, dynamic>> obtenerResumenDashboard() async {
    final respuesta = await http.get(
      Uri.parse('$_url/api/dashboard/resumen'),
      headers: obtenerHeaders(),
    );

    if (respuesta.statusCode != 200) {
      throw Exception('No se pudo cargar el resumen del dashboard.');
    }

    return Map<String, dynamic>.from(jsonDecode(respuesta.body));
  }

  // Obtener resumen de ventas.
  Future<Map<String, dynamic>> obtenerVentasDashboard({
    String? desde,
    String? hasta,
  }) async {
    final parametros = <String, String>{};

    if (desde != null) parametros['desde'] = desde;
    if (hasta != null) parametros['hasta'] = hasta;

    final uri = Uri.parse('$_url/api/dashboard/ventas')
        .replace(queryParameters: parametros.isEmpty ? null : parametros);

    final respuesta = await http.get(uri, headers: obtenerHeaders());

    if (respuesta.statusCode != 200) {
      throw Exception('No se pudieron cargar las ventas.');
    }

    return Map<String, dynamic>.from(jsonDecode(respuesta.body));
  }

  // Obtener resumen de inventario.
  Future<Map<String, dynamic>> obtenerInventarioDashboard() async {
    final respuesta = await http.get(
      Uri.parse('$_url/api/dashboard/inventario'),
      headers: obtenerHeaders(),
    );

    if (respuesta.statusCode != 200) {
      throw Exception('No se pudo cargar el inventario.');
    }

    return Map<String, dynamic>.from(jsonDecode(respuesta.body));
  }

  // Obtener actividad reciente.
  Future<List<dynamic>> obtenerActividadDashboard({int limite = 10}) async {
    final respuesta = await http.get(
      Uri.parse('$_url/api/dashboard/actividad?limite=$limite'),
      headers: obtenerHeaders(),
    );

    if (respuesta.statusCode != 200) {
      throw Exception('No se pudo cargar la actividad reciente.');
    }

    return List<dynamic>.from(jsonDecode(respuesta.body));
  }

  // Enviar enlace para establecer contraseña.
  Future<String> enviarAccesoUsuario(int idUsuario) async {
    final respuesta = await http.post(
      Uri.parse('$_url/api/usuarios/$idUsuario/enviar-acceso'),
      headers: obtenerHeaders(),
    );

    final datos = jsonDecode(respuesta.body);

    if (respuesta.statusCode != 200) {
      throw Exception(datos['error'] ?? 'No se pudo enviar el correo.');
    }

    return datos['mensaje'];
  }
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
}
