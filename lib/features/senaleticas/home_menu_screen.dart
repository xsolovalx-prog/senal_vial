import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../qr_scanner/qr_scanner_screen.dart';
import 'senaletica_list_screen.dart';
import 'crear_senaletica_screen.dart';

/// Menú principal operativo mostrado únicamente a técnicos autenticados (RF-28).
///
/// Centraliza el acceso al escáner QR, al listado de señaléticas, al alta de
/// nuevos activos y al cierre de sesión seguro.
class HomeMenuScreen extends StatelessWidget {
  const HomeMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Señal Vial - Panel Técnico'),
        actions: [
          IconButton(
            tooltip: 'Cerrar sesión',
            icon: const Icon(Icons.logout),
            onPressed: () async => await FirebaseAuth.instance.signOut(),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: ListTile(
                leading: const CircleAvatar(child: Icon(Icons.engineering)),
                title: const Text('Técnico autenticado'),
                subtitle: Text(user?.email ?? 'Sin correo'),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              icon: const Icon(Icons.qr_code_scanner, size: 28),
              label: const Text('ESCANEAR CÓDIGO QR'),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const QrScannerScreen()),
              ),
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
              icon: const Icon(Icons.list_alt),
              label: const Text('CONSULTAR SEÑALÉTICAS'),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SenaleticaListScreen()),
              ),
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
              icon: const Icon(Icons.qr_code_2),
              label: const Text('GENERAR / DESCARGAR QR'),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SenaleticaListScreen(modoQr: true)),
              ),
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
              icon: const Icon(Icons.add_location_alt),
              label: const Text('REGISTRAR NUEVA SEÑALÉTICA'),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CrearSenaleticaScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}