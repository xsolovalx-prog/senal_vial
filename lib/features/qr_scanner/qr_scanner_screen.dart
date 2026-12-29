import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../../data/firebase_service.dart';
import '../senaleticas/senaletica_detail_screen.dart';

/// Escáner de códigos QR mediante la cámara real del dispositivo (RF-33 / RF-43).
///
/// Implementa control antirebote (`_isProcessing`) para evitar lecturas
/// duplicadas, informa códigos no registrados (TC-06) y ofrece recuperación
/// amigable cuando el permiso de cámara es denegado (TC-07).
class QrScannerScreen extends StatefulWidget {
  const QrScannerScreen({super.key});

  @override
  State<QrScannerScreen> createState() => _QrScannerScreenState();
}

class _QrScannerScreenState extends State<QrScannerScreen> {
  final MobileScannerController _controller = MobileScannerController();
  final FirebaseService _service = FirebaseService();
  bool _isProcessing = false; // Evita lecturas repetidas

  /// Resuelve el primer código QR detectado contra la colección `senaleticas`.
  Future<void> _onDetect(BarcodeCapture capture) async {
    if (_isProcessing) return;
    final code = capture.barcodes.firstOrNull?.rawValue;
    if (code == null || code.isEmpty) return;

    setState(() => _isProcessing = true);
    await _controller.stop();

    try {
      final doc = await _service.getSenaleticaByQr(code);
      if (!mounted) return;

      if (doc == null) {
        // TC-06: QR desconocido
        await showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('QR no registrado'),
            content: Text('El código "$code" no corresponde a una señalética activa.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Reintentar'),
              ),
            ],
          ),
        );
        setState(() => _isProcessing = false);
        await _controller.start();
      } else {
        // TC-05: QR válido -> Navegar a ficha
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => SenaleticaDetailScreen(senaleticaDoc: doc),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al consultar QR: $e')),
        );
        setState(() => _isProcessing = false);
        await _controller.start();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Escanear Código QR')),
      body: Stack(
        children: [
          MobileScanner(
            controller: _controller,
            onDetect: _onDetect,
            // TC-07: Manejo de permiso denegado
            errorBuilder: (context, error, child) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.no_photography, size: 64, color: Colors.red),
                      const SizedBox(height: 16),
                      const Text(
                        'Permiso de cámara denegado o cámara no disponible.',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Habilita el permiso de cámara en los ajustes de Android para escanear señaléticas.',
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Volver al inicio'),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          if (_isProcessing)
            Container(
              color: Colors.black54,
              child: const Center(child: CircularProgressIndicator(color: Colors.amber)),
            ),
        ],
      ),
    );
  }
}