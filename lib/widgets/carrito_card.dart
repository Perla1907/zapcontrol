import 'package:flutter/material.dart';
import 'package:zapcontrol/core/style_colors.dart';
<<<<<<< HEAD
import 'package:zapcontrol/models/venta.dart';
import 'package:zapcontrol/data/carrito_data.dart';
import 'package:zapcontrol/screens/detalle_producto_screen.dart';
import 'package:zapcontrol/utils/formato_precio.dart';

class CarritoCard extends StatefulWidget {
  final Venta venta;
  final VoidCallback? onCantidadCambiada;

  const CarritoCard({super.key, required this.venta, this.onCantidadCambiada});

  @override
  State<CarritoCard> createState() => _CarritoCardState();
}

class _CarritoCardState extends State<CarritoCard> {
<<<<<<< HEAD
  late int cantidad;

  int get stockDisponible {
    final indice = widget.venta.color.variantes.indexWhere(
      (variante) => variante.idVariante == widget.venta.idVariante,
    );

    if (indice == -1) return 0;

    return widget.venta.color.variantes[indice].stock;
  }

  @override
  void initState() {
    super.initState();
    cantidad = widget.venta.cantidad;
  }

  @override
  void didUpdateWidget(covariant CarritoCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    cantidad = widget.venta.cantidad;
  }

  void _cambiarCantidad(int cambio) {
    final nuevaCantidad = cantidad + cambio;

    if (nuevaCantidad < 1) return;

    if (nuevaCantidad > stockDisponible) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'No hay suficientes existencias para agregar otro par.',
          ),
        ),
      );
      return;
    }

    setState(() {
      cantidad = nuevaCantidad;
      widget.venta.cantidad = nuevaCantidad;
    });

    widget.onCantidadCambiada?.call();
  }

  void _eliminarProducto() {
    CarritoData.eliminar(widget.venta.idVariante);

    widget.onCantidadCambiada?.call();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Producto eliminado del carrito.'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final producto = widget.venta.producto;
    final colorProducto = widget.venta.color;
    final subtotal = producto.precio * cantidad;

    return InkWell(
      borderRadius: BorderRadius.circular(16),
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
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          children: [
<<<<<<< HEAD
=======
            // Imagen o contenedor del producto
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: StyleColors.fondo,
                borderRadius: BorderRadius.circular(12),
              ),
<<<<<<< HEAD
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  colorProducto.imagen,
                  width: 70,
                  height: 70,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.image_not_supported,
                      color: Colors.grey,
                    );
                  },
                ),
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
<<<<<<< HEAD
                  Text(
                    '${producto.marca} ${colorProducto.color.nombre}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: 2),

                  Text(
                    producto.modelo,
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: 3),

                  Text(
                    'Talla: ${widget.venta.talla}',
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    formatearPrecio(producto.precio),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),

                  const SizedBox(height: 3),

                  Row(
                    children: [
                      const Text(
                        'Cantidad:',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(width: 4),

                      IconButton(
                        onPressed: cantidad > 1
                            ? () => _cambiarCantidad(-1)
                            : null,
                        icon: const Icon(Icons.remove),
                        style: IconButton.styleFrom(
                          shape: const CircleBorder(),
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          disabledBackgroundColor: Colors.grey.shade300,
                          disabledForegroundColor: Colors.grey,
                          minimumSize: const Size(34, 34),
                          padding: EdgeInsets.zero,
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: Text(
                          '$cantidad',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 17,
                          ),
                        ),
                      ),

                      IconButton(
                        onPressed: cantidad < stockDisponible
                            ? () => _cambiarCantidad(1)
                            : null,
                        icon: const Icon(Icons.add),
                        style: IconButton.styleFrom(
                          shape: const CircleBorder(),
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          disabledBackgroundColor: Colors.grey.shade300,
                          disabledForegroundColor: Colors.grey,
                          minimumSize: const Size(34, 34),
                          padding: EdgeInsets.zero,
                        ),
                      ),
                    ],
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
                  ),

                  const SizedBox(height: 2),

                  Text(
                    'Subtotal: ${formatearPrecio(subtotal)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 4),

            // Botón para eliminar el producto.
            IconButton(
              onPressed: _eliminarProducto,
              tooltip: 'Eliminar producto',
              icon: const Icon(
                Icons.delete_outline,
                color: Colors.red,
                size: 26,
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
