import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'package:zapcontrol/services/api.dart';
import 'package:zapcontrol/services/servicio_auth.dart';

class NotificacionesService {
  static final NotificacionesService _instancia =
      NotificacionesService._interno();

  factory NotificacionesService() => _instancia;

  NotificacionesService._interno();

  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

  final FlutterLocalNotificationsPlugin _notificacionesLocales =
      FlutterLocalNotificationsPlugin();

  static const AndroidNotificationChannel _canal = AndroidNotificationChannel(
    'inventario',
    'Notificaciones de inventario',
    description: 'Alertas de stock bajo y productos agotados.',
    importance: Importance.max,
  );

  bool _inicializado = false;
  bool _escuchandoCambiosToken = false;
  bool _escuchandoMensajes = false;
  bool _escuchandoAperturas = false;

  Future<void> inicializar() async {
    if (_inicializado) return;

    try {
      const AndroidInitializationSettings configuracionAndroid =
          AndroidInitializationSettings('@mipmap/ic_launcher');

      const InitializationSettings configuracion = InitializationSettings(
        android: configuracionAndroid,
      );

      await _notificacionesLocales.initialize(settings: configuracion);

      final android = _notificacionesLocales
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();

      await android?.createNotificationChannel(_canal);

      await _firebaseMessaging.setAutoInitEnabled(true);

      escucharMensajes();
      escucharCambiosToken();
      escucharAperturaNotificacion();

      _inicializado = true;

      debugPrint('NOTIFICACIONES: servicio inicializado.');
      debugPrint('NOTIFICACIONES: canal ${_canal.id}.');
    } catch (e, stackTrace) {
      debugPrint('ERROR inicializando notificaciones: $e');
      debugPrint('$stackTrace');
      rethrow;
    }
  }

