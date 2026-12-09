<<<<<<< HEAD
import 'package:zapcontrol/data/productos_data.dart';
=======
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
import 'package:zapcontrol/models/ticket.dart';

class Ticketdata {

  // Instancia única que contiene la lista de artículos y metadatos del ticket
  Ticket ticketDeVenta = Ticket(
    folio: "ZP-000123",
    fecha: "20/09/2026",
<<<<<<< HEAD
    listaCompra: productos,
=======
    listaCompra: [],
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
    iva: 383.68, // IVA (16%)
    total: 2781.68,
    metodoPago: "Efectivo",
  );

}