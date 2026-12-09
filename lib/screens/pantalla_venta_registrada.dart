import 'package:flutter/material.dart';
<<<<<<< HEAD
import 'package:zapcontrol/screens/ticket_venta.dart';

class PantallaVentaRegistrada extends StatelessWidget {
  final int idVenta;
  final String folio;

  const PantallaVentaRegistrada({
    super.key,
    required this.idVenta,
    required this.folio,
  });

  @override
  Widget build(BuildContext context) {
    const mensaje = '¡Venta enviada a caja exitosamente!';

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            // Botón para cerrar la confirmación.
            Positioned(
              top: 8,
              right: 8,
              child: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(
                  Icons.close,
                  size: 28,
                  color: Color(0xFF111827),
                ),
                tooltip: 'Cerrar',
              ),
            ),

            // Contenido de confirmación.
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const CircleAvatar(
                    radius: 40,
                    backgroundColor: Color(0xFFE3F4EA),
                    child: Icon(
                      Icons.check,
                      color: Color(0xFF2E9E5B),
                      size: 38,
                    ),
                  ),

                  const SizedBox(height: 24),

                  const Text(
                    mensaje,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF111827),
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    'Folio: $folio',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF5B6577),
                    ),
                  ),

                  const SizedBox(height: 28),

                  // Ver ticket.
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => TicketVenta(idVenta: idVenta),
                          ),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        backgroundColor: const Color(0xFF2F5FE3),
                        foregroundColor: Colors.white,
                        side: BorderSide.none,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text(
                        'Ver ticket',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Nueva venta.
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      style: OutlinedButton.styleFrom(
                        backgroundColor: const Color(0xFFEEF1F6),
                        foregroundColor: const Color(0xFF111827),
                        side: BorderSide.none,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.arrow_back_ios_new, size: 18),
                          SizedBox(width: 8),
                          Text(
                            'Nueva venta',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
<<<<<<< HEAD
}
=======
}
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
