import 'package:flutter/material.dart';
<<<<<<< HEAD
import 'package:intl/intl.dart';
import 'package:zapcontrol/core/style_colors.dart';
import 'package:zapcontrol/services/api_service.dart';

class TicketVenta extends StatefulWidget {
  final int idVenta;

  const TicketVenta({super.key, required this.idVenta});
=======
import 'package:zapcontrol/core/style_colors.dart';
import 'package:zapcontrol/data/ticketData.dart';
import 'package:zapcontrol/widgets/navigator.dart';

class TicketVenta extends StatefulWidget {
  const TicketVenta({super.key});
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5

  @override
  State<TicketVenta> createState() => _TicketVentaState();
}

class _TicketVentaState extends State<TicketVenta> {
<<<<<<< HEAD
  late Future<Map<String, dynamic>> _ventaFuture;

  @override
  void initState() {
    super.initState();
    _cargarTicket();
  }

  void _cargarTicket() {
    _ventaFuture = ApiService.obtenerDetalleVenta(widget.idVenta);
  }

  double _dinero(dynamic valor) {
    return num.tryParse(valor?.toString() ?? '')?.toDouble() ?? 0.0;
  }

  String _formatoDinero(dynamic valor) {
    return NumberFormat.currency(
      locale: 'es_MX',
      symbol: '\$',
      decimalDigits: 2,
    ).format(_dinero(valor));
  }

  String _texto(dynamic valor) {
    if (valor == null || valor.toString().trim().isEmpty) {
      return '-';
    }

    return valor.toString();
  }

  String _formatoFecha(dynamic valor) {
    if (valor == null) return '-';

    try {
      final fecha = DateTime.parse(valor.toString()).toLocal();

      return DateFormat('dd/MM/yyyy HH:mm', 'es_MX').format(fecha);
    } catch (_) {
      return valor.toString();
    }
  }

  Future<void> _reintentar() async {
    setState(() {
      _cargarTicket();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_outlined),
        ),
        title: const Text(
          'Ticket de venta',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Actualizar ticket',
            onPressed: _reintentar,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: _ventaFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      color: Colors.red,
                      size: 45,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'No se pudo cargar el ticket.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      snapshot.error.toString(),
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: _reintentar,
                      child: const Text('Reintentar'),
                    ),
                  ],
                ),
              ),
            );
          }

          if (!snapshot.hasData) {
            return const Center(
              child: Text('No se encontró la información de la venta.'),
            );
          }

          final venta = snapshot.data!;

          final productos = (venta['productos'] as List? ?? [])
              .map((producto) => Map<String, dynamic>.from(producto as Map))
              .toList();

          final subtotal = _dinero(venta['subtotal']);
          final iva = _dinero(venta['iva']);
          final total = _dinero(venta['total']);

          return SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.all(20),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    border: Border.all(color: StyleColors.fondo, width: 3),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'ZapControl',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const Text(
                        'Calzado que te lleva más lejos',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),

                      const SizedBox(height: 15),
                      Divider(color: StyleColors.fondo),

                      datoTicket('Folio:', _texto(venta['folio'])),

                      datoTicket('Fecha:', _formatoFecha(venta['fecha'])),

                      datoTicket('Vendedor:', _texto(venta['vendedor'])),

                      datoTicket('Origen:', _texto(venta['origen'])),

                      datoTicket('Estado:', _texto(venta['estado'])),

                      const SizedBox(height: 10),
                      Divider(color: StyleColors.fondo),
                      const SizedBox(height: 10),

                      const Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: Text(
                              'Producto',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Importe',
                              textAlign: TextAlign.right,
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      if (productos.isEmpty)
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          child: Text(
                            'Esta venta no tiene productos registrados.',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.grey),
                          ),
                        ),

                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: productos.length,
                        itemBuilder: (context, index) {
                          final producto = productos[index];

                          final marca = _texto(producto['marca']);
                          final modelo = _texto(producto['modelo']);
                          final color = _texto(producto['color']);
                          final talla = _texto(producto['talla']);

                          final cantidad =
                              int.tryParse(
                                producto['cantidad']?.toString() ?? '',
                              ) ??
                              0;

                          final precioUnitario = _dinero(
                            producto['precioUnitario'],
                          );

                          final descuento = _dinero(producto['descuento']);

                          final importe = producto['importe'] != null
                              ? _dinero(producto['importe'])
                              : (precioUnitario * cantidad) - descuento;

                          return Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 10,
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      flex: 3,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '$cantidad x $marca $modelo',
                                            style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            '$color · T$talla',
                                            style: const TextStyle(
                                              fontSize: 12,
                                              color: Colors.grey,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            '${_formatoDinero(precioUnitario)} c/u',
                                            style: const TextStyle(
                                              fontSize: 12,
                                              color: Colors.grey,
                                            ),
                                          ),
                                          if (descuento > 0)
                                            Text(
                                              'Descuento: ${_formatoDinero(descuento)}',
                                              style: const TextStyle(
                                                fontSize: 12,
                                                color: Colors.red,
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: Text(
                                        _formatoDinero(importe),
                                        textAlign: TextAlign.right,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Divider(color: Colors.grey.shade300),
                            ],
                          );
                        },
                      ),

                      const SizedBox(height: 15),
                      Divider(color: StyleColors.fondo),

                      datoTicket('Subtotal:', _formatoDinero(subtotal)),

                      datoTicket('IVA (16%):', _formatoDinero(iva)),

                      const SizedBox(height: 10),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total:',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            _formatoDinero(total),
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),
                      Divider(color: StyleColors.fondo),
                      const SizedBox(height: 20),

                      const Text(
                        '¡Gracias por tu compra!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 5),

                      const Text(
                        'Calidad y estilo en cada paso',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 13, color: Colors.grey),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'La opción de compartir PDF todavía está pendiente.',
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.picture_as_pdf, color: Colors.white),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  label: const Text(
                    'Compartir como PDF',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 25),
              ],
            ),
          );
        },
