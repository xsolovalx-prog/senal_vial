import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../../data/firebase_service.dart';
import '../qr_generator/qr_generator_screen.dart';
import 'senaletica_detail_screen.dart';
import 'crear_senaletica_screen.dart';

/// Listado en tiempo real de señaléticas activas desde Cloud Firestore (RF-29 / TC-04).
///
/// Gestiona estados de carga, error y colección vacía, y permite abrir la
/// ficha de detalle de cada activo, generar su QR (RF-41) o registrar una nueva señalética.
class SenaleticaListScreen extends StatelessWidget {
  /// Si es `true`, al seleccionar una señalética se abre directamente su QR imprimible.
  final bool modoQr;

  const SenaleticaListScreen({super.key, this.modoQr = false});

  /// Asocia cada estado de conservación controlado a un color semántico.
  Color _colorEstado(String estado) {
    return switch (estado) {
      'Bueno' => Colors.green,
      'Regular' => Colors.orange,
      'Malo' => Colors.red,
      _ => Colors.grey,
    };
  }

  @override
  Widget build(BuildContext context) {
    final service = FirebaseService();

    return Scaffold(
      appBar: AppBar(
        title: Text(modoQr ? 'Generar QR de Señalética' : 'Señaléticas Activas'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const CrearSenaleticaScreen()),
        ),
        icon: const Icon(Icons.add),
        label: const Text('Nueva'),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: service.getSenaleticasStream(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Error al cargar datos: ${snapshot.error}'));
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final docs = snapshot.data?.docs ?? [];
          if (docs.isEmpty) {
            return const Center(child: Text('No hay señaléticas registradas aún.'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final doc = docs[index];
              final data = doc.data() as Map<String, dynamic>;
              final estado = data['estadoActual'] ?? 'Bueno';

              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: _colorEstado(estado).withValues(alpha: 0.15),
                    child: Icon(Icons.signpost, color: _colorEstado(estado)),
                  ),
                  title: Text('${data['codigoQR']} - ${data['nombre']}',
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(data['ubicacionTexto'] ?? ''),
                  trailing: Chip(
                    label: Text(estado, style: const TextStyle(color: Colors.white, fontSize: 12)),
                    backgroundColor: _colorEstado(estado),
                  ),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => modoQr
                          ? QrGeneratorScreen(
                              codigoQR: (data['codigoQR'] ?? doc.id).toString(),
                              nombre: (data['nombre'] ?? '').toString(),
                              ubicacionTexto: (data['ubicacionTexto'] ?? '').toString(),
                              estadoActual: estado.toString(),
                            )
                          : SenaleticaDetailScreen(senaleticaDoc: doc),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}