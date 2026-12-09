import 'package:flutter/material.dart';
import 'package:zapcontrol/screens/pantalla_login.dart';
import 'package:zapcontrol/services/servicio_auth.dart';
import 'package:zapcontrol/widgets/grafica_semanal.dart';
import 'package:zapcontrol/widgets/tarjeta_estadistica.dart';

<<<<<<< HEAD
class PantallaInicio extends StatelessWidget {
  const PantallaInicio({super.key});

  @override
=======
class PantallaInicio extends StatefulWidget {
  const PantallaInicio({super.key});

  @override
  State<PantallaInicio> createState() => _PantallaInicioState();
}

class _PantallaInicioState extends State<PantallaInicio> {
  final ServicioAuth _servicio = ServicioAuth();

  bool _cargando = true;
  String? _error;

  int _productos = 0;
  int _ventasHoy = 0;
  int _alertasStock = 0;
  double _totalVendido = 0;

  List<double> _valoresGrafica = List.filled(7, 0);
  String _tituloGrafica = 'Ventas de la semana';

  @override
  void initState() {
    super.initState();
    _cargarDatos();
  }

  Future<void> _cargarDatos() async {
    setState(() {
      _cargando = true;
      _error = null;
    });

    try {
      final resultados = await Future.wait([
        _servicio.obtenerResumenDashboard(),
        _servicio.obtenerInventarioDashboard(),
        _servicio.obtenerVentasDashboard(),
      ]);

      final resumen = resultados[0] as Map<String, dynamic>;
      final inventario = resultados[1] as Map<String, dynamic>;
      final ventas = resultados[2] as Map<String, dynamic>;

      final ventasHoy = resumen['ventasHoy'] ?? {};

      final List<dynamic> porDia = ventas['porDia'] ?? [];

      final List<double> totales = porDia.map((dia) {
        return _convertirNumero(dia['total']).toDouble();
      }).toList();

      // Completar los siete días si la API devuelve menos registros.
      while (totales.length < 7) {
        totales.insert(0, 0);
      }

      final valores = totales.take(7).toList();
      final mayorVenta = valores.isEmpty
          ? 0.0
          : valores.reduce((a, b) => a > b ? a : b);

      final List<double> valoresNormalizados = valores.map((valor) {
        if (mayorVenta == 0) return 0.0;
        return valor / mayorVenta;
      }).toList();

      if (!mounted) return;

      setState(() {
        _productos = _convertirNumero(inventario['totalProductos']).toInt();

        _ventasHoy = _convertirNumero(ventasHoy['cantidad']).toInt();

        _totalVendido = _convertirNumero(ventasHoy['total']).toDouble();

        _alertasStock =
            (_convertirNumero(inventario['stockBajo']) +
                    _convertirNumero(inventario['agotadas']))
                .toInt();

        _valoresGrafica = valoresNormalizados;

        _tituloGrafica = ventas['alcance'] == 'general'
            ? 'Ventas de la semana (todo el equipo)'
            : 'Ventas de la semana';

        _cargando = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _error = 'No se pudieron cargar los datos del Dashboard.';
        _cargando = false;
      });
    }
  }

  num _convertirNumero(dynamic valor) {
    if (valor is num) return valor;
    return num.tryParse(valor?.toString() ?? '') ?? 0;
  }

  @override
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
  Widget build(BuildContext context) {
    return Scaffold(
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
            const Text('ZapControl'),
          ],
        ),
<<<<<<< HEAD
        titleTextStyle: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1, color: Colors.black, fontSize: 22),
=======
        titleTextStyle: const TextStyle(
          fontWeight: FontWeight.bold,
          letterSpacing: 1,
          color: Colors.black,
          fontSize: 22,
        ),
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
        actions: [
          IconButton(
            icon: const Icon(
              Icons.account_circle_outlined,
              color: Colors.indigo,
<<<<<<< HEAD
              size: 32.0,
=======
              size: 32,
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
            ),
            onPressed: () {
              _mostrarModalPerfil(context);
            },
          ),
        ],
      ),

