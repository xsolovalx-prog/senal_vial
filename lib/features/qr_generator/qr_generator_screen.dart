import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../app/theme.dart';
import '../../data/qr_actions_service.dart';

/// Tipo de acción en curso para evitar pulsaciones repetidas.
enum _QrAction { download, print, share }

/// Pantalla para generar, previsualizar, descargar, imprimir y compartir el
/// código QR único de una señalética (RF-41 / RF-42).
///
/// El QR codifica únicamente el identificador [codigoQR] (ej. `SIG-0001`),
/// sin incluir datos personales ni credenciales.
class QrGeneratorScreen extends StatefulWidget {
  final String codigoQR;
  final String nombre;
  final String ubicacionTexto;
  final String estadoActual;
  final bool mostrarBannerCreada;

  const QrGeneratorScreen({
    super.key,
    required this.codigoQR,
    this.nombre = '',
    this.ubicacionTexto = '',
    this.estadoActual = '',
    this.mostrarBannerCreada = false,
  });

  @override
  State<QrGeneratorScreen> createState() => _QrGeneratorScreenState();
}

class _QrGeneratorScreenState extends State<QrGeneratorScreen> {
  final GlobalKey _labelKey = GlobalKey();
  final QrActionsService _actions = QrActionsService();
  _QrAction? _activeAction;

  bool get _isBusy => _activeAction != null;

  /// Renderiza la etiqueta visual del QR a bytes PNG de alta resolución.
  Future<Uint8List> _capturarEtiquetaPng() async {
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) {
      throw Exception('La pantalla se cerró antes de generar el código QR.');
    }
    final labelContext = _labelKey.currentContext;
    if (labelContext == null) {
      throw Exception('No se pudo preparar la vista del código QR.');
    }
    final boundary = labelContext.findRenderObject() as RenderRepaintBoundary?;
    if (boundary == null) {
      throw Exception('No se pudo renderizar la etiqueta QR.');
    }
    final ui.Image image = await boundary.toImage(pixelRatio: 3.0);
    try {
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      if (byteData == null) {
        throw Exception('No se pudo codificar el código QR como PNG.');
      }
      return byteData.buffer.asUint8List();
    } finally {
      image.dispose();
    }
  }

  Future<void> _ejecutarAccion(_QrAction action) async {
    if (_isBusy) return;
    setState(() => _activeAction = action);

    try {
      final pngBytes = await _capturarEtiquetaPng();
      switch (action) {
        case _QrAction.download:
          final location = await _actions.saveQrPng(
            bytes: pngBytes,
            codigoQR: widget.codigoQR,
          );
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('QR descargado en $location'),
              backgroundColor: Colors.green,
            ),
          );
        case _QrAction.print:
          await _actions.printQrImage(
            bytes: pngBytes,
            codigoQR: widget.codigoQR,
          );
        case _QrAction.share:
          await _actions.shareQrImage(
            bytes: pngBytes,
            codigoQR: widget.codigoQR,
            nombre: widget.nombre,
          );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString().replaceFirst('Exception: ', '')),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) setState(() => _activeAction = null);
    }
  }

  Future<void> _copiarCodigo() async {
    await Clipboard.setData(ClipboardData(text: widget.codigoQR.trim()));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Código copiado al portapapeles.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cleanCode = widget.codigoQR.trim();

    return Scaffold(
      appBar: AppBar(
        title: Text('QR: $cleanCode'),
        actions: [
          IconButton(
            tooltip: 'Copiar código',
            icon: const Icon(Icons.copy),
            onPressed: _copiarCodigo,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (widget.mostrarBannerCreada)
              Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  border: Border.all(color: Colors.green.shade300),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Icon(Icons.check_circle, color: Colors.green.shade700),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Señalética registrada. Ya puedes descargar, imprimir o compartir su código QR.',
                        style: TextStyle(color: Colors.green.shade900),
                      ),
                    ),
                  ],
                ),
              ),

            // Etiqueta imprimible capturada como PNG para descarga/impresión/compartir.
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 340),
                child: RepaintBoundary(
                  key: _labelKey,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: SenalVialTheme.darkAsphalt,
                        width: 2,
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          decoration: const BoxDecoration(
                            color: SenalVialTheme.darkAsphalt,
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(12),
                            ),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.traffic_rounded,
                                color: SenalVialTheme.primaryAmber,
                                size: 22,
                              ),
                              SizedBox(width: 8),
                              Text(
                                'SEÑAL VIAL',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 1.4,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          height: 4,
                          color: SenalVialTheme.primaryAmber,
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(24, 22, 24, 18),
                          child: Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                color: Colors.white,
                                child: QrImageView(
                                  data: cleanCode,
                                  version: QrVersions.auto,
                                  size: 220,
                                  backgroundColor: Colors.white,
                                  gapless: true,
                                  errorCorrectionLevel: QrErrorCorrectLevel.M,
                                  eyeStyle: const QrEyeStyle(
                                    eyeShape: QrEyeShape.square,
                                    color: Colors.black,
                                  ),
                                  dataModuleStyle: const QrDataModuleStyle(
                                    dataModuleShape: QrDataModuleShape.square,
                                    color: Colors.black,
                                  ),
                                  semanticsLabel: 'Código QR $cleanCode',
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                cleanCode,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 1.2,
                                  color: SenalVialTheme.darkAsphalt,
                                ),
                              ),
                              if (widget.nombre.trim().isNotEmpty) ...[
                                const SizedBox(height: 4),
                                Text(
                                  widget.nombre.trim(),
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: SenalVialTheme.darkAsphalt,
                                  ),
                                ),
                              ],
                              if (widget.ubicacionTexto.trim().isNotEmpty) ...[
                                const SizedBox(height: 4),
                                Text(
                                  widget.ubicacionTexto.trim(),
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.grey.shade700,
                                  ),
                                ),
                              ],
                              const SizedBox(height: 12),
                              Text(
                                'Escanear con app Señal Vial para inspecciones',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.shield_outlined, color: Colors.blue.shade800, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Privacidad: este código QR solo almacena el identificador único ($cleanCode), sin datos personales.',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.blue.shade900,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),
            ElevatedButton.icon(
              onPressed: _isBusy ? null : () => _ejecutarAccion(_QrAction.download),
              icon: _activeAction == _QrAction.download
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.download),
              label: const Text('DESCARGAR QR (PNG)'),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
              ),
              onPressed: _isBusy ? null : () => _ejecutarAccion(_QrAction.print),
              icon: _activeAction == _QrAction.print
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.print),
              label: const Text('IMPRIMIR ETIQUETA'),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
              ),
              onPressed: _isBusy ? null : () => _ejecutarAccion(_QrAction.share),
              icon: _activeAction == _QrAction.share
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.share),
              label: const Text('COMPARTIR QR'),
            ),
          ],
        ),
      ),
    );
  }
}
