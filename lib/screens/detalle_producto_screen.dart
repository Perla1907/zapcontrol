
import 'package:flutter/material.dart';
import 'package:zapcontrol/core/style_colors.dart';
import 'package:zapcontrol/data/carrito_data.dart';
import 'package:zapcontrol/models/color_producto.dart';
import 'package:zapcontrol/models/producto.dart';
import 'package:zapcontrol/models/variante.dart';
import 'package:zapcontrol/models/venta.dart';
import 'package:zapcontrol/screens/venta_screen.dart';
import 'package:zapcontrol/utils/formato_precio.dart';

class DetalleProductoScreen extends StatefulWidget {
  final Producto producto;
  final ColorProducto productoColor;

  const DetalleProductoScreen({
    super.key,
    required this.producto,
    required this.productoColor,
  });

  @override
  State<DetalleProductoScreen> createState() =>
      _DetalleProductoScreenState();
}

class _DetalleProductoScreenState extends State<DetalleProductoScreen> {
  late ColorProducto colorSeleccionado;
  late String tallaSeleccionada;

  int cantidad = 1;

  @override
  void initState() {
    super.initState();

    colorSeleccionado = widget.productoColor;

    _seleccionarPrimeraTallaDisponible();
  }

  // Selecciona la primera talla que tenga existencias.
  void _seleccionarPrimeraTallaDisponible() {
    final variantesDisponibles = colorSeleccionado.variantes
        .where((variante) => variante.stock > 0)
        .toList();

    tallaSeleccionada = variantesDisponibles.isNotEmpty
        ? variantesDisponibles.first.talla
        : '';

    cantidad = 1;
  }

  // Busca la variante correspondiente a la talla seleccionada.
  Variante get tallaActual {
    return colorSeleccionado.variantes.firstWhere(
      (variante) => variante.talla == tallaSeleccionada,
      orElse: () => Variante(
        idVariante: 0,
        idTalla: 0,
        talla: '',
        stock: 0,
        codigoBarras: '',
      ),
    );
  }

  // Convierte un hexadecimal en un color de Flutter.
  Color _colorDesdeHex(String hex) {
    final valor = int.tryParse(
      hex.replaceFirst('#', ''),
      radix: 16,
    );

    if (valor == null) {
      return Colors.grey;
    }

    return Color(0xFF000000 | valor);
  }

  // Cambia la presentación seleccionada.
  void _seleccionarColor(ColorProducto color) {
    setState(() {
      colorSeleccionado = color;
      _seleccionarPrimeraTallaDisponible();
    });
  }

  // Agrega el producto al carrito.
  void _agregarAlCarrito() {
    if (tallaActual.stock <= 0) {
      return;
    }

    if (cantidad > tallaActual.stock) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No hay suficientes existencias.'),
        ),
      );
      return;
    }

    setState(() {
      CarritoData.carrito.add(
        Venta(
          producto: widget.producto,
          cantidad: cantidad,
          color: colorSeleccionado,
          talla: tallaActual.talla,
        ),
      );
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Producto agregado a la venta'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bgColor =
        StyleColors.categoriaFondo[widget.producto.categoria] ??
            Colors.grey.shade100;

    final txtColor =
        StyleColors.categoriaTexto[widget.producto.categoria] ??
            Colors.grey.shade700;

    // Cada presentación tiene un solo color.
    final nombreColor = colorSeleccionado.color.nombre;

    // Verificar si la presentación tiene existencias.
    final tieneStock = colorSeleccionado.variantes.any(
      (variante) => variante.stock > 0,
    );

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leadingWidth: 40,
        titleSpacing: 0,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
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
        actions: [
          Stack(
            children: [
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => VentaScreen(),
                    ),
                  );
                },
                icon: const Icon(Icons.shopping_cart_outlined),
                iconSize: 35,
              ),
              Positioned(
                bottom: 30,
                left: 23,
                child: Container(
                  width: 15,
                  height: 15,
                  decoration: BoxDecoration(
                    color: Colors.red.shade400,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: Text(
                      '${CarritoData.carrito.length}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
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
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Center(
                child: Image.network(
                  colorSeleccionado.imagen,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.image_not_supported);
                  },
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Nombre y SKU.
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
                  formatearPrecio(widget.producto.precio),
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
                    color: tieneStock
                        ? Colors.green.shade50
                        : Colors.red.shade50,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    tieneStock ? 'En existencia' : 'Agotado',
                    style: TextStyle(
                      color: tieneStock ? Colors.green : Colors.red,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),
            
            // Selector de colores.
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: widget.producto.colores.map((colorObj) {
                  final isColorSelected =
                      colorObj.idColorProducto ==
                          colorSeleccionado.idColorProducto;

                  final colorFondo = _colorDesdeHex(
                    colorObj.color.codigoHex,
                  );

                  return GestureDetector(
                    onTap: () => _seleccionarColor(colorObj),
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: colorFondo,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isColorSelected
                              ? Colors.blue.shade300
                              : Colors.grey.shade300,
                          width: isColorSelected ? 2 : 1,
                        ),
                      ),
                      child: Text(
                        colorObj.color.nombre,
                        style: TextStyle(
                          color: colorFondo.computeLuminance() < 0.5
                              ? Colors.white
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

            if (tieneStock)
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: colorSeleccionado.variantes
                      .where((variante) => variante.stock > 0)
                      .map((variante) {
                    final isSelected =
                        variante.talla == tallaSeleccionada;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          tallaSeleccionada = variante.talla;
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
                          variante.talla,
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
              )
            else
              const Text(
                'Agotado',
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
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
                  onPressed: tieneStock &&
                          tallaActual.stock > cantidad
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

            // Detalles técnicos.
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                children: [
                  _buildDetailRow(
                    'Existencia total (Global)',
                    '${widget.producto.stockTotal} pzas',
                  ),

                  const Divider(height: 24, color: Colors.grey),

                  _buildDetailRow(
                    'Stock en $nombreColor - Talla $tallaSeleccionada',
                    '${tallaActual.stock} pzas',
                  ),

                  const Divider(height: 24, color: Colors.grey),

                  _buildDetailRow(
                    'Código de barras',
                    tallaActual.codigoBarras.isEmpty
                        ? 'No disponible'
                        : tallaActual.codigoBarras,
                  ),

                  const Divider(height: 24, color: Colors.grey),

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

            // Agregar a la venta.
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: tieneStock && tallaActual.stock > 0
                    ? _agregarAlCarrito
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: StyleColors.resaltado,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Agregar a una venta',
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

  // Widget auxiliar para mostrar información.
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
