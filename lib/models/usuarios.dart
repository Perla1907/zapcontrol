class Usuarios {
  final int? idUsuario;
  final String noUsuario;
  final String usuario;
  final String correo;
  final String nombre;
  final String rol;
  final bool activo;
  final int? ventasRegistradas;
  final String? password;

  const Usuarios({
    this.idUsuario,
    this.noUsuario = '',
    required this.usuario,
    required this.correo,
    required this.nombre,
    required this.rol,
    required this.activo,
    this.ventasRegistradas,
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