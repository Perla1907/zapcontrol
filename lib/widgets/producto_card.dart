import 'package:flutter/material.dart';
import 'package:zapcontrol/core/style_colors.dart';
import 'package:zapcontrol/models/producto.dart';
import 'package:zapcontrol/models/color_producto.dart';
import 'package:zapcontrol/screens/detalle_producto_screen.dart';
import 'package:zapcontrol/utils/formato_precio.dart';

class ProductoCard extends StatelessWidget {
  final Producto producto;
  final ColorProducto colorProducto;

  const ProductoCard({
    super.key,
    required this.producto,
    required this.colorProducto,
  });

  // Calculamos el stock sumando todas las variantes del color.
  int get stockTotal {
    return colorProducto.variantes.fold(
      0,
      (total, variante) => total + variante.stock,
    );
  }

  @override
  Widget build(BuildContext context) {
    // Obtener el nombre del color de esta presentación.
    final nombreColor = colorProducto.color.nombre;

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
          border: Border.all(
            color: Colors.grey.shade200,
          ),
        ),
        child: Row(
          children: [
            // Imagen del producto desde Cloudinary.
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
                    return const Icon(
                      Icons.image_not_supported,
                    );
                  },
                ),
              ),
            ),

            const SizedBox(width: 12),

            // Información del producto.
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
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 13,
                    ),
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
                              color: StyleColors.categoriaFondo[
                                  producto.categoria],
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              producto.categoria,
                              style: TextStyle(
                                color: StyleColors.categoriaTexto[
                                    producto.categoria],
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
}