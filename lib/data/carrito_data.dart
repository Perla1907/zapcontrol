<<<<<<< HEAD
import 'package:flutter/foundation.dart';
=======
>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
import 'package:zapcontrol/models/venta.dart';

class CarritoData {
  static List<Venta> carrito = [];

<<<<<<< HEAD
  static final ValueNotifier<int> cantidadProductos = ValueNotifier<int>(0);

  static bool agregar(Venta venta) {
    final indiceVariante = venta.color.variantes.indexWhere(
      (variante) => variante.idVariante == venta.idVariante,
    );

    if (indiceVariante == -1) return false;

    final stockDisponible = venta.color.variantes[indiceVariante].stock;

    final indiceCarrito = carrito.indexWhere(
      (item) => item.idVariante == venta.idVariante,
    );

    if (indiceCarrito != -1) {
      final cantidadActual = carrito[indiceCarrito].cantidad;
      final nuevaCantidad = cantidadActual + venta.cantidad;

      if (nuevaCantidad > stockDisponible) return false;

      carrito[indiceCarrito].cantidad = nuevaCantidad;
    } else {
      if (venta.cantidad <= 0 || venta.cantidad > stockDisponible) {
        return false;
      }

      carrito.add(venta);
    }

    actualizarContador();
    return true;
  }

  static void eliminar(int idVariante) {
    carrito.removeWhere((item) => item.idVariante == idVariante);

    actualizarContador();
  }

  static void actualizarContador() {
    cantidadProductos.value = carrito.length;
  }

  static void limpiar() {
    carrito.clear();
    actualizarContador();
  }

  static double get total {
    double sumaTotal = 0;

    for (final producto in carrito) {
      sumaTotal += producto.producto.precio * producto.cantidad;
    }

    return sumaTotal;
  }
}
=======
  static get total {
    double sumaTotal = 0.0; 
    for (Venta productoCarrito in carrito) {
      sumaTotal += productoCarrito.producto.precio * productoCarrito.cantidad;
    }
    
    return sumaTotal; 
  }
  
}



>>>>>>> b0e7553fc96fdda154b97221dd1c52420da5aea5
