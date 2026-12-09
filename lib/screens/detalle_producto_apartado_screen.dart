
import 'package:flutter/material.dart';
<<<<<<< HEAD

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
=======
import 'package:zapcontrol/core/style_colors.dart';
import 'package:zapcontrol/data/carrito_apartado_data.dart';
import 'package:zapcontrol/models/detalle_apartado_nuevo.dart';
import 'package:zapcontrol/models/producto.dart';
import 'package:zapcontrol/models/producto_color.dart';
import 'package:zapcontrol/models/producto_talla.dart';

class DetalleProductoApartadoScreen extends StatefulWidget {
  final Producto producto;
  final ProductoColor productoColor;
>>>>>>> origin/feature/david-ventas-apartados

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
<<<<<<< HEAD
  late ColorProducto presentacionSeleccionada;

  ColorCatalogo? colorSeleccionado;

=======
  late ProductoColor colorSeleccionado;
>>>>>>> origin/feature/david-ventas-apartados
  late String tallaSeleccionada;

  int cantidad = 1;

  @override
  void initState() {
    super.initState();

<<<<<<< HEAD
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
=======
    colorSeleccionado = widget.productoColor;

    tallaSeleccionada = colorSeleccionado.tallas.isNotEmpty
        ? colorSeleccionado.tallas.first.talla
        : '';
  }

  ProductoTalla? get tallaActual {
    for (final talla in colorSeleccionado.tallas) {
      if (talla.talla == tallaSeleccionada) {
        return talla;
>>>>>>> origin/feature/david-ventas-apartados
      }
    }

    return null;
  }

<<<<<<< HEAD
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
=======
  void _agregarApartado() {
    final talla = tallaActual;

    if (talla == null || talla.stock <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Esta talla no tiene existencias disponibles'),
>>>>>>> origin/feature/david-ventas-apartados
        ),
      );
      return;
    }

<<<<<<< HEAD
    if (variante == null || variante.stock <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Esta talla no tiene existencias disponibles',
          ),
=======
    if (cantidad > talla.stock) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('La cantidad supera las existencias disponibles'),
>>>>>>> origin/feature/david-ventas-apartados
        ),
      );
      return;
    }

<<<<<<< HEAD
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
=======
    if (talla.idVariante == null || talla.idVariante! <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'No se encontró la variante del producto. Verifica sus datos.',
>>>>>>> origin/feature/david-ventas-apartados
          ),
        ),
      );
      return;
    }

    CarritoApartadoData.agregar(
      DetalleApartadoNuevo(
        producto: widget.producto,
<<<<<<< HEAD
        colorProducto: presentacionSeleccionada,
        color: color,
        variante: variante,
=======
        color: colorSeleccionado,
        talla: talla,
>>>>>>> origin/feature/david-ventas-apartados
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

<<<<<<< HEAD
    final variante = tallaActual;
    final stock = variante?.stock ?? 0;
=======
    final talla = tallaActual;
    final stock = talla?.stock ?? 0;
>>>>>>> origin/feature/david-ventas-apartados

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leadingWidth: 40,
        titleSpacing: 0,
        leading: IconButton(
<<<<<<< HEAD
          onPressed: () => Navigator.pop(context),
=======
          onPressed: () {
            Navigator.pop(context);
          },
>>>>>>> origin/feature/david-ventas-apartados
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
<<<<<<< HEAD
            // Imagen de la presentación seleccionada.
=======
            // Imagen del producto
>>>>>>> origin/feature/david-ventas-apartados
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
<<<<<<< HEAD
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
=======
              child: Center(
                child: Image.asset(
                  'assets/images/${colorSeleccionado.imagen}',
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.image_not_supported,
                      size: 50,
                      color: Colors.grey,
                    );
                  },
                ),
>>>>>>> origin/feature/david-ventas-apartados
              ),
            ),

            const SizedBox(height: 16),

<<<<<<< HEAD
            // Nombre del producto.
=======
            // Nombre del producto
>>>>>>> origin/feature/david-ventas-apartados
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

<<<<<<< HEAD
            // Precio y disponibilidad.
=======
            // Precio y disponibilidad
