
import 'package:flutter/material.dart';

import 'package:zapcontrol/core/style_colors.dart';
import 'package:zapcontrol/data/carrito_apartado_data.dart';

import 'package:zapcontrol/models/producto.dart';
import 'package:zapcontrol/models/color_producto.dart';
import 'package:zapcontrol/models/color_catalogo.dart';
import 'package:zapcontrol/models/variante.dart';
import 'package:zapcontrol/models/detalle_apartado_nuevo.dart';

class DetalleProductoApartadoScreen extends StatefulWidget {
  final Producto producto;
  final ColorProducto productoColor;

  const DetalleProductoApartadoScreen({
    super.key,
    required this.producto,
    required this.productoColor,
  });

  @override
  State<DetalleProductoApartadoScreen> createState() =>
      _DetalleProductoApartadoScreenState();
}

class _DetalleProductoApartadoScreenState
    extends State<DetalleProductoApartadoScreen> {
  late ColorProducto presentacionSeleccionada;

  ColorCatalogo? colorSeleccionado;

  late String tallaSeleccionada;

  int cantidad = 1;

  @override
  void initState() {
    super.initState();

    presentacionSeleccionada = widget.productoColor;

    colorSeleccionado = presentacionSeleccionada.color;

    tallaSeleccionada =
        presentacionSeleccionada.variantes.isNotEmpty
            ? presentacionSeleccionada.variantes.first.talla
            : '';
  }

  // Obtener la variante correspondiente a la talla seleccionada.
  Variante? get tallaActual {
    for (final variante in presentacionSeleccionada.variantes) {
      if (variante.talla == tallaSeleccionada) {
        return variante;
      }
    }

    return null;
  }

  // Seleccionar una presentación y uno de sus colores.
  void _seleccionarColor(
    ColorProducto presentacion,
    ColorCatalogo color,
  ) {
    setState(() {
      presentacionSeleccionada = presentacion;
      colorSeleccionado = color;

      tallaSeleccionada = presentacion.variantes.isNotEmpty
          ? presentacion.variantes.first.talla
          : '';

      cantidad = 1;
    });
  }

  // Agregar el producto al carrito de apartados.
  void _agregarApartado() {
    final variante = tallaActual;
    final color = colorSeleccionado;

    if (color == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Selecciona un color del producto'),
        ),
      );
      return;
    }

    if (variante == null || variante.stock <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Esta talla no tiene existencias disponibles',
          ),
        ),
      );
      return;
    }

    if (cantidad > variante.stock) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'La cantidad supera las existencias disponibles',
          ),
        ),
      );
      return;
    }

    if (variante.idVariante == null ||
        variante.idVariante! <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'No se encontró la variante del producto. '
            'Verifica sus datos.',
          ),
        ),
      );
      return;
    }

    CarritoApartadoData.agregar(
      DetalleApartadoNuevo(
        producto: widget.producto,
        colorProducto: presentacionSeleccionada,
        color: color,
        variante: variante,
        cantidad: cantidad,
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Producto agregado al apartado'),
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final Color bgColor =
        StyleColors.categoriaFondo[widget.producto.categoria] ??
            Colors.grey.shade100;

    final Color txtColor =
        StyleColors.categoriaTexto[widget.producto.categoria] ??
            Colors.grey.shade700;

    final variante = tallaActual;
    final stock = variante?.stock ?? 0;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leadingWidth: 40,
        titleSpacing: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(
            Icons.arrow_back_ios_outlined,
            color: Colors.black87,
          ),
        ),
        title: const Text(
          'Detalle del producto',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Imagen de la presentación seleccionada.
            Container(
              width: double.infinity,
              height: 180,
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Colors.grey.shade200,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: presentacionSeleccionada.imagen.isNotEmpty
                    ? Image.network(
                        presentacionSeleccionada.imagen,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(
                            Icons.image_not_supported,
                            size: 50,
                            color: Colors.grey,
                          );
                        },
                      )
                    : const Icon(
                        Icons.image_not_supported,
                        size: 50,
                        color: Colors.grey,
                      ),
              ),
            ),

            const SizedBox(height: 16),

            // Nombre del producto.
            Text(
              widget.producto.modelo,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 22,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 4),

            Text(
              'SKU: ${widget.producto.sku}',
              style: TextStyle(
                color: Colors.grey.shade500,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 12),

            // Precio y disponibilidad.
            Row(
              children: [
                Text(
                  '\$${widget.producto.precio.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(width: 12),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: stock > 0
                        ? Colors.green.shade50
                        : Colors.red.shade50,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    stock > 0 ? 'En existencia' : 'Agotado',
                    style: TextStyle(
                      color: stock > 0 ? Colors.green : Colors.red,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Colores disponibles.
            const Text(
              'Colores disponibles',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 8),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (final presentacion in widget.producto.colores)
                    GestureDetector(
                      onTap: () {
                        _seleccionarColor(
                          presentacion,
                          presentacion.color,
                        );
                      },
                      child: Container(
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: presentacionSeleccionada.idColorProducto ==
                                      presentacion.idColorProducto
                              ? Colors.blue.shade50
                              : Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: presentacionSeleccionada.idColorProducto ==
                                    presentacion.idColorProducto
                                ? Colors.blue.shade300
                                : Colors.transparent,
                          ),
                        ),
                        child: Text(
                          presentacion.color.nombre,
                          style: TextStyle(
                            color: presentacionSeleccionada.idColorProducto ==
                                    presentacion.idColorProducto
                                ? Colors.blue.shade700
                                : Colors.black87,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Tallas disponibles.
            const Text(
              'Tallas disponibles',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 8),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: presentacionSeleccionada.variantes.map((varianteObj) {
                  final bool seleccionado =
                      varianteObj.talla == tallaSeleccionada;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        tallaSeleccionada = varianteObj.talla;
                        cantidad = 1;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: seleccionado
                            ? Colors.blue.shade50
                            : Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: seleccionado
                              ? Colors.blue.shade300
                              : Colors.transparent,
                        ),
                      ),
                      child: Text(
                        varianteObj.talla,
                        style: TextStyle(
                          color: seleccionado
                              ? Colors.blue.shade700
                              : Colors.black87,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 20),

            // Cantidad.
            const Text(
              'Cantidad',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 8),

            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const Text(
                  'Cantidad:',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                ElevatedButton(
                  onPressed: cantidad > 1
                      ? () {
                          setState(() {
                            cantidad--;
                          });
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(12),
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    elevation: 2,
                  ),
                  child: const Icon(Icons.remove, size: 20),
                ),

                Text(
                  '$cantidad',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    fontStyle: FontStyle.italic,
                  ),
                ),

                ElevatedButton(
                  onPressed: cantidad < stock
                      ? () {
                          setState(() {
                            cantidad++;
                          });
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(12),
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    elevation: 2,
                  ),
                  child: const Icon(Icons.add, size: 20),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Información adicional.
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Colors.grey.shade200,
                ),
              ),
              child: Column(
                children: [
                  _buildDetailRow(
                    'Existencia total (Global)',
                    '${widget.producto.stockTotal} pzas',
                  ),

                  const Divider(
                    height: 24,
                    color: Colors.grey,
                  ),

                  _buildDetailRow(
                    'Stock ${colorSeleccionado?.nombre ?? ''} - '
                    'Talla $tallaSeleccionada',
                    '$stock pzas',
                  ),

                  const Divider(
                    height: 24,
                    color: Colors.grey,
                  ),

                  _buildDetailRow(
                    'Código de barras',
                    variante?.codigoBarras ?? '',
                  ),

                  const Divider(
                    height: 24,
                    color: Colors.grey,
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Categoría',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                      ),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: bgColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          widget.producto.categoria,
                          style: TextStyle(
                            color: txtColor,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Botón para agregar al apartado.
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: stock > 0 ? _agregarApartado : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: StyleColors.resaltado,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: Colors.grey.shade300,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Agregar al apartado',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 14,
          ),
        ),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
              color: Colors.black87,
            ),
          ),
        ),
      ],
    );
  }
}