  Future<bool> solicitarPermiso() async {
    try {
      final configuracion = await _firebaseMessaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );

      final autorizado =
          configuracion.authorizationStatus == AuthorizationStatus.authorized ||
          configuracion.authorizationStatus == AuthorizationStatus.provisional;

      debugPrint(
        'NOTIFICACIONES: permiso Firebase: '
        '${configuracion.authorizationStatus}',
      );

      bool permisoLocal = true;

      if (Platform.isAndroid) {
        final android = _notificacionesLocales
            .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin
            >();

        final resultado = await android?.requestNotificationsPermission();

        permisoLocal = resultado ?? true;

        debugPrint('NOTIFICACIONES: permiso local Android: $resultado');
      }

      return autorizado && permisoLocal;
    } catch (e) {
      debugPrint('ERROR solicitando permisos: $e');
      return false;
    }
  }

  Future<String?> obtenerToken() async {
    try {
      debugPrint('NOTIFICACIONES: solicitando token FCM...');

      // Se conserva getToken porque Flask utiliza tokens FCM
      // para enviar mensajes mediante Firebase Admin SDK.
      // ignore: deprecated_member_use
      final token = await _firebaseMessaging.getToken().timeout(
        const Duration(seconds: 20),
      );

      if (token == null || token.isEmpty) {
        debugPrint('ERROR: Firebase no devolvió un token FCM.');
        return null;
      }

      debugPrint(
        'NOTIFICACIONES: token FCM obtenido. '
        'Últimos caracteres: '
        '${token.substring(token.length - 8)}',
      );

      return token;
    } catch (e) {
      debugPrint('ERROR obteniendo token FCM: $e');
      return null;
    }
  }

  Future<void> registrarDispositivo() async {
    if (ServicioAuth.usuarioActual == null) {
      debugPrint(
        'NOTIFICACIONES: no se registró el dispositivo '
        'porque no hay una sesión activa.',
      );
      return;
    }

    try {
      final token = await obtenerToken();

      if (token == null) {
        debugPrint('ERROR: no se pudo registrar; falta el token FCM.');
        return;
      }

      final plataforma = Platform.isAndroid
          ? 'android'
          : Platform.isIOS
          ? 'ios'
          : null;

      if (plataforma == null) {
        debugPrint('ERROR: plataforma no compatible con FCM.');
        return;
      }

      debugPrint('NOTIFICACIONES: registrando dispositivo en Flask...');

      await Api.registrarDispositivo(
        tokenFCM: token,
        plataforma: plataforma,
      ).timeout(const Duration(seconds: 15));

      debugPrint('NOTIFICACIONES: dispositivo registrado correctamente.');
    } catch (e) {
      debugPrint('ERROR registrando dispositivo en Flask: $e');
    }
  }

  Future<void> desactivarDispositivo() async {
    if (ServicioAuth.usuarioActual == null) {
      debugPrint(
        'NOTIFICACIONES: no se desactivó el dispositivo '
        'porque no hay una sesión activa.',
      );
      return;
    }

    try {
      final token = await obtenerToken();

      if (token == null) return;

      debugPrint('NOTIFICACIONES: desactivando dispositivo...');

      await Api.desactivarDispositivo(token)
          .timeout(const Duration(seconds: 8));

      debugPrint('NOTIFICACIONES: dispositivo desactivado correctamente.');
    } catch (e) {
      debugPrint(
        'ERROR desactivando dispositivo. '
        'Se continuará con el cierre de sesión: $e',
      );
    }
  }

  void escucharCambiosToken() {
    if (_escuchandoCambiosToken) return;

    _escuchandoCambiosToken = true;

    // Se conserva onTokenRefresh porque el backend necesita
    // recibir el token FCM actualizado, no un FID.
    // ignore: deprecated_member_use
    _firebaseMessaging.onTokenRefresh.listen(
      (nuevoToken) async {
        debugPrint('NOTIFICACIONES: Firebase renovó el token.');

        if (ServicioAuth.usuarioActual == null) {
          debugPrint(
            'NOTIFICACIONES: no hay sesión; el token se '
            'registrará cuando el usuario inicie sesión.',
          );
          return;
        }

        try {
          final plataforma = Platform.isAndroid
              ? 'android'
              : Platform.isIOS
              ? 'ios'
              : null;

          if (plataforma == null) return;

          await Api.registrarDispositivo(
            tokenFCM: nuevoToken,
            plataforma: plataforma,
          ).timeout(const Duration(seconds: 15));

          debugPrint('NOTIFICACIONES: nuevo token registrado.');
        } catch (e) {
          debugPrint('ERROR actualizando token FCM: $e');
        }
      },
      onError: (error) {
        debugPrint('ERROR escuchando renovación de token: $error');
      },
    );
  }

  void escucharMensajes() {
    if (_escuchandoMensajes) return;

    _escuchandoMensajes = true;

    FirebaseMessaging.onMessage.listen(
      (RemoteMessage mensaje) async {
        debugPrint('======================================');
        debugPrint('NOTIFICACIONES: MENSAJE FCM RECIBIDO');
        debugPrint('ID: ${mensaje.messageId}');
        debugPrint('Título: ${mensaje.notification?.title}');
        debugPrint('Cuerpo: ${mensaje.notification?.body}');
        debugPrint('Datos: ${mensaje.data}');
        debugPrint('======================================');

        await mostrarNotificacion(mensaje);
      },
      onError: (error) {
        debugPrint('ERROR escuchando mensajes FCM: $error');
      },
    );
  }

  Future<void> mostrarNotificacion(RemoteMessage mensaje) async {
    final notificacion = mensaje.notification;

    final titulo =
        notificacion?.title ?? mensaje.data['titulo'] ?? 'ZapControl';

    final cuerpo =
        notificacion?.body ??
        mensaje.data['mensaje'] ??
        mensaje.data['body'] ??
        'Tienes una nueva alerta de inventario.';

    try {
      await _notificacionesLocales.show(
        id: mensaje.messageId?.hashCode ?? mensaje.hashCode,
        title: titulo,
        body: cuerpo,
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            _canal.id,
            _canal.name,
            channelDescription: _canal.description,
            importance: Importance.max,
            priority: Priority.high,
            icon: '@mipmap/ic_launcher',
          ),
        ),
      );

      debugPrint('NOTIFICACIONES: notificación local mostrada correctamente.');
    } catch (e) {
      debugPrint('ERROR mostrando notificación local: $e');
    }
  }

  void escucharAperturaNotificacion() {
    if (_escuchandoAperturas) return;

    _escuchandoAperturas = true;

    FirebaseMessaging.onMessageOpenedApp.listen(
      (RemoteMessage mensaje) {
        debugPrint(
          'NOTIFICACIONES: se abrió una notificación: '
          '${mensaje.data}',
        );
      },
      onError: (error) {
        debugPrint('ERROR al abrir notificación: $error');
      },
    );
  }

  Future<RemoteMessage?> obtenerNotificacionInicial() async {
    try {
      return await _firebaseMessaging.getInitialMessage();
    } catch (e) {
      debugPrint('ERROR obteniendo notificación inicial: $e');
      return null;
    }
  }
}
