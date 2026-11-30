class ColorCatalogo {
  final int idColor;
  final String nombre;
  final String codigoHex;

  ColorCatalogo({
    required this.idColor,
    required this.nombre,
    required this.codigoHex,
  });

  factory ColorCatalogo.fromJson(Map<String, dynamic> json) {
    return ColorCatalogo(
      idColor: json['idColor'],
      nombre: json['nombre'],
      codigoHex: json['codigoHex'],
    );
  }

  ColorCatalogo.nuevo({
    required this.idColor,
    required this.nombre,
    required this.codigoHex,
  });
}