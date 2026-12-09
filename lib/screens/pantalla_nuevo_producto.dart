<<<<<<< HEAD
import 'package:flutter/material.dart';
import 'package:zapcontrol/models/categoria.dart';
import 'package:zapcontrol/models/color_catalogo.dart';
import 'package:zapcontrol/models/color_producto.dart';
import 'package:zapcontrol/models/producto.dart';
import 'package:zapcontrol/models/producto_color.dart';
import 'package:zapcontrol/models/producto_talla.dart';
=======

import 'package:flutter/material.dart';
import 'package:zapcontrol/models/categoria.dart';
import 'package:zapcontrol/models/color_catalogo.dart';
import 'package:zapcontrol/models/producto.dart';
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
import 'package:zapcontrol/models/talla.dart';
import 'package:zapcontrol/screens/pantalla_producto_guardado.dart';
import 'package:zapcontrol/services/api.dart';
import 'package:zapcontrol/widgets/formulario.dart';
import 'package:zapcontrol/widgets/variantes.dart';

class PantallaNuevoProducto extends StatefulWidget {
  const PantallaNuevoProducto({super.key});

  @override
<<<<<<< HEAD
  State<PantallaNuevoProducto> createState() => _PantallaNuevoProductoState();
}

class _PantallaNuevoProductoState extends State<PantallaNuevoProducto> {
=======
  State<PantallaNuevoProducto> createState() =>
      _PantallaNuevoProductoState();
}

class _PantallaNuevoProductoState
    extends State<PantallaNuevoProducto> {

  // Catálogos consultados desde Flask.
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
  List<Categoria> _categoriasDisponibles = [];
  List<ColorCatalogo> _coloresDisponibles = [];
  List<Talla> _tallasDisponibles = [];

<<<<<<< HEAD
  bool _cargandoCatalogos = true;
  String? _errorCatalogos;

=======
  // Control de carga.
  bool _cargandoCatalogos = true;
  String? _errorCatalogos;

  // Controladores de los campos de texto.
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
  final _marca = TextEditingController();
  final _modelo = TextEditingController();
  final _precio = TextEditingController();

<<<<<<< HEAD
  String? _categoriaSeleccionada;

=======
  // Categoría seleccionada.
  String? _categoriaSeleccionada;

  // Presentaciones del producto.
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
  final _variantesKey = GlobalKey<SeccionVariantesState>();

  @override
  void initState() {
    super.initState();
    _cargarCatalogos();
  }

<<<<<<< HEAD
=======
  // Consultar los catálogos desde la API.
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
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
<<<<<<< HEAD
=======

>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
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

<<<<<<< HEAD
  void _aviso(String texto) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(texto)));
  }

  // Convierte los modelos utilizados por el formulario
  // a los modelos utilizados por el catálogo de productos.
  List<ProductoColor> _convertirPresentaciones(
    List<ColorProducto> presentaciones,
  ) {
    return presentaciones.map((presentacion) {
      return ProductoColor(
        color: presentacion.color.nombre,
        imagen: presentacion.imagen,
        idsColores: [presentacion.idColor],
        tallas: presentacion.variantes.map((variante) {
          return ProductoTalla(
            talla: variante.talla,
            stock: variante.stock,
            codigoBarras: variante.codigoBarras,
            idVariante: variante.idVariante,
            idTalla: variante.idTalla,
          );
        }).toList(),
      );
    }).toList();
  }

  Future<void> _guardar() async {
    final presentaciones =
        _variantesKey.currentState?.presentaciones ?? <ColorProducto>[];

    // Validar precio.
    final precioTexto = _precio.text.replaceAll(RegExp(r'[\$,\s]'), '');

    final precio = double.tryParse(precioTexto);

    if (precio == null || precio <= 0) {
=======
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
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
      _aviso('Ingresa un precio válido.');
      return;
    }

<<<<<<< HEAD
    // Validar categoría.
=======
    // Convertir pesos a centavos.
    final precio = (precioDecimal * 100).round();

    // 2. Validar la categoría.
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
    final categoria = _categoriasDisponibles.where(
      (c) => c.categoria == _categoriaSeleccionada,
    );

    if (_marca.text.trim().isEmpty ||
        _modelo.text.trim().isEmpty ||
        _categoriaSeleccionada == null ||
<<<<<<< HEAD
        categoria.isEmpty) {
=======
        categoria.isEmpty ||
        precio <= 0) {
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
      _aviso('Completa marca, modelo, categoría y precio válido.');
      return;
    }

<<<<<<< HEAD
    // Validar presentaciones.
=======
    // 3. Validar las presentaciones.
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
    if (presentaciones.isEmpty) {
      _aviso('Agrega al menos una presentación.');
      return;
    }

    final idCategoria = categoria.first.idCategoria;

    try {
<<<<<<< HEAD
      // Convertir las presentaciones al modelo ProductoColor.
      final coloresProducto = _convertirPresentaciones(presentaciones);

      // Crear el producto.
      // El precio se envía en pesos, no en centavos.
=======
      // 4. Crear el objeto Producto.
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
      final producto = Producto.nuevo(
        marca: _marca.text.trim(),
        modelo: _modelo.text.trim(),
        precio: precio,
        idCategoria: idCategoria,
<<<<<<< HEAD
        colores: coloresProducto,
      );

      // Registrar el producto en la API.
      final idProducto = await Api.registrarProducto(producto);

      // Registrar colores, imágenes y variantes.
=======
        colores: presentaciones,
      );

      // 5. Registrar el producto.
      final idProducto = await Api.registrarProducto(producto);

      // 6. Registrar presentaciones y variantes.
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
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

<<<<<<< HEAD
      // Actualizar el catálogo.
      final productos = await Api.obtenerProductosCompletos();

=======
      // 7. Consultar nuevamente los productos completos.
      final productos = await Api.obtenerProductosCompletos();

      // Buscar el producto recién registrado.
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
      final productoGuardado = productos.firstWhere(
        (p) => p.idProducto == idProducto,
      );

      if (!mounted) return;

<<<<<<< HEAD
      // Mostrar el producto registrado.
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) =>
              PantallaProductoGuardado(producto: productoGuardado),
        ),
      );
