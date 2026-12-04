import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:zapcontrol/services/api_service.dart';
import 'package:zapcontrol/screens/ticket_venta.dart';

class HistorialVentasScreen extends StatefulWidget {
  const HistorialVentasScreen({super.key});

  @override
  State<HistorialVentasScreen> createState() => _HistorialVentasScreenState();
}

class _HistorialVentasScreenState extends State<HistorialVentasScreen> {
  late Future<List<dynamic>> _ventasFuture;

  @override
  void initState() {
    super.initState();
    _cargarVentas();
  }

  void _cargarVentas() {
    _ventasFuture = ApiService.obtenerHistorialVentas();
  }

  String _dinero(dynamic valor) {
    final cantidad = num.tryParse(valor?.toString() ?? '')?.toDouble() ?? 0.0;

    return NumberFormat.currency(
      locale: 'es_MX',
      symbol: '\$',
      decimalDigits: 2,
    ).format(cantidad);
  }

  String _fecha(dynamic valor) {
    if (valor == null) return '-';

    try {
      final fecha = DateTime.parse(valor.toString()).toLocal();
      return DateFormat('dd/MM/yyyy HH:mm', 'es_MX').format(fecha);
    } catch (_) {
      return valor.toString();
    }
  }

  Color _colorEstado(String estado) {
    switch (estado.toLowerCase()) {
      case 'finalizada':
        return Colors.green;
      case 'en caja':
        return Colors.orange;
      case 'en proceso':
        return Colors.blue;
      case 'cancelada':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Future<void> _actualizar() async {
    setState(() {
      _cargarVentas();
    });

    try {
      await _ventasFuture;
    } catch (_) {
      // El FutureBuilder muestra el error.
    }
  }

  Future<void> _abrirTicket(Map<String, dynamic> venta) async {
    final idVenta = int.tryParse(venta['idVenta']?.toString() ?? '');

    if (idVenta == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo identificar la venta.')),
      );
      return;
    }

    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => TicketVenta(idVenta: idVenta)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text(
          'Historial de ventas',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Actualizar historial',
            onPressed: _actualizar,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _actualizar,
        child: FutureBuilder<List<dynamic>>(
          future: _ventasFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  const SizedBox(height: 120),
                  const Icon(Icons.error_outline, color: Colors.red, size: 55),
                  const SizedBox(height: 15),
                  const Center(
                    child: Text(
                      'No se pudo cargar el historial.',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(
                      snapshot.error.toString(),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Center(
                    child: ElevatedButton.icon(
                      onPressed: _actualizar,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Reintentar'),
                    ),
                  ),
                ],
              );
            }

            final ventas = snapshot.data ?? [];

            if (ventas.isEmpty) {
              return ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: const [
                  SizedBox(height: 150),
                  Icon(
                    Icons.receipt_long_outlined,
                    size: 65,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 15),
                  Center(
                    child: Text(
                      'Todavía no hay ventas registradas.',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ),
                ],
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: ventas.length,
              itemBuilder: (context, index) {
                final venta = Map<String, dynamic>.from(ventas[index] as Map);

                final estado = venta['estado']?.toString() ?? '-';
                final colorEstado = _colorEstado(estado);

                return Card(
                  margin: const EdgeInsets.only(bottom: 13),
                  elevation: 2,
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () => _abrirTicket(venta),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.receipt_long,
                                color: Color(0xFF0F172A),
                              ),
                              const SizedBox(width: 9),
                              Expanded(
                                child: Text(
                                  venta['folio']?.toString() ?? 'Sin folio',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: colorEstado.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  estado,
                                  style: TextStyle(
                                    color: colorEstado,
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 13),
                          _dato(
                            Icons.calendar_today_outlined,
                            _fecha(venta['fecha']),
                          ),
                          const SizedBox(height: 8),
                          _dato(
                            Icons.person_outline,
                            venta['vendedor']?.toString() ?? '-',
                          ),
                          const SizedBox(height: 8),
                          _dato(
                            Icons.store_outlined,
                            'Origen: ${venta['origen'] ?? '-'}',
                          ),
                          const Divider(height: 24),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Total de venta',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                _dinero(venta['total']),
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF0F172A),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          const Align(
                            alignment: Alignment.centerRight,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Ver ticket',
                                  style: TextStyle(
                                    color: Colors.blue,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(width: 5),
                                Icon(
                                  Icons.arrow_forward_ios,
                                  size: 13,
                                  color: Colors.blue,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget _dato(IconData icono, String texto) {
    return Row(
      children: [
        Icon(icono, size: 17, color: Colors.grey),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            texto,
            style: const TextStyle(fontSize: 13, color: Colors.black87),
          ),
        ),
      ],
    );
  }
}
