class Variante {
  final int idVariante;
  final int idTalla;
  final String talla;
  final int stock;
  final String codigoBarras;

  // Constructor normal
  Variante({
    required this.idVariante,
    required this.idTalla,
    required this.talla,
    required this.stock,
    required this.codigoBarras,
  });

  // Recibir datos desde Flask (GET)
  factory Variante.fromJson(Map<String, dynamic> json) {
    return Variante(
      idVariante: json['idVariante'],
      idTalla: json['idTalla'],
      talla: json['talla'].toString(),
      stock: json['stock'],
      codigoBarras: json['codigoBarras'],
    );
  }

  // Constructor para registrar una variante
  Variante.nueva({
    required this.idTalla,
    required this.stock,
    required this.codigoBarras,
  }) : idVariante = 0,
       talla = '';

  // Preparar datos para enviar a Flask (POST)
  Map<String, dynamic> toJson() {
    return {
      'idTalla': idTalla,
      'stock': stock,
      'codigoBarras': codigoBarras,
    };
  }
}