=======
      // 8. Abrir la pantalla de producto guardado.
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => PantallaProductoGuardado(
            producto: productoGuardado,
          ),
        ),
      );

>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
    } catch (e) {
      if (!mounted) return;

      _aviso('Error al guardar el producto: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    if (_cargandoCatalogos) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
=======

    if (_cargandoCatalogos) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
    }

    if (_errorCatalogos != null) {
      return Scaffold(
<<<<<<< HEAD
        appBar: AppBar(title: const Text('Nuevo producto')),
=======
        appBar: AppBar(
          title: const Text('Nuevo producto'),
        ),
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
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
<<<<<<< HEAD
                child: const Icon(Icons.arrow_back_ios_new, size: 18),
=======
                child: const Icon(
                  Icons.arrow_back_ios_new,
                  size: 18,
                ),
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
              ),
            ),
          ),
        ),
        title: const Text(
          'Nuevo producto',
<<<<<<< HEAD
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
=======
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          // Marca: texto libre.
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
          CampoTexto(
            etiqueta: 'Marca',
            textoGuia: 'Escribe la marca',
            controlador: _marca,
          ),
<<<<<<< HEAD
=======

          // Modelo: texto libre.
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
          CampoTexto(
            etiqueta: 'Modelo',
            textoGuia: 'Escribe el modelo',
            controlador: _modelo,
          ),
<<<<<<< HEAD
          CampoDesplegable(
            etiqueta: 'Categoría',
            textoGuia: 'Selecciona una categoría',
            opciones: _categoriasDisponibles.map((c) => c.categoria).toList(),
=======

          // Categorías obtenidas desde SQL Server.
          CampoDesplegable(
            etiqueta: 'Categoría',
            textoGuia: 'Selecciona una categoría',
            opciones: _categoriasDisponibles
                .map((c) => c.categoria)
                .toList(),
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
            alCambiar: (valor) {
              setState(() {
                _categoriaSeleccionada = valor;
              });
            },
          ),
<<<<<<< HEAD
=======

>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
          CampoTexto(
            etiqueta: 'Precio',
            textoGuia: '\$0.00',
            controlador: _precio,
<<<<<<< HEAD
            teclado: const TextInputType.numberWithOptions(decimal: true),
          ),
=======
            teclado: const TextInputType.numberWithOptions(
              decimal: true,
            ),
          ),

>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
          SeccionVariantes(
            key: _variantesKey,
            coloresDisponibles: _coloresDisponibles,
            tallasDisponibles: _tallasDisponibles,
          ),
<<<<<<< HEAD
          const SizedBox(height: 18),
=======

          const SizedBox(height: 18),

>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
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
<<<<<<< HEAD
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
=======
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
              ),
            ),
          ),
        ],
      ),
    );
  }
}
