import 'package:flutter/services.dart';

/// Servicio nativo para descargar, imprimir y compartir etiquetas QR (RF-42).
///
/// Utiliza el canal `com.example.senal_vial/qr_actions` implementado en
/// `MainActivity.kt` sin requerir plugins externos adicionales.
class QrActionsService {
  static const MethodChannel _channel =
      MethodChannel('com.example.senal_vial/qr_actions');

  /// Genera un nombre de archivo PNG seguro a partir de [codigoQR].
  static String buildFileName(String codigoQR) {
    final sanitized =
        codigoQR.trim().replaceAll(RegExp(r'[^A-Za-z0-9._-]'), '_');
    return 'QR_${sanitized.isEmpty ? 'senal_vial' : sanitized}.png';
  }

  /// Guarda la imagen PNG del QR en la galería del dispositivo (`Pictures/SenalVial`).
  Future<String> saveQrPng({
    required Uint8List bytes,
    required String codigoQR,
  }) async {
    try {
      final result = await _channel.invokeMethod<String>('saveQrPng', {
        'bytes': bytes,
        'fileName': buildFileName(codigoQR),
      });
      if (result == null || result.isEmpty) {
        throw Exception('No se confirmó la ruta de guardado del código QR.');
      }
      return result;
    } on MissingPluginException {
      throw Exception('La descarga de QR solo está disponible en Android.');
    } on PlatformException catch (e) {
      throw Exception(e.message ?? 'Error al descargar el código QR.');
    }
  }

  /// Abre el diálogo nativo de impresión de Android con la etiqueta QR.
  Future<void> printQrImage({
    required Uint8List bytes,
    required String codigoQR,
  }) async {
    try {
      await _channel.invokeMethod<bool>('printQrImage', {
        'bytes': bytes,
        'jobName': 'QR_${codigoQR.trim()}',
      });
    } on MissingPluginException {
      throw Exception('La impresión de QR solo está disponible en Android.');
    } on PlatformException catch (e) {
      throw Exception(e.message ?? 'Error al abrir el servicio de impresión.');
    }
  }

  /// Comparte la imagen PNG del QR mediante el selector nativo de Android.
  Future<void> shareQrImage({
    required Uint8List bytes,
    required String codigoQR,
    String nombre = '',
  }) async {
    final cleanCode = codigoQR.trim();
    final label = nombre.trim().isNotEmpty ? '$cleanCode - ${nombre.trim()}' : cleanCode;
    try {
      await _channel.invokeMethod<bool>('shareQrImage', {
        'bytes': bytes,
        'fileName': buildFileName(cleanCode),
        'text': 'Código QR Señal Vial: $label',
      });
    } on MissingPluginException {
      throw Exception('Compartir QR solo está disponible en Android.');
    } on PlatformException catch (e) {
      throw Exception(e.message ?? 'Error al compartir el código QR.');
    }
  }
}