>>>>>>> origin/feature/david-ventas-apartados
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

<<<<<<< HEAD
            // Colores disponibles.
=======
            // Colores disponibles
>>>>>>> origin/feature/david-ventas-apartados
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
<<<<<<< HEAD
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
=======
                children: widget.producto.colores.map((colorObj) {
                  final bool isColorSelected =
                      colorObj == colorSeleccionado;
>>>>>>> origin/feature/david-ventas-apartados

                  return GestureDetector(
                    onTap: () {
                      setState(() {
<<<<<<< HEAD
                        tallaSeleccionada = varianteObj.talla;
=======
                        colorSeleccionado = colorObj;

                        tallaSeleccionada =
                            colorObj.tallas.isNotEmpty
                                ? colorObj.tallas.first.talla
                                : '';

>>>>>>> origin/feature/david-ventas-apartados
                        cantidad = 1;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(
<<<<<<< HEAD
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: seleccionado
=======
                        horizontal: 14,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: isColorSelected
>>>>>>> origin/feature/david-ventas-apartados
                            ? Colors.blue.shade50
                            : Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
<<<<<<< HEAD
                          color: seleccionado
=======
                          color: isColorSelected
>>>>>>> origin/feature/david-ventas-apartados
                              ? Colors.blue.shade300
                              : Colors.transparent,
                        ),
                      ),
                      child: Text(
<<<<<<< HEAD
                        varianteObj.talla,
                        style: TextStyle(
                          color: seleccionado
=======
                        colorObj.color,
                        style: TextStyle(
                          color: isColorSelected
>>>>>>> origin/feature/david-ventas-apartados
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

<<<<<<< HEAD
            // Cantidad.
=======
            // Tallas disponibles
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
                children: colorSeleccionado.tallas.map((tallaObj) {
                  final bool isSelected =
                      tallaObj.talla == tallaSeleccionada;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        tallaSeleccionada = tallaObj.talla;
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
                        color: isSelected
                            ? Colors.blue.shade50
                            : Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isSelected
                              ? Colors.blue.shade300
                              : Colors.transparent,
                        ),
                      ),
                      child: Text(
                        tallaObj.talla,
                        style: TextStyle(
                          color: isSelected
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

            // Cantidad
>>>>>>> origin/feature/david-ventas-apartados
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
<<<<<<< HEAD
                  child: const Icon(Icons.remove, size: 20),
=======
                  child: const Icon(
                    Icons.remove,
                    size: 20,
                  ),
>>>>>>> origin/feature/david-ventas-apartados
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
<<<<<<< HEAD
                  child: const Icon(Icons.add, size: 20),
=======
                  child: const Icon(
                    Icons.add,
                    size: 20,
                  ),
>>>>>>> origin/feature/david-ventas-apartados
                ),
              ],
            ),

            const SizedBox(height: 24),

<<<<<<< HEAD
            // Información adicional.
=======
            // Información adicional
>>>>>>> origin/feature/david-ventas-apartados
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
<<<<<<< HEAD
                    '${widget.producto.stockTotal} pzas',
=======
                    '${colorSeleccionado.stockTotal} pzas',
>>>>>>> origin/feature/david-ventas-apartados
                  ),

                  const Divider(
                    height: 24,
                    color: Colors.grey,
                  ),

                  _buildDetailRow(
<<<<<<< HEAD
                    'Stock ${colorSeleccionado?.nombre ?? ''} - '
                    'Talla $tallaSeleccionada',
=======
                    'Stock en ${colorSeleccionado.color} - Talla $tallaSeleccionada',
>>>>>>> origin/feature/david-ventas-apartados
                    '$stock pzas',
                  ),

                  const Divider(
                    height: 24,
                    color: Colors.grey,
                  ),

                  _buildDetailRow(
                    'Código de barras',
<<<<<<< HEAD
                    variante?.codigoBarras ?? '',
=======
                    talla?.codigoBarras ?? '',
>>>>>>> origin/feature/david-ventas-apartados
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

<<<<<<< HEAD
            // Botón para agregar al apartado.
=======
            // Botón para agregar al apartado
>>>>>>> origin/feature/david-ventas-apartados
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
