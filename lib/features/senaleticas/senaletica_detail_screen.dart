import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../data/firebase_service.dart';
import '../inspecciones/inspeccion_form_screen.dart';
import '../qr_generator/qr_generator_screen.dart';

/// Ficha de detalle de una señalética con su historial de inspecciones (RF-29 / RF-45).
///
/// Escucha cambios en tiempo real del documento en Firestore para reflejar de
/// inmediato el último `estadoActual` tras guardar una nueva inspección, y
/// lista las inspecciones anteriores ordenadas de más reciente a más antigua.
class SenaleticaDetailScreen extends StatelessWidget {
  /// Documento inicial obtenido desde el listado o el escáner QR.
  final DocumentSnapshot senaleticaDoc;

  const SenaleticaDetailScreen({super.key, required this.senaleticaDoc});

  void _abrirQr(BuildContext context, Map<String, dynamic> data, String senaleticaId, String estadoActual) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => QrGeneratorScreen(
          codigoQR: (data['codigoQR'] ?? senaleticaId).toString(),
          nombre: (data['nombre'] ?? '').toString(),
          ubicacionTexto: (data['ubicacionTexto'] ?? '').toString(),
          estadoActual: estadoActual,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final service = FirebaseService();
    final senaleticaId = senaleticaDoc.id;
    final initialData = (senaleticaDoc.data() as Map<String, dynamic>?) ?? {};

    return Scaffold(
      appBar: AppBar(
        title: Text('Ficha: $senaleticaId'),
        actions: [
          IconButton(
            tooltip: 'Ver / descargar QR',
            icon: const Icon(Icons.qr_code_2),
            onPressed: () => _abrirQr(
              context,
              initialData,
              senaleticaId,
              (initialData['estadoActual'] ?? 'Bueno').toString(),
            ),
          ),
        ],
      ),
      body: StreamBuilder<DocumentSnapshot>(
        // Escucha cambios en tiempo real cuando se actualiza el estado tras una inspección
        stream: FirebaseFirestore.instance.collection('senaleticas').doc(senaleticaId).snapshots(),
        builder: (context, docSnap) {
          final data = (docSnap.data?.data() ?? senaleticaDoc.data()) as Map<String, dynamic>;
          final estadoActual = data['estadoActual'] ?? 'Bueno';

          return Column(
            children: [
              // Tarjeta de datos de la señalética
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                color: Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(data['nombre'] ?? '',
                              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                        ),
                        const SizedBox(width: 8),
                        Chip(label: Text('Estado: $estadoActual')),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text('Ubicación: ${data['ubicacionTexto'] ?? 'No especificada'}'),
                    if ((data['descripcion'] ?? '').toString().isNotEmpty)
                      Text('Descripción: ${data['descripcion']}'),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.assignment_add),
                        label: const Text('REGISTRAR NUEVA INSPECCIÓN'),
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => InspeccionFormScreen(
                              senaleticaId: senaleticaId,
                              estadoActual: estadoActual,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        icon: const Icon(Icons.qr_code_2),
                        label: const Text('VER / DESCARGAR / IMPRIMIR QR'),
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size.fromHeight(48),
                        ),
                        onPressed: () => _abrirQr(context, data, senaleticaId, estadoActual.toString()),
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              const Padding(
                padding: EdgeInsets.all(12),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Historial de Inspecciones',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
              // RF-45: Listado ordenado de más reciente a más antigua
              Expanded(
                child: StreamBuilder<QuerySnapshot>(
                  stream: service.getHistorialStream(senaleticaId),
                  builder: (context, histSnap) {
                    if (histSnap.hasError) {
                      return Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text('Error al cargar historial: ${histSnap.error}'),
                      );
                    }
                    if (histSnap.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    final inspecciones = histSnap.data?.docs ?? [];
                    if (inspecciones.isEmpty) {
                      return const Center(child: Text('Sin inspecciones registradas.'));
                    }

                    return ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      itemCount: inspecciones.length,
                      itemBuilder: (context, index) {
                        final insp = inspecciones[index].data() as Map<String, dynamic>;
                        final ts = insp['fechaHora'] as Timestamp?;
                        final fechaStr = ts != null
                            ? DateFormat('dd/MM/yyyy HH:mm').format(ts.toDate())
                            : 'Guardando fecha...';

                        return Card(
                          margin: const EdgeInsets.only(bottom: 10),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(fechaStr, style: const TextStyle(fontWeight: FontWeight.bold)),
                                    Chip(label: Text(insp['estadoConservacion'] ?? '')),
                                  ],
                                ),
                                Text('Técnico: ${insp['tecnicoEmail'] ?? insp['tecnicoUid']}'),
                                const SizedBox(height: 6),
                                Text('Observación: ${insp['observacion'] ?? ''}'),
                                if ((insp['recomendacion'] ?? '').toString().isNotEmpty)
                                  Text('Recomendación: ${insp['recomendacion']}'),
                                if ((insp['fotoUrl'] ?? '').toString().isNotEmpty) ...[
                                  const SizedBox(height: 8),
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Image.network(
                                      insp['fotoUrl'],
                                      height: 150,
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                      errorBuilder: (_, __, ___) =>
                                          const Text('No se pudo cargar la imagen'),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}