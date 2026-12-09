import 'package:flutter/material.dart';
<<<<<<< HEAD
import 'package:zapcontrol/data/usuarios.dart';
import 'package:zapcontrol/models/usuarios.dart';
import 'package:zapcontrol/screens/pantalla_nuevo_usuario.dart';
import 'package:zapcontrol/widgets/tarjeta_lista_usuario.dart';


=======
import 'package:zapcontrol/models/usuarios.dart';
import 'package:zapcontrol/screens/pantalla_nuevo_usuario.dart';
import 'package:zapcontrol/services/servicio_auth.dart';
import 'package:zapcontrol/widgets/tarjeta_lista_usuario.dart';

>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
class PantallaListaUsuario extends StatefulWidget {
  const PantallaListaUsuario({super.key});

  @override
  State<PantallaListaUsuario> createState() => _PantallaListaUsuarioState();
}

class _PantallaListaUsuarioState extends State<PantallaListaUsuario> {
  int _filtroSeleccionado = 0;

<<<<<<< HEAD
  final Map<String, bool> _estadoUsuario = {};
  final TextEditingController _searchController = TextEditingController();
  String _textoBusqueda = '';

  late List<Usuarios> _listaUsuarios;
=======
  final TextEditingController _searchController = TextEditingController();
  final ServicioAuth _servicio = ServicioAuth();

  String _textoBusqueda = '';

  List<Usuarios> _listaUsuarios = [];
  bool _cargando = true;
  String? _error;
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5

  @override
  void initState() {
    super.initState();
<<<<<<< HEAD
    _listaUsuarios = List.from(usuariosData);
=======

    _cargarUsuarios();

>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
    _searchController.addListener(() {
      setState(() {
        _textoBusqueda = _searchController.text.toLowerCase();
      });
    });
  }

<<<<<<< HEAD
=======
  Future<void> _cargarUsuarios() async {
    setState(() {
      _cargando = true;
      _error = null;
    });

    try {
      final usuarios = await _servicio.obtenerUsuarios();

      if (!mounted) return;

      setState(() {
        _listaUsuarios = usuarios;
        _cargando = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _error = e.toString();
        _cargando = false;
      });
    }
  }

  Future<void> _cambiarEstado(Usuarios usuario, bool valor) async {
    if (usuario.idUsuario == null) return;

    try {
      final actualizado = await _servicio.actualizarEstado(
        usuario.idUsuario!,
        valor,
      );

      if (!mounted) return;

      if (actualizado) {
        setState(() {
          final indice = _listaUsuarios.indexWhere(
            (u) => u.idUsuario == usuario.idUsuario,
          );

          if (indice != -1) {
            final anterior = _listaUsuarios[indice];

            _listaUsuarios[indice] = Usuarios(
              idUsuario: anterior.idUsuario,
              noUsuario: anterior.noUsuario,
              usuario: anterior.usuario,
              correo: anterior.correo,
              nombre: anterior.nombre,
              rol: anterior.rol,
              activo: valor,
              ventasRegistradas: anterior.ventasRegistradas,
            );
          }
        });
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No se pudo actualizar el estado')),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error al actualizar: $e')));
    }
  }

