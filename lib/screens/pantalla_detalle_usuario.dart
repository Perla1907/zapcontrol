import 'package:flutter/material.dart';
<<<<<<< HEAD

class PantallaDetalleUsuario extends StatelessWidget {
=======
import 'package:zapcontrol/screens/pantalla_nuevo_usuario.dart';
import 'package:zapcontrol/services/servicio_auth.dart';
import 'package:zapcontrol/models/usuarios.dart';

class PantallaDetalleUsuario extends StatefulWidget {
  final int? idUsuario;
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
  final String nombre;
  final String usuario;
  final String correo;
  final String rol;
  final bool activo;
  final int ventasRegistradas;

  const PantallaDetalleUsuario({
    super.key,
<<<<<<< HEAD
    required this.nombre ,
=======
    required this.idUsuario,
    required this.nombre,
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
    required this.usuario,
    required this.correo,
    required this.rol,
    required this.activo,
    required this.ventasRegistradas,
  });

<<<<<<< HEAD
  void _mostrarAlertaEliminar(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (BuildContext context) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFFCBD5E1),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              
              Text(
                '¿Eliminar a $nombre?',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF172B4D),
                ),
              ),
              const SizedBox(height: 12),
              
              Text(
                'Se borrará su cuenta ($usuario) y ya no podrá iniciar sesión. Sus ventas y movimientos se conservan en el historial. Esta acción no se puede deshacer.',
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF60718A),
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 24),
              
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context); 
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFFEEED),
                    foregroundColor: const Color(0xFFD32F2F),
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'Sí, eliminar',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: const Color(0xFFF1F5F9),
                    foregroundColor: const Color(0xFF172B4D),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'Cancelar',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
=======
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
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
  }

  @override
  Widget build(BuildContext context) {
    const azul = Color(0xFF2875FF);
<<<<<<< HEAD
=======

>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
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
<<<<<<< HEAD
        padding: const EdgeInsets.all(16.0),
=======
        padding: const EdgeInsets.all(16),
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
        children: [
          Center(
            child: Container(
              width: 72,
              height: 72,
<<<<<<< HEAD
              decoration: BoxDecoration(
                color: const Color(0xFFE2E8F0),
=======
              decoration: const BoxDecoration(
                color: Color(0xFFE2E8F0),
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  iniciales,
                  style: const TextStyle(
<<<<<<< HEAD
                    color: Color(0xFF2875FF),
=======
                    color: azul,
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
<<<<<<< HEAD


=======
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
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
<<<<<<< HEAD

=======
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
<<<<<<< HEAD
                color: const Color(0xFFDCFCE7),
=======
                color: activo
                    ? const Color(0xFFDCFCE7)
                    : const Color(0xFFFEE2E2),
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                activo ? 'Activo' : 'Inactivo',
<<<<<<< HEAD
                style: const TextStyle(
                  color: Color(0xFF16A34A),
=======
                style: TextStyle(
                  color: activo
                      ? const Color(0xFF16A34A)
                      : const Color(0xFFDC2626),
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
<<<<<<< HEAD

=======
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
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
<<<<<<< HEAD
                _buildFilaDetalle('Contraseña', 'Definitiva'),
                const Divider(height: 24, color: Color(0xFFF1F5F9)),
                _buildFilaDetalle('Ventas registradas', '$ventasRegistradas'),
=======
                _buildFilaDetalle('Contraseña', '••••••••'),
                const Divider(height: 24, color: Color(0xFFF1F5F9)),
                _buildFilaDetalle(
                  'Ventas registradas',
                  '${widget.ventasRegistradas}',
                ),
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
              ],
            ),
          ),
          const SizedBox(height: 24),
<<<<<<< HEAD


          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
              },
=======
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _editarUsuario,
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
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
<<<<<<< HEAD
          const SizedBox(height: 12),

          SizedBox(
            width: double.infinity,
            child: TextButton(
              onPressed: () {
              },
              style: TextButton.styleFrom(
                backgroundColor: const Color(0xFFF1F5F9),
                foregroundColor: const Color(0xFF172B4D),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                'Cambiar contraseña',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),

          SizedBox(
            width: double.infinity,
            child: TextButton(
              onPressed: () => _mostrarAlertaEliminar(context),
              style: TextButton.styleFrom(
                backgroundColor: const Color(0xFFFFEEED),
                foregroundColor: const Color(0xFFD32F2F),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                'Eliminar usuario',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
=======
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
        ],
      ),
    );
  }

<<<<<<< HEAD
  Widget _buildFilaDetalle(String label, String valor, {bool esDestacado = false}) {
=======
  Widget _buildFilaDetalle(
    String label,
    String valor, {
    bool esDestacado = false,
  }) {
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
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
<<<<<<< HEAD
}
=======
}
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
