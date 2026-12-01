
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificacionesService {
  final FirebaseMessaging _firebaseMessaging =
      FirebaseMessaging.instance;

  final FlutterLocalNotificationsPlugin _notificacionesLocales =
      FlutterLocalNotificationsPlugin();

  // Canal para las notificaciones de inventario.
  static const AndroidNotificationChannel _canal =
      AndroidNotificationChannel(
    'inventario',
    'Notificaciones de inventario',
    description: 'Alertas de stock bajo y productos agotados.',
    importance: Importance.max,
  );

  // Inicializar las notificaciones locales.
  Future<void> inicializarNotificacionesLocales() async {
    const AndroidInitializationSettings configuracionAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings configuracion =
        InitializationSettings(
      android: configuracionAndroid,
    );

    await _notificacionesLocales.initialize(
      settings: configuracion,
    );

    await _notificacionesLocales
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(_canal);
  }

  // Solicitar permiso para mostrar notificaciones.
  Future<void> solicitarPermiso() async {
    NotificationSettings configuracion =
        await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    print(
      'Estado del permiso: ${configuracion.authorizationStatus}',
    );
  }

  // Obtener el token del dispositivo.
  Future<String?> obtenerToken() async {
    try {
      print('Solicitando token FCM...');

      String? token = await _firebaseMessaging
          .getToken()
          .timeout(const Duration(seconds: 20));

      if (token != null) {
        print('Token FCM obtenido correctamente.');
        print('Token FCM: $token');
      } else {
        print('Firebase no devolvió ningún token.');
      }

      return token;
    } catch (e) {
      print('Error al obtener el token FCM: $e');
      return null;
    }
  }

  // Escuchar cuando Firebase renueve el token.
  void escucharCambiosToken() {
    _firebaseMessaging.onTokenRefresh.listen((nuevoToken) {
      print('Nuevo token FCM: $nuevoToken');
    });
  }

  // Mostrar una notificación local recibida desde FCM.
  Future<void> mostrarNotificacion(RemoteMessage mensaje) async {
    final notificacion = mensaje.notification;

    if (notificacion == null) return;

    await _notificacionesLocales.show(
      id: mensaje.hashCode,
      title: notificacion.title ?? 'ZapControl',
      body: notificacion.body ?? '',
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
  }

  // Escuchar mensajes mientras la aplicación está abierta.
  void escucharMensajes() {
    FirebaseMessaging.onMessage.listen((RemoteMessage mensaje) {
      mostrarNotificacion(mensaje);
    });
  }

  // Mostrar una notificación local de prueba.
  Future<void> mostrarNotificacionPrueba() async {
    await _notificacionesLocales.show(
      id: 1,
      title: 'ZapControl',
      body: 'Las notificaciones están funcionando correctamente.',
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
  }
}
