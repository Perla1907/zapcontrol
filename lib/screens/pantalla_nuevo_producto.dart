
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
  State<PantallaNuevoProducto> createState() =>
      _PantallaNuevoProductoState();
}

class _PantallaNuevoProductoState
    extends State<PantallaNuevoProducto> {

  // Catálogos consultados desde Flask.
  List<Categoria> _categoriasDisponibles = [];
  List<ColorCatalogo> _coloresDisponibles = [];
  List<Talla> _tallasDisponibles = [];

  // Control de carga.
  bool _cargandoCatalogos = true;
  String? _errorCatalogos;

  // Controladores de los campos de texto.
  final _marca = TextEditingController();
  final _modelo = TextEditingController();
  final _precio = TextEditingController();

  // Categoría seleccionada.
  String? _categoriaSeleccionada;

  // Presentaciones del producto.
  final _variantesKey = GlobalKey<SeccionVariantesState>();

  @override
  void initState() {
    super.initState();
    _cargarCatalogos();
  }

  // Consultar los catálogos desde la API.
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

  // Mostrar mensajes al usuario.
  void _aviso(String texto) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(texto)),
      );
  }

  // Validar los datos capturados.
  Future<void> _guardar() async {
    final presentaciones = _variantesKey.currentState!.presentaciones;

    // 1. Validar el precio.
    final precioTexto = _precio.text.replaceAll(
      RegExp(r'[\$,\s]'),
      '',
    );

    final precioDecimal = double.tryParse(precioTexto);

    if (precioDecimal == null || precioDecimal <= 0) {
      _aviso('Ingresa un precio válido.');
      return;
    }

    // Convertir pesos a centavos.
    final precio = (precioDecimal * 100).round();

    // 2. Validar la categoría.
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

    // 3. Validar las presentaciones.
    if (presentaciones.isEmpty) {
      _aviso('Agrega al menos una presentación.');
      return;
    }

    final idCategoria = categoria.first.idCategoria;

    try {
      // 4. Crear el objeto Producto.
      final producto = Producto.nuevo(
        marca: _marca.text.trim(),
        modelo: _modelo.text.trim(),
        precio: precio,
        idCategoria: idCategoria,
        colores: presentaciones,
      );

      // 5. Registrar el producto.
      final idProducto = await Api.registrarProducto(producto);

      // 6. Registrar presentaciones y variantes.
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

      // 7. Consultar nuevamente los productos completos.
      final productos = await Api.obtenerProductosCompletos();

      // Buscar el producto recién registrado.
      final productoGuardado = productos.firstWhere(
        (p) => p.idProducto == idProducto,
      );

      if (!mounted) return;

      // 8. Abrir la pantalla de producto guardado.
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => PantallaProductoGuardado(
            producto: productoGuardado,
          ),
        ),
      );

    } catch (e) {
      if (!mounted) return;

      _aviso('Error al guardar el producto: $e');
    }
  }

  @override
  Widget build(BuildContext context) {

    if (_cargandoCatalogos) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (_errorCatalogos != null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Nuevo producto'),
        ),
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
                onTap: () => Navigator.maybePop(context),
                child: const Icon(
                  Icons.arrow_back_ios_new,
                  size: 18,
                ),
              ),
            ),
          ),
        ),
        title: const Text(
          'Nuevo producto',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          // Marca: texto libre.
          CampoTexto(
            etiqueta: 'Marca',
            textoGuia: 'Escribe la marca',
            controlador: _marca,
          ),

          // Modelo: texto libre.
          CampoTexto(
            etiqueta: 'Modelo',
            textoGuia: 'Escribe el modelo',
            controlador: _modelo,
          ),

          // Categorías obtenidas desde SQL Server.
          CampoDesplegable(
            etiqueta: 'Categoría',
            textoGuia: 'Selecciona una categoría',
            opciones: _categoriasDisponibles
                .map((c) => c.categoria)
                .toList(),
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
            teclado: const TextInputType.numberWithOptions(
              decimal: true,
            ),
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
              onPressed: _guardar,
              style: OutlinedButton.styleFrom(
                backgroundColor: const Color(0xFF2F5FE3),
                foregroundColor: Colors.white,
                side: BorderSide.none,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Text(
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
