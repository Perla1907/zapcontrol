class Usuarios {
  final int? idUsuario;
<<<<<<< HEAD
  final String usuario;
  final String correo;
  final String password;
=======
  final String noUsuario;
  final String usuario;
  final String correo;
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
  final String nombre;
  final String rol;
  final bool activo;
  final int? ventasRegistradas;
<<<<<<< HEAD

  const Usuarios({
    this.idUsuario,
    required this.usuario,
    required this.correo,
    required this.password,
=======
  final String? password;

  const Usuarios({
    this.idUsuario,
    this.noUsuario = '',
    required this.usuario,
    required this.correo,
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
    required this.nombre,
    required this.rol,
    required this.activo,
    this.ventasRegistradas,
<<<<<<< HEAD
  });
}
=======
    this.password,
  });

  factory Usuarios.fromJson(Map<String, dynamic> json) {
    return Usuarios(
      idUsuario: json['idUsuario'],
      noUsuario: json['noUsuario'] ?? '',
      usuario: json['usuario'] ?? '',
      correo: json['correo'] ?? '',
      nombre: json['nombreCompleto'] ?? '',
      rol: json['rol'] ?? '',
      activo: json['estado'] == 'Activo',
    );
  }
}
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
