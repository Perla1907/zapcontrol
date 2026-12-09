import 'package:flutter/material.dart';
import 'package:zapcontrol/core/style_colors.dart';
import 'package:zapcontrol/models/producto.dart';
<<<<<<< HEAD
import 'package:zapcontrol/models/producto_color.dart';
=======
import 'package:zapcontrol/models/color_producto.dart';
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
import 'package:zapcontrol/screens/detalle_producto_screen.dart';
import 'package:zapcontrol/utils/formato_precio.dart';

class ProductoCard extends StatelessWidget {
  final Producto producto;
<<<<<<< HEAD
  final ProductoColor colorProducto;
=======
  final ColorProducto colorProducto;
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5

  const ProductoCard({
    super.key,
    required this.producto,
    required this.colorProducto,
  });

<<<<<<< HEAD
  // Calculamos el stock sumando todas las tallas.
  int get stockTotal {
    return colorProducto.stockTotal;
=======
  // Calculamos el stock sumando todas las variantes del color.
  int get stockTotal {
    return colorProducto.variantes.fold(
      0,
      (total, variante) => total + variante.stock,
    );
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
  }

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    final nombreColor = colorProducto.color;
=======
    // Obtener el nombre del color de esta presentación.
    final nombreColor = colorProducto.color.nombre;
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetalleProductoScreen(
              producto: producto,
              productoColor: colorProducto,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          borderRadius: BorderRadius.circular(16),
<<<<<<< HEAD
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          children: [
            // Imagen del producto.
=======
          border: Border.all(
            color: Colors.grey.shade200,
          ),
        ),
        child: Row(
          children: [
            // Imagen del producto desde Cloudinary.
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: StyleColors.fondo,
                borderRadius: BorderRadius.circular(12),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  colorProducto.imagen,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
<<<<<<< HEAD
                    return const Icon(Icons.image_not_supported);
=======
                    return const Icon(
                      Icons.image_not_supported,
                    );
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
                  },
                ),
              ),
            ),

            const SizedBox(width: 12),

<<<<<<< HEAD
=======
            // Información del producto.
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${producto.marca} $nombreColor',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),

                  const SizedBox(height: 2),

                  Text(
                    producto.modelo,
<<<<<<< HEAD
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
=======
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 13,
                    ),
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
                  ),

                  const SizedBox(height: 4),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        formatearPrecio(producto.precio),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),

                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
<<<<<<< HEAD
                              color: StyleColors
                                  .categoriaFondo[producto.categoria],
=======
                              color: StyleColors.categoriaFondo[
                                  producto.categoria],
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              producto.categoria,
                              style: TextStyle(
<<<<<<< HEAD
                                color: StyleColors
                                    .categoriaTexto[producto.categoria],
=======
                                color: StyleColors.categoriaTexto[
                                    producto.categoria],
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          const Icon(
                            Icons.chevron_right,
                            color: Colors.grey,
                            size: 18,
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),

                  Text(
                    'Stock: $stockTotal',
                    style: const TextStyle(
                      color: Colors.green,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
<<<<<<< HEAD
}
=======
}
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
