import 'package:flutter/material.dart';
import 'package:zapcontrol/models/categoria.dart';
import 'package:zapcontrol/models/color_catalogo.dart';
import 'package:zapcontrol/models/producto.dart';
import 'package:zapcontrol/models/talla.dart';
import 'package:zapcontrol/screens/pantalla_producto_guardado.dart';
import 'package:zapcontrol/services/api.dart';
import 'package:zapcontrol/widgets/formulario.dart';
import 'package:zapcontrol/widgets/variantes.dart';

class PantallaNuevoProducto extends StatefulWidget {
  const PantallaNuevoProducto({super.key});

  @override
  State<PantallaNuevoProducto> createState() => _PantallaNuevoProductoState();
}

class _PantallaNuevoProductoState extends State<PantallaNuevoProducto> {
  List<Categoria> _categoriasDisponibles = [];
  List<ColorCatalogo> _coloresDisponibles = [];
  List<Talla> _tallasDisponibles = [];

  bool _cargandoCatalogos = true;
  bool _guardando = false;
  String? _errorCatalogos;

  final _marca = TextEditingController();
  final _modelo = TextEditingController();
  final _precio = TextEditingController();

  String? _categoriaSeleccionada;

  final _variantesKey = GlobalKey<SeccionVariantesState>();

  @override
  void initState() {
    super.initState();
    _cargarCatalogos();
  }

  Future<void> _cargarCatalogos() async {
    try {
      final categorias = await Api.obtenerCategorias();
      final colores = await Api.obtenerColores();
      final tallas = await Api.obtenerTallas();

      if (!mounted) return;

      setState(() {
        _categoriasDisponibles = categorias
            .where((categoria) => categoria.estado == 'Activo')
            .toList();

        _coloresDisponibles = colores;
        _tallasDisponibles = tallas;
        _cargandoCatalogos = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _errorCatalogos = e.toString();
        _cargandoCatalogos = false;
      });
    }
  }

  @override
  void dispose() {
    _marca.dispose();
    _modelo.dispose();
    _precio.dispose();
    super.dispose();
  }

  void _aviso(String texto) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(texto)));
  }

  Future<void> _guardar() async {
    if (_guardando) return;

    final presentaciones = _variantesKey.currentState?.presentaciones ?? [];

    final precioTexto = _precio.text.replaceAll(RegExp(r'[\$,\s]'), '');

    final precioDecimal = double.tryParse(precioTexto);

    if (precioDecimal == null || precioDecimal <= 0) {
      _aviso('Ingresa un precio válido.');
      return;
    }

    final precio = (precioDecimal * 100).round();

    final categoria = _categoriasDisponibles.where(
      (c) => c.categoria == _categoriaSeleccionada,
    );

    if (_marca.text.trim().isEmpty ||
        _modelo.text.trim().isEmpty ||
        _categoriaSeleccionada == null ||
        categoria.isEmpty ||
        precio <= 0) {
      _aviso('Completa marca, modelo, categoría y precio válido.');
      return;
    }

    if (presentaciones.isEmpty) {
      _aviso('Agrega al menos una presentación.');
      return;
    }

    final idCategoria = categoria.first.idCategoria;

    setState(() {
      _guardando = true;
    });

    try {
      final producto = Producto.nuevo(
        marca: _marca.text.trim(),
        modelo: _modelo.text.trim(),
        precio: precio,
        idCategoria: idCategoria,
        colores: presentaciones,
      );

      final idProducto = await Api.registrarProducto(producto);

      for (final presentacion in presentaciones) {
        final idColorProducto = await Api.agregarColorProducto(
          idProducto: idProducto,
          colorProducto: presentacion,
        );

        for (final variante in presentacion.variantes) {
          await Api.agregarVariante(
            idColorProducto: idColorProducto,
            variante: variante,
          );
        }
      }

      final productos = await Api.obtenerProductosCompletos();

      final productoGuardado = productos.firstWhere(
        (p) => p.idProducto == idProducto,
      );

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) =>
              PantallaProductoGuardado(producto: productoGuardado),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _guardando = false;
      });

      _aviso('Error al guardar el producto: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_cargandoCatalogos) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (_errorCatalogos != null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Nuevo producto')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(_errorCatalogos!),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _cargandoCatalogos = true;
                      _errorCatalogos = null;
                    });

                    _cargarCatalogos();
                  },
                  child: const Text('Reintentar'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0,
        leading: Center(
          child: SizedBox(
            width: 40,
            height: 40,
            child: Card(
              elevation: 0,
              color: const Color(0xFFEEF1F6),
              margin: EdgeInsets.zero,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: InkWell(
                onTap: _guardando ? null : () => Navigator.maybePop(context),
                child: const Icon(Icons.arrow_back_ios_new, size: 18),
              ),
            ),
          ),
        ),
        title: const Text(
          'Nuevo producto',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          CampoTexto(
            etiqueta: 'Marca',
            textoGuia: 'Escribe la marca',
            controlador: _marca,
          ),

          CampoTexto(
            etiqueta: 'Modelo',
            textoGuia: 'Escribe el modelo',
            controlador: _modelo,
          ),

          CampoDesplegable(
            etiqueta: 'Categoría',
            textoGuia: 'Selecciona una categoría',
            opciones: _categoriasDisponibles.map((c) => c.categoria).toList(),
            alCambiar: (valor) {
              setState(() {
                _categoriaSeleccionada = valor;
              });
            },
          ),

          CampoTexto(
            etiqueta: 'Precio',
            textoGuia: '\$0.00',
            controlador: _precio,
            teclado: const TextInputType.numberWithOptions(decimal: true),
          ),

          SeccionVariantes(
            key: _variantesKey,
            coloresDisponibles: _coloresDisponibles,
            tallasDisponibles: _tallasDisponibles,
          ),

          const SizedBox(height: 18),

          SizedBox(
            width: double.infinity,
            height: 56,
            child: OutlinedButton(
              onPressed: _guardando ? null : _guardar,
              style: OutlinedButton.styleFrom(
                backgroundColor: const Color(0xFF2F5FE3),
                foregroundColor: Colors.white,
                disabledBackgroundColor: const Color(0xFF2F5FE3),
                disabledForegroundColor: Colors.white,
                side: BorderSide.none,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: _guardando
                  ? const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : const Text(
                      'Guardar producto',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