<<<<<<< HEAD
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16), 
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start, 
          children: [
            Text(
              'Hola, ${ServicioAuth.usuarioActual?.usuario}',
              style: const TextStyle(fontSize: 13, color: Color(0xFF6B7A90)),
            ),
            const SizedBox(height: 2),
            Text(
              '${ServicioAuth.usuarioActual?.rol}',
              style: TextStyle(fontSize: 13, color: Color(0xFF6B7A90)),
            ),
            const SizedBox(height: 12),
      
            GridView.count(
              crossAxisCount: 2, 
              crossAxisSpacing: 10, 
              mainAxisSpacing: 10, 
              childAspectRatio:
                  1.5, 
              shrinkWrap: true, 
              physics: const NeverScrollableScrollPhysics(), 
              children: const [
                TarjetaEstadistica(valor: '152', etiqueta: 'Productos'),
                TarjetaEstadistica(valor: '0', etiqueta: 'Ventas de la sesión'),
                TarjetaEstadistica(
                  valor: '3',
                  etiqueta: 'Alertas de stock',
                  colorValor: Color(0xFFE3971C), 
                ),
                TarjetaEstadistica(
                  valor: '\$0', 
                  etiqueta: 'Total vendido',
                  colorValor: Color(0xFF1E9E63), 
                ),
              ],
            ),
            const SizedBox(height: 12),
      
            const GraficaSemanal(
              titulo: 'Ventas de la semana (todo el equipo)',
              valores: [0.35, 0.55, 0.40, 0.70, 0.50, 0.30, 0.20],
            ),
            const SizedBox(height: 16),
      
            const Text(
              'Ventas por empleado',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: Color(0xFF122036),
              ),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE1E7EF)),
              ),
              child: const Text(
                'Aún no hay ventas registradas en esta sesión.',
                style: TextStyle(fontSize: 13, color: Color(0xFF6B7A90)),
              ),
            ),
          ],
        ),
      ),
=======
      body: _cargando
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFF2D6FE0)),
            )
          : _error != null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      color: Colors.red,
                      size: 40,
                    ),
                    const SizedBox(height: 10),
                    Text(_error!, textAlign: TextAlign.center),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: _cargarDatos,
                      child: const Text('Volver a intentar'),
                    ),
                  ],
                ),
              ),
            )
          : RefreshIndicator(
              onRefresh: _cargarDatos,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Saludo
                    Text(
                      'Hola, ${ServicioAuth.usuarioActual?.usuario ?? ''}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF6B7A90),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      ServicioAuth.usuarioActual?.rol ?? '',
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF6B7A90),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Tarjetas de estadísticas
                    GridView.count(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 1.5,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        TarjetaEstadistica(
                          valor: '$_productos',
                          etiqueta: 'Productos',
                        ),
                        TarjetaEstadistica(
                          valor: '$_ventasHoy',
                          etiqueta: 'Ventas de hoy',
                        ),
                        TarjetaEstadistica(
                          valor: '$_alertasStock',
                          etiqueta: 'Alertas de stock',
                          colorValor: const Color(0xFFE3971C),
                        ),
                        TarjetaEstadistica(
                          valor: '\$${_totalVendido.toStringAsFixed(2)}',
                          etiqueta: 'Total vendido',
                          colorValor: const Color(0xFF1E9E63),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // Gráfica semanal
                    GraficaSemanal(
                      titulo: _tituloGrafica,
                      valores: _valoresGrafica,
                      indiceDestacado: 6,
                    ),

                    const SizedBox(height: 16),

                    // Ventas por empleado
                    const Text(
                      'Ventas por empleado',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF122036),
                      ),
                    ),
                    const SizedBox(height: 8),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: const Color(0xFFE1E7EF)),
                      ),
                      child: const Text(
                        'Aún no hay información disponible.',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF6B7A90),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
    );
  }
}

void _mostrarModalPerfil(BuildContext context) {
  final usuario = ServicioAuth.usuarioActual;

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return Container(
        padding: const EdgeInsets.all(20),
        child: Column(
<<<<<<< HEAD
          mainAxisSize: MainAxisSize.min, 
          children: [

=======
          mainAxisSize: MainAxisSize.min,
          children: [
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
<<<<<<< HEAD
            
=======

>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
            const CircleAvatar(
              radius: 40,
              backgroundColor: Color(0xFF2D6FE0),
              child: Icon(Icons.person, size: 50, color: Colors.white),
            ),
            const SizedBox(height: 12),

            Text(
<<<<<<< HEAD
              usuario?.nombre ?? 'Usuario', 
              style: const TextStyle(
                fontSize: 18, 
                fontWeight: FontWeight.bold,
              ),
=======
              usuario?.nombre ?? 'Usuario',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
            ),
            const SizedBox(height: 6),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                usuario?.rol ?? 'Sin rol',
                style: TextStyle(
<<<<<<< HEAD
                  color: Colors.blue.shade700, 
=======
                  color: Colors.blue.shade700,
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
<<<<<<< HEAD
            
=======

>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
            const SizedBox(height: 20),
            const Divider(),

            ListTile(
              leading: const Icon(Icons.exit_to_app, color: Colors.red),
              title: const Text(
<<<<<<< HEAD
                'Cerrar sesión', 
                style: TextStyle(color: Colors.red, fontWeight: FontWeight.w500),
              ),
              onTap: () {
                Navigator.pop(context);
                
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PantallaLogin()),
                    (route) => false
=======
                'Cerrar sesión',
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.w500,
                ),
              ),
              onTap: () async {
                Navigator.pop(context);

                try {
                  await ServicioAuth().cerrarSesion();
                } catch (_) {
                  // Aunque falle la petición, se regresa al Login.
                }

                if (!context.mounted) return;

                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PantallaLogin(),
                  ),
                  (route) => false,
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
                );
              },
            ),
            const SizedBox(height: 10),
          ],
        ),
      );
    },
  );
}
