import 'package:zapcontrol/models/color_producto.dart';
import 'package:zapcontrol/models/producto.dart';

class Venta {
  final Producto producto;
  final ColorProducto color;
  final int idVariante;
  int cantidad;
  String talla;

  Venta({
    required this.producto,
    required this.color,
    required this.idVariante,
    required this.cantidad,
    required this.talla,
  });
}
=======
    required this.cantidad,
    required this.talla
  });
}
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
