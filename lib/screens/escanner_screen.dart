
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class EscannerScreen extends StatefulWidget {
  const EscannerScreen({super.key});

  @override
  State<EscannerScreen> createState() => _EscannerScreenState();
}

class _EscannerScreenState extends State<EscannerScreen> {
  bool _codigoDetectado = false;

  void _detectarCodigo(BarcodeCapture captura) {
    if (_codigoDetectado) return;

    for (final codigo in captura.barcodes) {
      final valor = codigo.rawValue?.trim();

      if (valor != null && valor.isNotEmpty) {
        _codigoDetectado = true;
        Navigator.pop(context, valor);
        return;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Escanear producto',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Coloca el código QR o de barras dentro del recuadro.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15),
            ),
          ),
          Expanded(
            child: Stack(
              alignment: Alignment.center,
              children: [
                MobileScanner(
                  onDetect: _detectarCodigo,
                ),
                IgnorePointer(
                  child: Container(
                    width: 280,
                    height: 180,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.greenAccent,
                        width: 3,
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              'La cámara identificará el código automáticamente.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}
