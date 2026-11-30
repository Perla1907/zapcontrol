import 'package:flutter/material.dart';

const List<String> marcas = [
  'Nike',
  'Adidas',
  'Puma',
  'Reebok',
  'New Balance',
];

const List<String> tallas = [
  '22',
  '23',
  '24',
  '25',
  '26',
  '27',
  '28',
  '29',
  '30',
];


const List<String> ubicaciones = [
  'Estante A1',
  'Estante A2',
  'Estante A3',
  'Estante B1',
  'Bodega',
];

const List<String> categorias = [
  'Deportivo',
  'Casual',
  'Botin',
  'Sandalias',
  'Outdoor',
];

/// Consecutivo para generar SKU y código de barras (sustituir por backend).
int _consecutivo = 5;

int siguienteConsecutivo() => ++_consecutivo;
