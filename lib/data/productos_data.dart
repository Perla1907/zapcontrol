import 'package:zapcontrol/models/producto.dart';
import 'package:zapcontrol/models/color_producto.dart';
import 'package:zapcontrol/models/color_catalogo.dart';
import 'package:zapcontrol/models/variante.dart';

List<Producto> productos = [
  Producto(
    idProducto: 1,
    sku: 'NIK-001',
    marca: 'Nike',
    modelo: 'Dunk',
    precio: 1899,
    idCategoria: 1,
    categoria: 'Casual',
    estado: 'Activo',
    stockTotal: 67,
    colores: [
      ColorProducto(
        idColorProducto: 1,
        imagen: 'nikeAzul.png',
        colores: [
          ColorCatalogo(
            idColor: 1,
            nombre: 'Azul',
            codigoHex: '#3478E5',
          ),
        ],
        variantes: [
          Variante(
            idVariante: 1,
            idTalla: 1,
            talla: '25',
            stock: 0,
            codigoBarras: 'NIK-001-AZ-25',
          ),
          Variante(
            idVariante: 2,
            idTalla: 2,
            talla: '26',
            stock: 10,
            codigoBarras: 'NIK-001-AZ-26',
          ),
          Variante(
            idVariante: 3,
            idTalla: 3,
            talla: '27',
            stock: 15,
            codigoBarras: 'NIK-001-AZ-27',
          ),
        ],
      ),
      ColorProducto(
        idColorProducto: 2,
        imagen: 'nikeVerde.png',
        colores: [
          ColorCatalogo(
            idColor: 2,
            nombre: 'Verde',
            codigoHex: '#269B57',
          ),
        ],
        variantes: [
          Variante(
            idVariante: 4,
            idTalla: 1,
            talla: '25',
            stock: 8,
            codigoBarras: 'NIK-001-VD-25',
          ),
          Variante(
            idVariante: 5,
            idTalla: 2,
            talla: '26',
            stock: 7,
            codigoBarras: 'NIK-001-VD-26',
          ),
        ],
      ),
      ColorProducto(
        idColorProducto: 3,
        imagen: 'nikeNegro.png',
        colores: [
          ColorCatalogo(
            idColor: 3,
            nombre: 'Negro',
            codigoHex: '#000000',
          ),
        ],
        variantes: [
          Variante(
            idVariante: 6,
            idTalla: 2,
            talla: '26',
            stock: 8,
            codigoBarras: 'NIK-001-NG-26',
          ),
          Variante(
            idVariante: 7,
            idTalla: 3,
            talla: '27',
            stock: 12,
            codigoBarras: 'NIK-001-NG-27',
          ),
        ],
      ),
      ColorProducto(
        idColorProducto: 4,
        imagen: 'nikeCafe.png',
        colores: [
          ColorCatalogo(
            idColor: 4,
            nombre: 'Café',
            codigoHex: '#795548',
          ),
        ],
        variantes: [
          Variante(
            idVariante: 8,
            idTalla: 1,
            talla: '25',
            stock: 6,
            codigoBarras: 'NIK-001-CF-25',
          ),
          Variante(
            idVariante: 9,
            idTalla: 2,
            talla: '26',
            stock: 9,
            codigoBarras: 'NIK-001-CF-26',
          ),
        ],
      ),
    ],
  ),

  Producto(
    idProducto: 2,
    sku: 'PIR-002',
    marca: 'Pirma',
    modelo: 'RS-X',
    precio: 1599,
    idCategoria: 2,
    categoria: 'Deportivo',
    estado: 'Activo',
    stockTotal: 11,
    colores: [
      ColorProducto(
        idColorProducto: 5,
        imagen: 'pirma.png',
        colores: [
          ColorCatalogo(
            idColor: 5,
            nombre: 'Gris',
            codigoHex: '#808080',
          ),
        ],
        variantes: [
          Variante(
            idVariante: 10,
            idTalla: 4,
            talla: '24',
            stock: 4,
            codigoBarras: 'PIR-002-GR-24',
          ),
          Variante(
            idVariante: 11,
            idTalla: 1,
            talla: '25',
            stock: 7,
            codigoBarras: 'PIR-002-GR-25',
          ),
        ],
      ),
    ],
  ),

  Producto(
    idProducto: 3,
    sku: 'ADD-003',
    marca: 'Adidas',
    modelo: 'SuperStar',
    precio: 1299,
    idCategoria: 2,
    categoria: 'Deportivo',
    estado: 'Activo',
    stockTotal: 11,
    colores: [
      ColorProducto(
        idColorProducto: 6,
        imagen: 'adidas.png',
        colores: [
          ColorCatalogo(
            idColor: 3,
            nombre: 'Negro',
            codigoHex: '#000000',
          ),
        ],
        variantes: [
          Variante(
            idVariante: 12,
            idTalla: 1,
            talla: '25',
            stock: 6,
            codigoBarras: 'ADD-003-NG-25',
          ),
          Variante(
            idVariante: 13,
            idTalla: 2,
            talla: '26',
            stock: 5,
            codigoBarras: 'ADD-003-NG-26',
          ),
        ],
      ),
    ],
  ),
];