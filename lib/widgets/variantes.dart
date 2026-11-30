
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'package:zapcontrol/models/color_catalogo.dart';
import 'package:zapcontrol/models/talla.dart';
import 'package:zapcontrol/models/variante.dart';
import 'package:zapcontrol/models/color_producto.dart';

const Color _azul = Color(0xFF2F5FE3);
const Color _gris = Color(0xFFEEF1F6);
const Color _borde = Color(0xFFDDE3EC);
const Color _textoSuave = Color(0xFF5B6577);

class SeccionVariantes extends StatefulWidget {
  final List<ColorCatalogo> coloresDisponibles;
  final List<Talla> tallasDisponibles;

  const SeccionVariantes({
    super.key,
    required this.coloresDisponibles,
    required this.tallasDisponibles,
  });

  @override
  State<SeccionVariantes> createState() => SeccionVariantesState();
}

class SeccionVariantesState extends State<SeccionVariantes> {
  final ImagePicker _selectorImagen = ImagePicker();

  // Presentaciones que ya se agregaron al producto.
  final List<ColorProducto> _presentaciones = [];

  // Datos de la presentación que estamos preparando.
  final List<ColorCatalogo> _coloresSeleccionados = [];
  final List<Variante> _variantesActuales = [];

  XFile? _imagenSeleccionada;
  Talla? _tallaSeleccionada;

  final TextEditingController _existencias = TextEditingController();
  final TextEditingController _codigoBarras = TextEditingController();

  List<ColorProducto> get presentaciones =>
      List.unmodifiable(_presentaciones);

  @override
  void dispose() {
    _existencias.dispose();
    _codigoBarras.dispose();
    super.dispose();
  }

