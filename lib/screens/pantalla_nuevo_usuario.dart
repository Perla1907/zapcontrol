import 'package:flutter/material.dart';
import 'package:zapcontrol/screens/pantalla_nuevo_usuario_confirmacion.dart';
<<<<<<< HEAD
import 'package:zapcontrol/widgets/tarjeta_nuevo_usuario.dart';

class PantallaNuevoUsuario extends StatefulWidget {
  const PantallaNuevoUsuario({super.key});
=======
import 'package:zapcontrol/services/servicio_auth.dart';
import 'package:zapcontrol/widgets/tarjeta_nuevo_usuario.dart';

class PantallaNuevoUsuario extends StatefulWidget {
  final int? idUsuario;
  final String? nombre;
  final String? usuario;
  final String? correo;
  final String? rol;
  final bool? activo;

  const PantallaNuevoUsuario({
    super.key,
    this.idUsuario,
    this.nombre,
    this.usuario,
    this.correo,
    this.rol,
    this.activo,
  });
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5

  @override
  State<PantallaNuevoUsuario> createState() => _PantallaNuevoUsuarioState();
}

class _PantallaNuevoUsuarioState extends State<PantallaNuevoUsuario> {
  final _nombreCompleto = TextEditingController();
  final _usuario = TextEditingController();
  final _correo = TextEditingController();
  final _password = TextEditingController();

<<<<<<< HEAD
  String? _rolSeleccionado = 'Empleado';
  final List<String> _roles = ['Administrador', 'Empleado'];
  bool _usuarioActivo = true;
=======
  final ServicioAuth _servicio = ServicioAuth();

  List<Map<String, dynamic>> _roles = [];
  int? _idRolSeleccionado;

  bool _usuarioActivo = true;
  bool _cargandoRoles = true;
  bool _registrando = false;

  bool get _esEdicion => widget.idUsuario != null;




  @override
  void initState() {
    super.initState();

    _nombreCompleto.text = widget.nombre ?? '';
    _usuario.text = widget.usuario ?? '';
    _correo.text = widget.correo ?? '';
    _usuarioActivo = widget.activo ?? true;

    _cargarRoles();
  }

