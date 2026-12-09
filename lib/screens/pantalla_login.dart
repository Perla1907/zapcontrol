import 'package:flutter/material.dart';
import 'package:zapcontrol/screens/pantalla_principal.dart';
import 'package:zapcontrol/services/servicio_auth.dart';

class PantallaLogin extends StatefulWidget {
  const PantallaLogin({super.key});

  @override
  State<PantallaLogin> createState() => _PantallaLoginState();
}

class _PantallaLoginState extends State<PantallaLogin> {
  final _formKey = GlobalKey<FormState>();
  final _usuarioCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _auth = ServicioAuth();

  bool _cargando = false;
  bool _ocultarPass = true;

<<<<<<< HEAD
=======
  final Color fondo = const Color(0xFF162238);
  final Color morado = const Color(0xFF6750A4);
  final Color borde = const Color(0xFF777D89);

>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
  @override
  void dispose() {
    _usuarioCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _iniciarSesion() async {
    if (!_formKey.currentState!.validate()) return;

<<<<<<< HEAD
    setState(() => _cargando = true);


    await Future.delayed(const Duration(milliseconds: 800));

    final usuario = _auth.iniciarSesion(_usuarioCtrl.text, _passCtrl.text);

    if (!mounted) return;
    setState(() => _cargando = false);


    if (usuario == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Usuario o contraseña incorrectos')),
      );
      return;
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => PantallaPrincipalZap()),
    );
=======
    setState(() {
      _cargando = true;
    });

    try {
      final usuario = await _auth.iniciarSesion(
        _usuarioCtrl.text.trim(),
        _passCtrl.text,
      );

      if (!mounted) return;

      if (usuario != null) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const PantallaPrincipalZap()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Usuario o contraseña incorrectos'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No se pudo conectar con el servidor'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _cargando = false;
        });
      }
    }
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
<<<<<<< HEAD
      backgroundColor: const Color(0xFF122036),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: Image.asset(
                      'assets/images/logo.png',
                      width: 90,
                      height: 90,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'ZapControl',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 32),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Color(0xFF122036),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      children: [
                        TextFormField(
                          style: TextStyle(color: Color(0xFFECEDEE)),
                          controller: _usuarioCtrl,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          decoration: const InputDecoration(
                            labelStyle: TextStyle(color: Colors.white),
                            labelText: 'Usuario o correo',
                            prefixIcon: Icon(
                              Icons.person_outlined,
                              color: Colors.white,
                            ),
                            border: OutlineInputBorder(),
                          ),
                          validator: (v) {
                            if (v == null || v.trim().isEmpty) {
=======
      backgroundColor: fondo,
      body: SizedBox.expand(
        child: ColoredBox(
          color: fondo,
          child: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 48),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(
                        child: Image.asset(
                          'assets/images/logo.png',
                          width: 90,
                          height: 55,
                          fit: BoxFit.contain,
                        ),
                      ),

                      const SizedBox(height: 38),

                      const Text(
                        'ZapControl',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 27,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 55),

                      SizedBox(
                        height: 56,
                        child: TextFormField(
                          controller: _usuarioCtrl,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                          ),
                          decoration: InputDecoration(
                            hintText: 'Usuario o correo',
                            hintStyle: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                            ),
                            prefixIcon: const Icon(
                              Icons.person_outline,
                              color: Colors.white,
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 16,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide: BorderSide(color: borde),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide: const BorderSide(color: Colors.white),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide: const BorderSide(color: Colors.red),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide: const BorderSide(color: Colors.red),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
                              return 'Ingresa tu usuario o correo';
                            }
                            return null;
                          },
                        ),
<<<<<<< HEAD
                        const SizedBox(height: 16),
                        TextFormField(
                          style: TextStyle(color: Color(0xFFECEDEE)),
                          controller: _passCtrl,
                          obscureText: _ocultarPass,
                          onFieldSubmitted: (value) => _iniciarSesion(),
                          decoration: InputDecoration(
                            labelStyle: TextStyle(color: Colors.white),
                            labelText: 'Contraseña',
=======
                      ),

                      const SizedBox(height: 16),

                      SizedBox(
                        height: 56,
                        child: TextFormField(
                          controller: _passCtrl,
                          obscureText: _ocultarPass,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                          ),
                          decoration: InputDecoration(
                            hintText: 'Contraseña',
                            hintStyle: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                            ),
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
                            prefixIcon: const Icon(
                              Icons.lock_outline,
                              color: Colors.white,
                            ),
<<<<<<< HEAD
                            border: const OutlineInputBorder(),
                            suffixIcon: IconButton(
=======
                            suffixIcon: IconButton(
                              onPressed: () {
                                setState(() {
                                  _ocultarPass = !_ocultarPass;
                                });
                              },
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
                              icon: Icon(
                                _ocultarPass
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                color: Colors.white,
                              ),
<<<<<<< HEAD
                              onPressed: () =>
                                  setState(() => _ocultarPass = !_ocultarPass),
                            ),
                          ),
                          validator: (v) {
                            if (v == null || v.isEmpty) {
=======
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 16,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide: BorderSide(color: borde),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide: const BorderSide(color: Colors.white),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide: const BorderSide(color: Colors.red),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide: const BorderSide(color: Colors.red),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
                              return 'Ingresa tu contraseña';
                            }
                            return null;
                          },
                        ),
<<<<<<< HEAD
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: FilledButton(
                            onPressed: _cargando ? null : _iniciarSesion,
                            child: _cargando
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Text('Iniciar sesión'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
=======
                      ),

                      const SizedBox(height: 25),

                      SizedBox(
                        height: 48,
                        child: ElevatedButton(
                          onPressed: _cargando ? null : _iniciarSesion,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: morado,
                            disabledBackgroundColor: morado,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: const StadiumBorder(),
                          ),
                          child: _cargando
                              ? const SizedBox(
                                  height: 22,
                                  width: 22,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Text(
                                  'Iniciar sesión',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
              ),
            ),
          ),
        ),
      ),
    );
  }
}
