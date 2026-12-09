import 'package:flutter/material.dart';
import 'package:zapcontrol/screens/pantalla_detalle_usuario.dart';

class TarjetaListaUsuario extends StatelessWidget {
  final String nombre;
  final String usuario;
  final String correo;
  final String rol;
  final bool activo;
  final int ventasRegistradas;
  final ValueChanged<bool>? onEstadoChanged;
<<<<<<< HEAD

  const TarjetaListaUsuario({
    super.key,
=======
  final int? idUsuario;

  const TarjetaListaUsuario({
    super.key,
    this.idUsuario,
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
    required this.nombre,
    required this.usuario,
    required this.correo,
    required this.rol,
    required this.activo,
    required this.ventasRegistradas,
    this.onEstadoChanged,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PantallaDetalleUsuario(
<<<<<<< HEAD
=======
              idUsuario: idUsuario,
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
              nombre: nombre,
              usuario: usuario,
              correo: correo,
              rol: rol,
              activo: activo,
              ventasRegistradas: ventasRegistradas,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
<<<<<<< HEAD
          border: Border.all(color: const Color(0xFFFDCE5F2)),
=======
          border: Border.all(color: const Color(0xFFDCE5F2)),
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
        ),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
<<<<<<< HEAD
                  color: const Color(0xFFFEDF2F8),
=======
                  color: const Color(0xFFEDF2F8),
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.person_outlined,
                  color: Color(0xFF243955),
                ),
              ),
<<<<<<< HEAD
              const SizedBox(width: 12),
=======

              const SizedBox(width: 12),

>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      nombre,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Color(0xFF172B4D),
                      ),
                    ),
<<<<<<< HEAD
                    const SizedBox(height: 4),
=======

                    const SizedBox(height: 4),

>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
                    Text(
                      correo,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF60718A),
                      ),
                    ),
                  ],
                ),
              ),
<<<<<<< HEAD
              // 👇 AQUÍ ESTÁ DE NUEVO TU BOTÓN (SWITCH)
=======

>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
              Switch(
                value: activo,
                onChanged: onEstadoChanged,
                activeColor: const Color(0xFF2196F3),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
