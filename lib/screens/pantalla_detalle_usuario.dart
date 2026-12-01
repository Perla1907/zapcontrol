import 'package:flutter/material.dart';
import 'package:zapcontrol/screens/pantalla_nuevo_usuario.dart';
import 'package:zapcontrol/services/servicio_auth.dart';
import 'package:zapcontrol/models/usuarios.dart';

class PantallaDetalleUsuario extends StatefulWidget {
  final int? idUsuario;
  final String nombre;
  final String usuario;
  final String correo;
  final String rol;
  final bool activo;
  final int ventasRegistradas;

  const PantallaDetalleUsuario({
    super.key,
    required this.idUsuario,
    required this.nombre,
    required this.usuario,
    required this.correo,
    required this.rol,
    required this.activo,
    required this.ventasRegistradas,
  });

  @override
  State<PantallaDetalleUsuario> createState() => _PantallaDetalleUsuarioState();
}

class _PantallaDetalleUsuarioState extends State<PantallaDetalleUsuario> {
  late String nombre;
  late String usuario;
  late String correo;
  late String rol;
  late bool activo;

  @override
  void initState() {
    super.initState();
    nombre = widget.nombre;
    usuario = widget.usuario;
    correo = widget.correo;
    rol = widget.rol;
    activo = widget.activo;
  }

  Future<void> _editarUsuario() async {
    final resultado = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PantallaNuevoUsuario(
          idUsuario: widget.idUsuario,
          nombre: nombre,
          usuario: usuario,
          correo: correo,
          rol: rol,
          activo: activo,
        ),
      ),
    );

    if (resultado == true && widget.idUsuario != null) {
      try {
        final servicio = ServicioAuth();
        final Usuarios? actualizado = await servicio.obtenerUsuario(
          widget.idUsuario!,
        );

        if (actualizado != null && mounted) {
          setState(() {
            nombre = actualizado.nombre;
            usuario = actualizado.usuario;
            correo = actualizado.correo;
            rol = actualizado.rol;
            activo = actualizado.activo;
          });
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('No se pudieron actualizar los datos: $e')),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    const azul = Color(0xFF2875FF);

    final iniciales = nombre.isNotEmpty
        ? nombre.trim().split(' ').map((e) => e[0]).take(2).join().toUpperCase()
        : 'US';

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text(
          'Usuario',
          style: TextStyle(
            color: Color(0xFF172B4D),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF172B4D)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: Container(
              width: 72,
              height: 72,
              decoration: const BoxDecoration(
                color: Color(0xFFE2E8F0),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  iniciales,
                  style: const TextStyle(
                    color: azul,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(
              nombre,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF172B4D),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: activo
                    ? const Color(0xFFDCFCE7)
                    : const Color(0xFFFEE2E2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                activo ? 'Activo' : 'Inactivo',
                style: TextStyle(
                  color: activo
                      ? const Color(0xFF16A34A)
                      : const Color(0xFFDC2626),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Column(
              children: [
                _buildFilaDetalle('Usuario', usuario, esDestacado: true),
                const Divider(height: 24, color: Color(0xFFF1F5F9)),
                _buildFilaDetalle('Correo', correo),
                const Divider(height: 24, color: Color(0xFFF1F5F9)),
                _buildFilaDetalle('Rol', rol),
                const Divider(height: 24, color: Color(0xFFF1F5F9)),
                _buildFilaDetalle('Contraseña', '••••••••'),
                const Divider(height: 24, color: Color(0xFFF1F5F9)),
                _buildFilaDetalle(
                  'Ventas registradas',
                  '${widget.ventasRegistradas}',
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _editarUsuario,
              style: ElevatedButton.styleFrom(
                backgroundColor: azul,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                elevation: 0,
              ),
              child: const Text(
                'Editar usuario',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilaDetalle(
    String label,
    String valor, {
    bool esDestacado = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: Color(0xFF94A3B8),
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          valor,
          style: TextStyle(
            fontSize: 14,
            color: const Color(0xFF172B4D),
            fontWeight: esDestacado ? FontWeight.bold : FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