  Future<void> _cargarRoles() async {
    try {
      final roles = await _servicio.obtenerRoles();

      if (!mounted) return;

      setState(() {
        _roles = roles;

        if (_esEdicion) {
          final rolActual = roles.where(
            (r) => r['rol'].toString() == widget.rol,
          );

          if (rolActual.isNotEmpty) {
            _idRolSeleccionado = int.parse(rolActual.first['idRol'].toString());
          }
        } else if (roles.isNotEmpty) {
          _idRolSeleccionado = int.parse(roles.first['idRol'].toString());
        }

        _cargandoRoles = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _cargandoRoles = false;
      });

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  Future<void> _guardarUsuario() async {
    if (_nombreCompleto.text.trim().isEmpty ||
        _usuario.text.trim().isEmpty ||
        _correo.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Completa todos los campos.')),
      );
      return;
    }

    if (!_esEdicion && _password.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Ingresa una contraseña.')));
      return;
    }

    if (_idRolSeleccionado == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Selecciona un rol.')));
      return;
    }

    setState(() {
      _registrando = true;
    });

    try {
      if (_esEdicion) {
        await _servicio.actualizarUsuario(
          idUsuario: widget.idUsuario!,
          nombreCompleto: _nombreCompleto.text.trim(),
          usuario: _usuario.text.trim(),
          correo: _correo.text.trim(),
          idRol: _idRolSeleccionado!,
          contrasena: _password.text,
        );

        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Usuario actualizado correctamente.')),
        );

        Navigator.pop(context, true);
      } else {
        final resultado = await _servicio.crearUsuario(
          nombreCompleto: _nombreCompleto.text.trim(),
          usuario: _usuario.text.trim(),
          correo: _correo.text.trim(),
          contrasena: _password.text,
          idRol: _idRolSeleccionado!,
          activo: _usuarioActivo,
        );

        if (!mounted) return;

        final rol =
            resultado['rol']?.toString() ??
            _roles
                .firstWhere((r) => r['idRol'] == _idRolSeleccionado)['rol']
                .toString();

        final volverARegistrar = await Navigator.push<bool>(
          context,
          MaterialPageRoute(
            builder: (context) => PantallaNuevoUsuarioConfirmacion(
            idUsuario: int.parse(resultado['idUsuario'].toString()),
            nombre: resultado['nombreCompleto'] ?? _nombreCompleto.text,
            usuario: resultado['usuario'] ?? _usuario.text,
            rol: rol,
            correo: resultado['correo'] ?? _correo.text,
            ),
          ),
        );

        if (volverARegistrar == true && mounted) {
          _nombreCompleto.clear();
          _usuario.clear();
          _correo.clear();
          _password.clear();

          setState(() {
            _usuarioActivo = true;

            if (_roles.isNotEmpty) {
              _idRolSeleccionado = int.parse(_roles.first['idRol'].toString());
            }
          });
        }
        if (volverARegistrar == true && mounted) {
          _nombreCompleto.clear();
          _usuario.clear();
          _correo.clear();
          _password.clear();

          setState(() {
            _usuarioActivo = true;
            if (_roles.isNotEmpty) {
              _idRolSeleccionado = int.parse(_roles.first['idRol'].toString());
            }
          });
        }
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))),
      );
    } finally {
      if (mounted) {
        setState(() {
          _registrando = false;
        });
      }
    }
  }
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5

  @override
  void dispose() {
    _nombreCompleto.dispose();
    _usuario.dispose();
    _correo.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const azul = Color(0xFF2875FF);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
<<<<<<< HEAD
        title: const Text(
          'Nuevo usuario',
          style: TextStyle(
=======
        title: Text(
          _esEdicion ? 'Editar usuario' : 'Nuevo usuario',
          style: const TextStyle(
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
            color: Color(0xFF172B4D),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF172B4D)),
      ),
      body: ListView(
<<<<<<< HEAD
        padding: const EdgeInsets.all(16.0),
=======
        padding: const EdgeInsets.all(16),
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
        children: [
          TarjetaNuevoUsuario(
            label: 'Nombre completo',
            hintText: 'Ej. Perla Joceline Martínez Meza',
            controller: _nombreCompleto,
          ),
          const SizedBox(height: 16),
<<<<<<< HEAD
=======

>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
          TarjetaNuevoUsuario(
            label: 'Nombre de usuario',
            hintText: 'Perla.Martínez',
            controller: _usuario,
          ),
          const SizedBox(height: 16),
<<<<<<< HEAD
=======

>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
          TarjetaNuevoUsuario(
            label: 'Correo electrónico',
            hintText: '1225100343.pjmm@correo.com',
            controller: _correo,
          ),
          const SizedBox(height: 16),
<<<<<<< HEAD
=======

>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
          const Text(
            'Rol',
            style: TextStyle(
              color: Color(0xFF60718A),
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 6),
<<<<<<< HEAD
          DropdownButtonFormField<String>(
            value: _rolSeleccionado,
=======

          DropdownButtonFormField<int>(
            value: _idRolSeleccionado,
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
            decoration: InputDecoration(
              filled: true,
              fillColor: const Color(0xFFEDF2F8),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
<<<<<<< HEAD
            items: _roles.map((String rol) {
              return DropdownMenuItem(value: rol, child: Text(rol));
            }).toList(),
            onChanged: (String? nuevoRol) {
              setState(() {
                _rolSeleccionado = nuevoRol;
              });
            },
          ),
=======
            hint: Text(
              _cargandoRoles ? 'Cargando roles...' : 'Selecciona un rol',
            ),
            items: _roles.map((rol) {
              return DropdownMenuItem<int>(
                value: int.parse(rol['idRol'].toString()),
                child: Text(rol['rol'].toString()),
              );
            }).toList(),
            onChanged: _cargandoRoles || _roles.isEmpty
                ? null
                : (nuevoRol) {
                    setState(() {
                      _idRolSeleccionado = nuevoRol;
                    });
                  },
          ),

>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
          const SizedBox(height: 16),

          TarjetaNuevoUsuario(
            label: 'Contraseña',
<<<<<<< HEAD
            hintText: 'Pepito2025',
            controller: _password,
          ),
          const SizedBox(height: 16),
=======
            hintText: _esEdicion
                ? 'Dejar vacío para conservar la actual'
                : 'Mínimo 6 caracteres',
            controller: _password,
          ),

>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
          const SizedBox(height: 20),

          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFDCE5F2)),
            ),
<<<<<<< HEAD
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Material(
                color: Colors.transparent,
                child: Column(
                  children: [
                    const Divider(height: 1, color: Color(0xFFDCE5F2)),
                    SwitchListTile(
                      title: const Text(
                        'Usuario activo',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF172B4D),
                        ),
                      ),
                      value: _usuarioActivo,
                      activeColor: azul,
                      onChanged: (val) {
                        setState(() {
                          _usuarioActivo = val;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
=======
            child: SwitchListTile(
              title: const Text(
                'Usuario activo',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF172B4D),
                ),
              ),
              value: _usuarioActivo,
              activeColor: azul,
              onChanged: (valor) {
                setState(() {
                  _usuarioActivo = valor;
                });
              },
            ),
          ),

>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
          const SizedBox(height: 24),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
<<<<<<< HEAD
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PantallaNuevoUsuarioConfirmacion(
                      nombre: _nombreCompleto.text,
                      usuario: _usuario.text,
                      rol: _rolSeleccionado ?? 'Empleado',
                      correo: _correo.text,
                      password: _password.text,
                    ),
                  ),
                );
              },
=======
              onPressed: _registrando || _cargandoRoles || _roles.isEmpty
                  ? null
                  : _guardarUsuario,
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
              style: ElevatedButton.styleFrom(
                backgroundColor: azul,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                elevation: 0,
              ),
<<<<<<< HEAD
              child: const Text(
                'Dar de alta',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
=======
              child: _registrando
                  ? const CircularProgressIndicator(color: Colors.white)
                  : Text(
                      _esEdicion ? 'Guardar cambios' : 'Dar de alta',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
            ),
          ),
        ],
      ),
    );
  }
}
