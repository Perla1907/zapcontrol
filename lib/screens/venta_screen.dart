import 'package:flutter/material.dart';
import 'package:zapcontrol/core/style_colors.dart';
import 'package:zapcontrol/data/carrito_data.dart';
<<<<<<< HEAD
import 'package:zapcontrol/models/producto.dart';
import 'package:zapcontrol/models/color_producto.dart';
import 'package:zapcontrol/models/venta.dart';
import 'package:zapcontrol/screens/escanner_screen.dart';
import 'package:zapcontrol/screens/pantalla_venta_registrada.dart';
import 'package:zapcontrol/widgets/carrito_card.dart';
import 'package:zapcontrol/widgets/producto_card.dart';
import 'package:zapcontrol/utils/formato_precio.dart';
import 'package:zapcontrol/services/api_service.dart';
import 'package:zapcontrol/services/api.dart';
import 'package:zapcontrol/services/servicio_auth.dart';

class _PresentacionEncontrada {
  final Producto producto;
  final ColorProducto color;

  _PresentacionEncontrada({required this.producto, required this.color});
}

class VentaScreen extends StatefulWidget {
  const VentaScreen({super.key});
=======
import 'package:zapcontrol/screens/pantalla_venta_registrada.dart';
import 'package:zapcontrol/screens/ticket_venta.dart';
import 'package:zapcontrol/widgets/carrito_card.dart';
import 'package:zapcontrol/widgets/navigator.dart';

class VentaScreen extends StatefulWidget {

  const VentaScreen({
    super.key,
  });
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5

  @override
  State<VentaScreen> createState() => _VentaScreenState();
}

class _VentaScreenState extends State<VentaScreen> {
<<<<<<< HEAD
  bool _procesando = false;
  bool _buscandoCodigo = false;

  int? _idVentaPendienteEnvio;
  String? _folioPendiente;

  final TextEditingController _buscarController = TextEditingController();

  late Future<List<Producto>> _productosFuture;

  @override
  void initState() {
    super.initState();
    _productosFuture = Api.obtenerProductosCompletos();
  }

  @override
  void dispose() {
    _buscarController.dispose();
    super.dispose();
  }

  void _actualizarCarrito() {
    if (!mounted) return;
    setState(() {});
  }

  List<_PresentacionEncontrada> _filtrarProductos(
    List<Producto> productos,
    String texto,
  ) {
    final consulta = texto.trim().toLowerCase();
    final resultados = <_PresentacionEncontrada>[];

    if (consulta.isEmpty) return resultados;

    for (final producto in productos) {
      for (final color in producto.colores) {
        final coincideProducto =
            producto.marca.toLowerCase().contains(consulta) ||
            producto.modelo.toLowerCase().contains(consulta) ||
            producto.sku.toLowerCase().contains(consulta) ||
            color.color.nombre.toLowerCase().contains(consulta);

        final coincideCodigo = color.variantes.any(
          (variante) => variante.codigoBarras.toLowerCase().contains(consulta),
        );

        if (coincideProducto || coincideCodigo) {
          resultados.add(
            _PresentacionEncontrada(producto: producto, color: color),
          );
        }
      }
    }

    return resultados;
  }

  Future<void> _abrirEscaner() async {
    if (_buscandoCodigo || _procesando) return;

    FocusScope.of(context).unfocus();

    final codigo = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (context) => const EscannerScreen()),
    );

    if (!mounted || codigo == null || codigo.trim().isEmpty) return;