>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    List<Usuarios> usuariosFiltrados = _listaUsuarios.where((usuario) {
      bool coincideBusqueda =
          usuario.nombre.toLowerCase().contains(_textoBusqueda) ||
          usuario.usuario.toLowerCase().contains(_textoBusqueda) ||
          usuario.correo.toLowerCase().contains(_textoBusqueda);
      bool coincideFiltro = true;

      final activo = _estadoUsuario.putIfAbsent(usuario.correo, () => true);

      if (_filtroSeleccionado == 1) {
        coincideFiltro = activo; 
      } else if (_filtroSeleccionado == 2) {
        coincideFiltro = !activo; 
      }
=======
    final usuariosFiltrados = _listaUsuarios.where((usuario) {
      final coincideBusqueda =
          usuario.nombre.toLowerCase().contains(_textoBusqueda) ||
          usuario.usuario.toLowerCase().contains(_textoBusqueda) ||
          usuario.correo.toLowerCase().contains(_textoBusqueda);

      bool coincideFiltro = true;

      if (_filtroSeleccionado == 1) {
        coincideFiltro = usuario.activo;
      } else if (_filtroSeleccionado == 2) {
        coincideFiltro = !usuario.activo;
      }

>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
      return coincideBusqueda && coincideFiltro;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text(
          'Empleados',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
<<<<<<< HEAD
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade200),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
          ),
=======
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
          IconButton(
            icon: const Icon(Icons.add, color: Colors.black),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => PantallaNuevoUsuario()),
<<<<<<< HEAD
              );
=======
              ).then((_) => _cargarUsuarios());
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Buscar por nombre o usuario...',
                hintStyle: const TextStyle(
                  color: Color(0xFF8290A5),
                  fontSize: 14,
                ),
                prefixIcon: const Icon(Icons.search, color: Color(0xFF8290A5)),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: Color(0xFFDCE5F2)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: Color(0xFFDCE5F2)),
                ),
              ),
            ),
<<<<<<< HEAD
            const SizedBox(height: 16),

=======

            const SizedBox(height: 16),
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5

            Row(
              children: [
                _buildFiltroBoton('Todos', 0),
                const SizedBox(width: 8),
                _buildFiltroBoton('Activos', 1),
                const SizedBox(width: 8),
                _buildFiltroBoton('Inactivos', 2),
              ],
            ),
<<<<<<< HEAD
=======

>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
            const SizedBox(height: 16),

            Text(
              '${usuariosFiltrados.length} usuarios',
              style: const TextStyle(
                color: Color(0xFF60718A),
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
<<<<<<< HEAD
            const SizedBox(height: 12),


            Expanded(
              child: ListView.builder(
                itemCount: usuariosFiltrados.length,
                itemBuilder: (context, index) {
                  final usuario = usuariosFiltrados[index];

                  return TarjetaListaUsuario(
                    nombre: usuario.nombre,
                    usuario: usuario.usuario,
                    correo: usuario.correo,
                    rol: usuario.rol,
                    activo: _estadoUsuario.putIfAbsent(
                      usuario.correo,
                      () => true,
                    ),
                    ventasRegistradas: usuario.ventasRegistradas ?? 0,
                    onEstadoChanged: (valor) {
                      setState(() {
                        _estadoUsuario[usuario.correo] = valor;
                      });
                    },
                  );
                },
              ),
=======

            const SizedBox(height: 12),

            Expanded(
              child: _cargando
                  ? const Center(child: CircularProgressIndicator())
                  : _error != null
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'No se pudieron cargar los usuarios',
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 10),
                          ElevatedButton(
                            onPressed: _cargarUsuarios,
                            child: const Text('Reintentar'),
                          ),
                        ],
                      ),
                    )
                  : usuariosFiltrados.isEmpty
                  ? const Center(child: Text('No hay usuarios para mostrar'))
                  : RefreshIndicator(
                      onRefresh: _cargarUsuarios,
                      child: ListView.builder(
                        itemCount: usuariosFiltrados.length,
                        itemBuilder: (context, index) {
                          final usuario = usuariosFiltrados[index];

                          return TarjetaListaUsuario(
                            idUsuario: usuario.idUsuario,
                            nombre: usuario.nombre,
                            usuario: usuario.usuario,
                            correo: usuario.correo,
                            rol: usuario.rol,
                            activo: usuario.activo,
                            ventasRegistradas: usuario.ventasRegistradas ?? 0,
                            onEstadoChanged: (valor) {
                              _cambiarEstado(usuario, valor);
                            },
                          );
                        },
                      ),
                    ),
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFiltroBoton(String texto, int index) {
    final seleccionado = _filtroSeleccionado == index;
<<<<<<< HEAD
=======

>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _filtroSeleccionado = index;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: seleccionado ? Colors.white : const Color(0xFFEDF2F8),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: seleccionado
                  ? const Color(0xFF2875FF)
                  : Colors.transparent,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            texto,
            style: TextStyle(
              color: seleccionado
                  ? const Color(0xFF2875FF)
                  : const Color(0xFF60718A),
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }
}