=======
  Ticketdata ticket = Ticketdata();

  @override
  Widget build(BuildContext context) {
    final venta = ticket.ticketDeVenta;

    final double total = venta.listaCompra.fold<double>(
      0,
      (suma, producto) => suma + producto.precio.toDouble(),
    );

    final double subtotal = total / 1.16;
    final double iva = total - subtotal;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back_ios_outlined),
        ),
        title: const Text(
          "Ticket de venta",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                border: Border.all(
                  color: StyleColors.fondo,
                  width: 3,
                ),
                borderRadius: BorderRadius.circular(30),
              ),
            
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Encabezado
                  const Text(
                    "ZapControl",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
            
                  const Text(
                    "Calzado que te lleva más lejos",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
            
                  const SizedBox(height: 15),
                  Divider(color: StyleColors.fondo),
            
                  // Datos de la venta
                  datoTicket("Folio:", venta.folio),
                  datoTicket("Fecha:", venta.fecha),
            
                  const SizedBox(height: 10),
                  Divider(color: StyleColors.fondo),
                  const SizedBox(height: 10),
            
                  // Encabezado de productos
                  const Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: Text(
                          "Producto",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          "Precio",
                          textAlign: TextAlign.right,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
            
                  const SizedBox(height: 10),
            
                  // Lista de productos
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: venta.listaCompra.length,
            
                    itemBuilder: (BuildContext context, int index) {
                      final producto = venta.listaCompra[index];
            
                      return Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: 10,
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: Text(
                                    producto.marca,
                                    style: const TextStyle(
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
            
                                Expanded(
                                  flex: 2,
                                  child: Text(
                                    "\$${producto.precio.toStringAsFixed(2)}",
                                    textAlign: TextAlign.right,
                                    style: const TextStyle(
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
            
                          Divider(
                            color: Colors.grey.shade300,
                          ),
                        ],
                      );
                    },
                  ),
            
                  const SizedBox(height: 15),
                  Divider(color: StyleColors.fondo),
            
                  // Resumen de venta
                  datoTicket(
                    "Subtotal:",
                    "\$${subtotal.toStringAsFixed(2)}",
                  ),
            
                  datoTicket(
                    "IVA (16%):",
                    "\$${iva.toStringAsFixed(2)}",
                  ),
            
                  const SizedBox(height: 10),
            
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Total:",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
            
                      Text(
                        "\$${total.toStringAsFixed(2)}",
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
            
                  const SizedBox(height: 20),
                  Divider(color: StyleColors.fondo),
                  const SizedBox(height: 20),
            
                  // Pie del ticket
                  const Text(
                    "¡Gracias por tu compra!",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
            
                  const SizedBox(height: 5),
            
                  const Text(
                    "Calidad y estilo en cada paso",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: (){},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
              ), 
              child: Text("Compartir como PDF", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),),
            ),
          ],
        ),
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
      ),
    );
  }

<<<<<<< HEAD
=======
  // Widget reutilizable para los datos del ticket
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
  Widget datoTicket(String etiqueta, String valor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
<<<<<<< HEAD
          Text(etiqueta, style: const TextStyle(color: Colors.grey)),
=======
          Text(
            etiqueta,
            style: const TextStyle(color: Colors.grey),
          ),

>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
          Flexible(
            child: Text(
              valor,
              textAlign: TextAlign.right,
<<<<<<< HEAD
              style: const TextStyle(fontWeight: FontWeight.bold),
=======
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
            ),
          ),
        ],
      ),
    );
  }
<<<<<<< HEAD
}
=======
}
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
