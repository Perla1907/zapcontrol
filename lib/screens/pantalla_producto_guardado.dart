<<<<<<< HEAD
=======

>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:zapcontrol/models/producto.dart';
import 'package:zapcontrol/widgets/codigo_barras.dart';

const Color _azul = Color(0xFF2F5FE3);
const Color _gris = Color(0xFFEEF1F6);
const Color _borde = Color(0xFFDDE3EC);
const Color _textoSuave = Color(0xFF5B6577);

class PantallaProductoGuardado extends StatelessWidget {
  final Producto producto;

<<<<<<< HEAD
  const PantallaProductoGuardado({super.key, required this.producto});

  @override
  Widget build(BuildContext context) {
    // Contar todas las tallas de las presentaciones.
    final int n = producto.colores.fold<int>(
      0,
      (total, presentacion) => total + presentacion.tallas.length,
    );

    // Calcular las existencias totales.
    final int totalPares = producto.colores.fold<int>(
      0,
      (total, presentacion) => total + presentacion.stockTotal,
=======
  const PantallaProductoGuardado({
    super.key,
    required this.producto,
  });

  @override
  Widget build(BuildContext context) {
    // Contar todas las variantes de las presentaciones.
    final n = producto.colores.fold<int>(
      0,
      (total, presentacion) =>
          total + presentacion.variantes.length,
    );

    // Calcular las existencias totales.
    final totalPares = producto.colores.fold<int>(
      0,
      (total, presentacion) =>
          total +
          presentacion.variantes.fold<int>(
            0,
            (subtotal, variante) => subtotal + variante.stock,
          ),
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
    );

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          'Producto guardado',
<<<<<<< HEAD
          style: TextStyle(fontWeight: FontWeight.bold),
=======
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
<<<<<<< HEAD
=======
          // Información general del producto.
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
          Row(
            children: [
              const CircleAvatar(
                radius: 22,
                backgroundColor: Color(0xFFE3F5EA),
<<<<<<< HEAD
                child: Icon(Icons.check, color: Color(0xFF2E9E5B)),
              ),
              const SizedBox(width: 14),
=======
                child: Icon(
                  Icons.check,
                  color: Color(0xFF2E9E5B),
                ),
              ),

              const SizedBox(width: 14),

>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${producto.marca} ${producto.modelo}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
<<<<<<< HEAD
                    Text(
                      '$n ${n == 1 ? 'variante' : 'variantes'} · $totalPares pares',
                      style: const TextStyle(color: _textoSuave, fontSize: 13),
                    ),
                    Text(
                      'SKU ${producto.sku}',
                      style: const TextStyle(color: _textoSuave, fontSize: 13),
=======

                    Text(
                      '$n ${n == 1 ? 'variante' : 'variantes'} · '
                      '$totalPares pares',
                      style: const TextStyle(
                        color: _textoSuave,
                        fontSize: 13,
                      ),
                    ),

                    Text(
                      'SKU ${producto.sku}',
                      style: const TextStyle(
                        color: _textoSuave,
                        fontSize: 13,
                      ),
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
                    ),
                  ],
                ),
              ),
            ],
          ),
<<<<<<< HEAD
          const SizedBox(height: 24),
          const Text(
            'Presentaciones registradas',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 12),

          ...producto.colores.map((presentacion) {
            final nombreColor = presentacion.color;
=======

          const SizedBox(height: 24),

          const Text(
            'Presentaciones registradas',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),

          const SizedBox(height: 12),

          // Recorrer las presentaciones del producto.
          ...producto.colores.map((presentacion) {
            // Cada presentación tiene un solo color.
            final nombreColor = presentacion.color.nombre;
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5

            return Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: _borde),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
<<<<<<< HEAD
=======
                  // Fotografía y color.
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          presentacion.imagen,
                          width: 105,
                          height: 105,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 105,
                              height: 105,
                              color: _gris,
                              child: const Icon(
                                Icons.image_not_supported_outlined,
                                color: _textoSuave,
                                size: 32,
                              ),
                            );
                          },
                        ),
                      ),
<<<<<<< HEAD
                      const SizedBox(width: 14),
=======

                      const SizedBox(width: 14),

>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Color',
                              style: TextStyle(
                                color: _textoSuave,
                                fontSize: 12,
                              ),
                            ),
<<<<<<< HEAD
                            const SizedBox(height: 4),
=======

                            const SizedBox(height: 4),

>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
                            Text(
                              nombreColor,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
<<<<<<< HEAD
                            const SizedBox(height: 8),
                            Text(
                              '${presentacion.tallas.length} tallas',
=======

                            const SizedBox(height: 8),

                            Text(
                              '${presentacion.variantes.length} tallas',
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
                              style: const TextStyle(
                                color: _textoSuave,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
<<<<<<< HEAD
                  const SizedBox(height: 16),
                  const Divider(color: _borde),
                  const Text(
                    'Variantes',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                  const SizedBox(height: 10),

                  ...presentacion.tallas.map((variante) {
=======

                  const SizedBox(height: 16),

                  const Divider(color: _borde),

                  const Text(
                    'Variantes',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Mostrar cada talla de la presentación.
                  ...presentacion.variantes.map((variante) {
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: _gris,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
<<<<<<< HEAD
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
=======
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
                            children: [
                              Text(
                                'Talla ${variante.talla}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
<<<<<<< HEAD
                              Text(
                                '${variante.stock} pares',
                                style: const TextStyle(color: _textoSuave),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
=======

                              Text(
                                '${variante.stock} pares',
                                style: const TextStyle(
                                  color: _textoSuave,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 12),

>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
                          const Text(
                            'Código de barras',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
<<<<<<< HEAD
                          const SizedBox(height: 10),
                          Center(
                            child: CodigoBarras(ean13: variante.codigoBarras),
                          ),
                          const SizedBox(height: 18),
=======

                          const SizedBox(height: 10),

                          Center(
                            child: CodigoBarras(
                              ean13: variante.codigoBarras,
                            ),
                          ),

                          const SizedBox(height: 18),

>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
                          const Text(
                            'Código QR',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
<<<<<<< HEAD
                          const SizedBox(height: 8),
=======

                          const SizedBox(height: 8),

>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
                          Center(
                            child: QrImageView(
                              data: variante.codigoBarras,
                              version: QrVersions.auto,
                              size: 140,
                              backgroundColor: Colors.white,
<<<<<<< HEAD
                              errorCorrectionLevel: QrErrorCorrectLevel.M,
                            ),
                          ),
                          const SizedBox(height: 8),
=======
                              errorCorrectionLevel:
                                  QrErrorCorrectLevel.M,
                            ),
                          ),

                          const SizedBox(height: 8),

>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
                          Center(
                            child: Text(
                              variante.codigoBarras,
                              style: const TextStyle(
                                letterSpacing: 2,
                                color: _textoSuave,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            );
          }),

          const SizedBox(height: 8),
<<<<<<< HEAD
=======

          // Botón de impresión.
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
          SizedBox(
            height: 56,
            child: FilledButton(
              onPressed: () {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      content: Text(
                        'Se prepararon $n etiquetas para imprimir.',
                      ),
                    ),
                  );
              },
              style: FilledButton.styleFrom(
                backgroundColor: _azul,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                'Imprimir $n ${n == 1 ? 'etiqueta' : 'etiquetas'}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
<<<<<<< HEAD
          const SizedBox(height: 10),
=======

          const SizedBox(height: 10),

>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Registrar otro producto'),
          ),
        ],
      ),
    );
  }
}
