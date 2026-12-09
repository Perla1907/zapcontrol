
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'package:zapcontrol/firebase_options.dart';
import 'package:zapcontrol/screens/pantalla_bienvenida.dart';
import 'package:zapcontrol/services/notificaciones_service.dart';

// Manejar notificaciones cuando la aplicación está en segundo plano.
@pragma('vm:entry-point')
Future<void> manejarNotificacionSegundoPlano(
    RemoteMessage mensaje) async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  print(
    'Notificación recibida en segundo plano: ${mensaje.messageId}',
  );
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Registrar el manejador de segundo plano.
  FirebaseMessaging.onBackgroundMessage(
    manejarNotificacionSegundoPlano,
  );

  runApp(const MainApp());

  // Configurar las notificaciones después de iniciar la interfaz.
  configurarNotificaciones();
}

// Configurar el servicio de notificaciones.
Future<void> configurarNotificaciones() async {
  final notificaciones = NotificacionesService();

  // Inicializar las notificaciones locales.
  await notificaciones.inicializarNotificacionesLocales();

  // Solicitar permiso.
  await notificaciones.solicitarPermiso();

  // Obtener el token FCM.
  await notificaciones.obtenerToken();

  // Escuchar mensajes recibidos con la aplicación abierta.
  notificaciones.escucharMensajes();

  // Escuchar renovaciones del token.
  notificaciones.escucharCambiosToken();
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PantallaBienvenida(),
    );
  }
}
