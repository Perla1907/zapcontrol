
import 'package:flutter/material.dart';
import 'package:zapcontrol/data/nuevo_producto_data.dart';
import 'package:zapcontrol/models/color_catalogo.dart';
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

class _PantallaNuevoProductoState extends State<PantallaNuevoProducto> {
  // Catálogos consultados desde la API.
  List<ColorCatalogo> _coloresDisponibles = [];
  List<Talla> _tallasDisponibles = [];

  // Control de carga de los catálogos.
  bool _cargandoCatalogos = true;
  String? _errorCatalogos;

  // Controladores de los campos.
  final _modelo = TextEditingController();
  final _precio = TextEditingController();

  // Acceso a las presentaciones de SeccionVariantes.
  final _variantesKey = GlobalKey<SeccionVariantesState>();

  String? _marca;
  String? _categoria;

  @override
  void initState() {
    super.initState();
    _cargarCatalogos();
  }

  Future<void> _cargarCatalogos() async {
    try {
      final colores = await Api.obtenerColores();
      final tallas = await Api.obtenerTallas();

      if (!mounted) return;

      setState(() {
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
    _modelo.dispose();
    _precio.dispose();
    super.dispose();
  }

  void _aviso(String texto) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(texto)),
      );
  }

  void _guardar() {
    // Obtener las presentaciones capturadas.
    final presentaciones =
        _variantesKey.currentState!.presentaciones;

    // Validar el precio.
    final precio = double.tryParse(
      _precio.text.replaceAll(RegExp(r'[\$,\s]'), ''),
    );

    // Validar los datos generales.
    if (_marca == null ||
        _modelo.text.trim().isEmpty ||
        _categoria == null ||
        precio == null ||
        precio <= 0) {
      _aviso('Completa marca, modelo, categoría y precio válido.');
      return;
    }

    // Validar que exista al menos una presentación.
    if (presentaciones.isEmpty) {
      _aviso('Agrega al menos una presentación.');
      return;
    }

    // Por ahora solo comprobamos los datos capturados.
    _aviso('Datos del producto validados correctamente.');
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
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          CampoDesplegable(
            etiqueta: 'Marca',
            textoGuia: 'Selecciona una marca',
            opciones: marcas,
            alCambiar: (v) => _marca = v,
          ),

          CampoTexto(
            etiqueta: 'Modelo',
            textoGuia: 'Escribe el modelo',
            controlador: _modelo,
          ),

          CampoDesplegable(
            etiqueta: 'Categoría',
            textoGuia: 'Selecciona una categoría',
            opciones: categorias,
            alCambiar: (v) => _categoria = v,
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