    await _buscarVariantePorCodigo(codigo.trim());
  }

  Future<void> _buscarVariantePorCodigo(String codigo) async {
    if (_buscandoCodigo) return;

    setState(() {
      _buscandoCodigo = true;
    });

    try {
      final productos = await _productosFuture;

      Producto? productoEncontrado;
      ColorProducto? colorEncontrado;
      dynamic varianteEncontrada;

      for (final producto in productos) {
        for (final color in producto.colores) {
          for (final variante in color.variantes) {
            if (variante.codigoBarras.trim() == codigo) {
              productoEncontrado = producto;
              colorEncontrado = color;
              varianteEncontrada = variante;
              break;
            }
          }

          if (varianteEncontrada != null) break;
        }

        if (varianteEncontrada != null) break;
      }

      if (productoEncontrado == null ||
          colorEncontrado == null ||
          varianteEncontrada == null) {
        _mostrarMensaje(
          'No se encontró ningún producto con el código: $codigo',
        );
        return;
      }

      if (varianteEncontrada.stock <= 0) {
        _mostrarMensaje('Esta variante no tiene existencias.');
        return;
      }

      final agregado = CarritoData.agregar(
        Venta(
          producto: productoEncontrado,
          color: colorEncontrado,
          idVariante: varianteEncontrada.idVariante,
          cantidad: 1,
          talla: varianteEncontrada.talla,
        ),
      );

      if (!agregado) {
        _mostrarMensaje(
          'No se pudo agregar. Se alcanzó el límite de existencias.',
        );
        return;
      }

      _actualizarCarrito();
      _mostrarMensaje(
        '${productoEncontrado.marca} ${productoEncontrado.modelo} agregado al carrito.',
      );
    } catch (e) {
      _mostrarMensaje('Error al buscar el código: $e');
    } finally {
      if (mounted) {
        setState(() {
          _buscandoCodigo = false;
        });
      }
    }
  }

  Future<void> _procesarVenta() async {
    if (_procesando) return;

    if (CarritoData.carrito.isEmpty) {
      _mostrarMensaje('El carrito está vacío.');
      return;
    }

    FocusScope.of(context).unfocus();

    final idUsuario = ServicioAuth.usuarioActual?.idUsuario;

    if (idUsuario == null) {
      _mostrarMensaje(
        'No se pudo identificar al usuario. '
        'Cierra sesión e inicia nuevamente.',
      );
      return;
    }

    setState(() {
      _procesando = true;
    });

    try {
      if (_idVentaPendienteEnvio == null) {
        final productos = CarritoData.carrito.map((item) {
          if (item.idVariante <= 0) {
            throw Exception(
              'Uno de los productos no tiene una variante válida.',
            );
          }

          if (item.cantidad <= 0) {
            throw Exception(
              'Uno de los productos tiene una cantidad inválida.',
            );
          }

          return {'idVariante': item.idVariante, 'cantidad': item.cantidad};
        }).toList();

        final respuesta = await ApiService.crearVenta(
          idUsuarioVendedor: idUsuario,
          idOrigen: 1,
          productos: productos,
        );

        final idVenta = int.tryParse(respuesta['idVenta']?.toString() ?? '');

        if (idVenta == null) {
          throw Exception(
            'El servidor no devolvió el identificador de la venta.',
          );
        }

        _idVentaPendienteEnvio = idVenta;
        _folioPendiente = respuesta['folio']?.toString() ?? 'Sin folio';
      }

      await ApiService.enviarVentaACaja(_idVentaPendienteEnvio!);

      if (!mounted) return;

      final idVenta = _idVentaPendienteEnvio!;
      final folio = _folioPendiente ?? 'Sin folio';

      CarritoData.limpiar();

      _idVentaPendienteEnvio = null;
      _folioPendiente = null;

      setState(() {});

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              PantallaVentaRegistrada(idVenta: idVenta, folio: folio),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      _mostrarMensaje(
        _idVentaPendienteEnvio != null
            ? 'La venta se registró, pero no se pudo enviar a caja. '
                  'Presiona nuevamente para reintentar.'
            : 'No se pudo registrar la venta: ${e.toString()}',
      );
    } finally {
      if (mounted) {
        setState(() {
          _procesando = false;
        });
      }
    }
  }

  void _mostrarMensaje(String mensaje) {
    if (!mounted) return;

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(mensaje)));
  }

  @override
  Widget build(BuildContext context) {
    final carritoVacio = CarritoData.carrito.isEmpty;
    final consulta = _buscarController.text.trim();
    final alturaTeclado = MediaQuery.of(context).viewInsets.bottom;

    return Scaffold(
      resizeToAvoidBottomInset: true,
=======

  @override
  Widget build(BuildContext context) {
    return Scaffold(
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
      appBar: AppBar(
        title: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(80),
              child: Image.asset(
                'assets/images/logo.png',
                width: 50,
                height: 50,
              ),
            ),
            const SizedBox(width: 10),
            const Text('Nueva venta'),
          ],
        ),
<<<<<<< HEAD
        titleTextStyle: const TextStyle(
          fontWeight: FontWeight.bold,
          letterSpacing: 1,
          color: Colors.black,
          fontSize: 22,
        ),
        actions: [
          IconButton(
            onPressed: _procesando || _buscandoCodigo ? null : _abrirEscaner,
            icon: const Icon(Icons.qr_code_scanner),
            tooltip: 'Escanear código',
          ),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.all(12),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - 24,
                ),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextField(
                        controller: _buscarController,
                        onChanged: (_) => setState(() {}),
                        textInputAction: TextInputAction.search,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: StyleColors.fondo,
                          prefixIcon: const Icon(Icons.search),
                          suffixIcon: IconButton(
                            onPressed: () {
                              _buscarController.clear();
                              setState(() {});
                            },
                            icon: const Icon(Icons.close),
                          ),
                          hintText: 'Buscar producto, SKU o código...',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),

                      if (_buscandoCodigo)
                        const Padding(
                          padding: EdgeInsets.all(8),
                          child: LinearProgressIndicator(),
                        ),

                      if (consulta.isNotEmpty)
                        FutureBuilder<List<Producto>>(
                          future: _productosFuture,
                          builder: (context, snapshot) {
                            if (snapshot.connectionState ==
                                ConnectionState.waiting) {
                              return const Padding(
                                padding: EdgeInsets.all(16),
                                child: Center(
                                  child: CircularProgressIndicator(),
                                ),
                              );
                            }

                            if (snapshot.hasError) {
                              return Padding(
                                padding: const EdgeInsets.all(12),
                                child: Text(
                                  'No se pudo cargar el catálogo: ${snapshot.error}',
                                ),
                              );
                            }

                            final resultados = _filtrarProductos(
                              snapshot.data ?? [],
                              consulta,
                            );

                            if (resultados.isEmpty) {
                              return const Padding(
                                padding: EdgeInsets.all(12),
                                child: Text('No se encontraron productos.'),
                              );
                            }

                            final alturaResultados =
                                (constraints.maxHeight - alturaTeclado - 180)
                                    .clamp(120.0, 260.0);

                            return SizedBox(
                              height: alturaResultados,
                              child: ListView.builder(
                                keyboardDismissBehavior:
                                    ScrollViewKeyboardDismissBehavior.onDrag,
                                itemCount: resultados.length,
                                itemBuilder: (context, index) {
                                  final resultado = resultados[index];

                                  return ProductoCard(
                                    producto: resultado.producto,
                                    colorProducto: resultado.color,
                                  );
                                },
                              ),
                            );
                          },
                        ),

                      const SizedBox(height: 12),

                      if (!carritoVacio)
                        SizedBox(
                          height: 220,
                          child: ListView.builder(
                            shrinkWrap: true,
                            itemCount: CarritoData.carrito.length,
                            itemBuilder: (context, index) {
                              final item = CarritoData.carrito[index];

                              return CarritoCard(
                                key: ValueKey(item.idVariante),
                                venta: item,
                                onCantidadCambiada: _actualizarCarrito,
                              );
                            },
                          ),
                        )
                      else if (consulta.isEmpty)
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.grey.shade400),
                          ),
                          child: const Text(
                            'Aún no hay productos en el carrito. '
                            'Búscalos arriba o usa el scanner.',
                            style: TextStyle(color: Colors.grey),
                          ),
                        )
                      else
                        const Padding(
                          padding: EdgeInsets.all(16),
                          child: Center(
                            child: Text(
                              'Selecciona un producto para agregarlo.',
                            ),
                          ),
                        ),

                      const SizedBox(height: 16),

                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.grey.shade400),
                        ),
                        child: Column(
                          children: [
                            _buildDetailRow(
                              'Subtotal',
                              formatearPrecio(CarritoData.total),
                            ),
                            const Divider(height: 24, color: Colors.grey),
                            _buildDetailRow('Descuento', formatearPrecio(0)),
                            const Divider(height: 24, color: Colors.grey),
                            _buildDetailRow(
                              'Total',
                              formatearPrecio(CarritoData.total),
                            ),
                            const Divider(height: 24, color: Colors.grey),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: carritoVacio || _procesando
                              ? null
                              : _procesarVenta,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: StyleColors.resaltado,
                            foregroundColor: Colors.white,
                            disabledBackgroundColor: Colors.grey.shade300,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            elevation: 0,
                          ),
                          child: Text(
                            _procesando ? 'Procesando...' : 'Procesar venta',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
=======
        titleTextStyle: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1, color: Colors.black, fontSize: 22),
        actions: [
          IconButton
          (onPressed: () {}, 
          icon: Icon(Icons.qr_code_scanner))
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            
            // Buscador
            TextField(
              decoration: InputDecoration(
                filled: true,
                fillColor: StyleColors.fondo,
                prefixIcon: const Icon(Icons.search),
                hintText: "Buscar producto...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 16),

            CarritoData.carrito.isNotEmpty ? 
            Expanded(
              child: ListView.builder(
                itemCount: CarritoData.carrito.length,
                itemBuilder: (BuildContext context, int index) {
                  
                  final item = CarritoData.carrito[index];
                
                  return CarritoCard(
                    venta: item, 
                  );
                }
              ),
            ) :
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade400),
              ),
              child: Text("Aún no hay productos en el carrito. Buscalos arriba o usa el scanner", style: TextStyle(color: Colors.grey),),
            ),

            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade400),
              ),
              child: Column(
                children: [
                 _buildDetailRow('Subtotal', '\$${CarritoData.total.toStringAsFixed(2)}'),
                  const Divider(height: 24, color: Colors.grey),
                  _buildDetailRow('Descuento', '\$0.00'),
                  const Divider(height: 24, color: Colors.grey),
                  _buildDetailRow('Total', '\$${CarritoData.total.toStringAsFixed(2)}'),
                  const Divider(height: 24, color: Colors.grey),
                ],
              ),
            ),

            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PantallaVentaRegistrada(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: StyleColors.resaltado,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 0,
                  
                ),
                child: const Text('Procesar venta', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
<<<<<<< HEAD
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 15,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}
=======
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.black87)),
      ],
    );
  }
}
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