  // Abre un menú para elegir cámara o galería.
  Future<void> _mostrarOpcionesImagen() async {
    final origen = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt_outlined),
                title: const Text('Tomar una fotografía'),
                onTap: () {
                  Navigator.pop(context, ImageSource.camera);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library_outlined),
                title: const Text('Elegir de la galería'),
                onTap: () {
                  Navigator.pop(context, ImageSource.gallery);
                },
              ),
            ],
          ),
        );
      },
    );

    if (origen == null) return;

    try {
      final imagen = await _selectorImagen.pickImage(
        source: origen,
        imageQuality: 85,
      );

      if (imagen != null && mounted) {
        setState(() {
          _imagenSeleccionada = imagen;
        });
      }
    } catch (e) {
      if (!mounted) return;
      _mostrarAviso('No se pudo abrir la cámara o galería: $e', error: true);
    }
  }

  void _alternarColor(ColorCatalogo color) {
    setState(() {
      final existe = _coloresSeleccionados.any(
        (elemento) => elemento.idColor == color.idColor,
      );

      if (existe) {
        _coloresSeleccionados.removeWhere(
          (elemento) => elemento.idColor == color.idColor,
        );
      } else {
        _coloresSeleccionados.add(color);
      }
    });
  }

  void _agregarVariante() {
    final stock = int.tryParse(_existencias.text.trim());
    final codigo = _codigoBarras.text.trim();

    if (_tallaSeleccionada == null) {
      _mostrarAviso('Selecciona una talla.', error: true);
      return;
    }

    if (stock == null || stock < 0) {
      _mostrarAviso('Ingresa una existencia válida.', error: true);
      return;
    }

    if (codigo.isEmpty) {
      _mostrarAviso('Ingresa el código de barras.', error: true);
      return;
    }

    final yaExiste = _variantesActuales.any(
      (variante) => variante.idTalla == _tallaSeleccionada!.idTalla,
    );

    if (yaExiste) {
      _mostrarAviso('Esa talla ya fue agregada.', error: true);
      return;
    }

    setState(() {
      _variantesActuales.add(
        Variante.nueva(
          idTalla: _tallaSeleccionada!.idTalla,
          stock: stock,
          codigoBarras: codigo,
        ),
      );

      _existencias.clear();
      _codigoBarras.clear();
      _tallaSeleccionada = null;
    });
  }

  void _eliminarVariante(int indice) {
    setState(() {
      _variantesActuales.removeAt(indice);
    });
  }

  void _agregarPresentacion() {
    if (_imagenSeleccionada == null) {
      _mostrarAviso('Selecciona una imagen para esta presentación.', error: true);
      return;
    }

    if (_coloresSeleccionados.isEmpty) {
      _mostrarAviso('Selecciona al menos un color.', error: true);
      return;
    }

    if (_variantesActuales.isEmpty) {
      _mostrarAviso('Agrega al menos una talla.', error: true);
      return;
    }

    final presentacion = ColorProducto(
      idColorProducto: 0,
      imagen: _imagenSeleccionada!.path,
      colores: List.of(_coloresSeleccionados),
      variantes: List.of(_variantesActuales),
    );

    setState(() {
      _presentaciones.add(presentacion);

      // Limpiar los datos para capturar otra presentación.
      _imagenSeleccionada = null;
      _coloresSeleccionados.clear();
      _variantesActuales.clear();
      _tallaSeleccionada = null;
      _existencias.clear();
      _codigoBarras.clear();
    });

    _mostrarAviso('Presentación agregada correctamente.');
  }

  void _eliminarPresentacion(int indice) {
    setState(() {
      _presentaciones.removeAt(indice);
    });
  }

  void _mostrarAviso(String mensaje, {bool error = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensaje),
        backgroundColor: error ? Colors.red.shade700 : Colors.green.shade700,
      ),
    );
  }

  Color _obtenerColor(String codigoHex) {
    try {
      final codigo = codigoHex.replaceAll('#', '');
      return Color(int.parse('FF$codigo', radix: 16));
    } catch (_) {
      return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Presentaciones del producto',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        const Text(
          'Agrega una imagen, los colores y las tallas correspondientes.',
          style: TextStyle(color: _textoSuave),
        ),
        const SizedBox(height: 18),

        // Selección de imagen.
        const Text(
          'Imagen de la presentación',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 10),

        InkWell(
          onTap: _mostrarOpcionesImagen,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            width: double.infinity,
            height: 180,
            decoration: BoxDecoration(
              color: _gris,
              border: Border.all(color: _borde),
              borderRadius: BorderRadius.circular(12),
            ),
            child: _imagenSeleccionada == null
                ? const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.add_a_photo_outlined,
                        size: 38,
                        color: _textoSuave,
                      ),
                      SizedBox(height: 8),
                      Text('Tomar foto o elegir imagen'),
                      SizedBox(height: 4),
                      Text(
                        'Toca aquí para seleccionar',
                        style: TextStyle(
                          color: _textoSuave,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  )
                : ClipRRect(
                    borderRadius: BorderRadius.circular(11),
                    child: Image.file(
                      File(_imagenSeleccionada!.path),
                      width: double.infinity,
                      height: 180,
                      fit: BoxFit.contain,
                    ),
                  ),
          ),
        ),

        if (_imagenSeleccionada != null) ...[
          const SizedBox(height: 8),
          TextButton.icon(
            onPressed: _mostrarOpcionesImagen,
            icon: const Icon(Icons.edit_outlined),
            label: const Text('Cambiar imagen'),
          ),
        ],

        const SizedBox(height: 20),

        // Selección de colores del catálogo.
        const Text(
          'Colores',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),

        if (widget.coloresDisponibles.isEmpty)
          const Text(
            'No hay colores registrados en el catálogo.',
            style: TextStyle(color: _textoSuave),
          )
        else
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: widget.coloresDisponibles.map((color) {
              final seleccionado = _coloresSeleccionados.any(
                (elemento) => elemento.idColor == color.idColor,
              );

              return FilterChip(
                selected: seleccionado,
                label: Text(color.nombre),
                avatar: CircleAvatar(
                  radius: 9,
                  backgroundColor: _obtenerColor(color.codigoHex),
                ),
                onSelected: (_) => _alternarColor(color),
                selectedColor: Colors.blue.shade50,
                checkmarkColor: _azul,
              );
            }).toList(),
          ),

        const SizedBox(height: 20),

        // Captura de tallas y existencias.
        const Text(
          'Tallas y existencias',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 10),

        DropdownButtonFormField<Talla>(
          value: _tallaSeleccionada,
          decoration: const InputDecoration(
            labelText: 'Talla',
            border: OutlineInputBorder(),
          ),
          items: widget.tallasDisponibles.map((talla) {
            return DropdownMenuItem<Talla>(
              value: talla,
              child: Text(talla.talla),
            );
          }).toList(),
          onChanged: (talla) {
            setState(() {
              _tallaSeleccionada = talla;
            });
          },
        ),

        const SizedBox(height: 12),

        TextField(
          controller: _existencias,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Existencias',
            border: OutlineInputBorder(),
          ),
        ),

        const SizedBox(height: 12),

        TextField(
          controller: _codigoBarras,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Código de barras',
            border: OutlineInputBorder(),
          ),
        ),

        const SizedBox(height: 12),

        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: widget.tallasDisponibles.isEmpty
                ? null
                : _agregarVariante,
            icon: const Icon(Icons.add),
            label: const Text('Agregar talla'),
          ),
        ),

        if (_variantesActuales.isNotEmpty) ...[
          const SizedBox(height: 12),
          const Text(
            'Tallas agregadas',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),
          ..._variantesActuales.asMap().entries.map((entrada) {
            final variante = entrada.value;
            final talla = widget.tallasDisponibles.firstWhere(
              (elemento) => elemento.idTalla == variante.idTalla,
            );

            return Card(
              elevation: 0,
              color: _gris,
              child: ListTile(
                title: Text('Talla ${talla.talla}'),
                subtitle: Text(
                  'Existencias: ${variante.stock}\n'
                  'Código: ${variante.codigoBarras}',
                ),
                isThreeLine: true,
                trailing: IconButton(
                  onPressed: () => _eliminarVariante(entrada.key),
                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                ),
              ),
            );
          }),
        ],

        const SizedBox(height: 16),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: _agregarPresentacion,
            icon: const Icon(Icons.add_photo_alternate_outlined),
            label: const Text('Agregar presentación'),
            style: ElevatedButton.styleFrom(
              backgroundColor: _azul,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),
        ),

        // Presentaciones que ya se agregaron.
        if (_presentaciones.isNotEmpty) ...[
          const SizedBox(height: 24),
          const Text(
            'Presentaciones agregadas',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          ..._presentaciones.asMap().entries.map((entrada) {
            final indice = entrada.key;
            final presentacion = entrada.value;

            final nombresColores = presentacion.colores
                .map((color) => color.nombre)
                .join(', ');

            final totalStock = presentacion.variantes.fold<int>(
              0,
              (total, variante) => total + variante.stock,
            );

            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.file(
                        File(presentacion.imagen),
                        width: 85,
                        height: 85,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            nombresColores,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            '${presentacion.variantes.length} tallas',
                            style: const TextStyle(color: _textoSuave),
                          ),
                          Text(
                            'Existencias totales: $totalStock',
                            style: const TextStyle(color: _textoSuave),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'Eliminar presentación',
                      onPressed: () => _eliminarPresentacion(indice),
                      icon: const Icon(
                        Icons.delete_outline,
                        color: Colors.red,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ],
    );
  }
}
