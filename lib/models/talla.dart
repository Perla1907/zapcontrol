class Talla {
  final int idTalla;
  final String talla;

  Talla({
    required this.idTalla,
    required this.talla,
  });

  factory Talla.fromJson(Map<String, dynamic> json) {
    return Talla(
      idTalla: json['idTalla'],
      talla: json['talla'].toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'talla': talla,
    };
  }
}