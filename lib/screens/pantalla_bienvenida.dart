import 'dart:async';

import 'package:flutter/material.dart';
import 'package:zapcontrol/screens/pantalla_login.dart';

class PantallaBienvenida extends StatefulWidget {
  const PantallaBienvenida({super.key});

  @override
  State<PantallaBienvenida> createState() => _PantallaBienvenidaState();
}

class _PantallaBienvenidaState extends State<PantallaBienvenida> {
  Timer? _temporizador;

  @override
  void initState() {
    super.initState();

    _temporizador = Timer(const Duration(seconds: 3), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              const PantallaLogin(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
          transitionDuration: const Duration(milliseconds: 900),
        ),
      );
    });
  }

  @override
  void dispose() {
    _temporizador?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0E2A47), Color(0xFF091E35), Color(0xFF06172D)],
          ),
        ),
        child: Stack(
          children: [
            // Decoración superior
            Positioned(
              top: -100,
              right: -90,
              child: Container(
                width: 280,
                height: 280,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF64B5F6).withOpacity(0.07),
                ),
              ),
            ),

            // Decoración inferior
            Positioned(
              bottom: -120,
              left: -100,
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF1565C0).withOpacity(0.12),
                ),
              ),
            ),

            // Contenido principal
            SafeArea(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Spacer(flex: 2),

                      // Logo sin círculo ni contenedor
                      Image.asset(
                        'assets/images/logo.png',
                        width: 190,
                        height: 160,
                        fit: BoxFit.contain,
                      ),

                      const SizedBox(height: 30),

                      // Nombre de la aplicación
                      const Text(
                        'ZapControl',
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.5,
                          color: Colors.white,
                        ),
                      ),

                      const SizedBox(height: 14),

                      // Descripción
                      Text(
                        'Gestión interna de zapaterías',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white.withOpacity(0.80),
                          letterSpacing: 0.5,
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Eslogan
                      Text(
                        'ORGANIZA  •  CONTROLA  •  CRECE',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12,
                          color: const Color(0xFF64B5F6).withOpacity(0.95),
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1.8,
                        ),
                      ),

                      const Spacer(flex: 2),

                      // Indicador de carga
                      const SizedBox(
                        width: 28,
                        height: 28,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: Color(0xFF64B5F6),
                        ),
                      ),

                      const SizedBox(height: 18),

                      Text(
                        'Preparando tu espacio de trabajo...',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white.withOpacity(0.60),
                        ),
                      ),

                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
