import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'firebase_options.dart';
import 'app/theme.dart';
import 'app/auth_gate.dart';

/// Punto de entrada de la aplicación móvil **Señal Vial**.
///
/// Inicializa los enlaces de Flutter y la instancia de Firebase antes de
/// montar el árbol principal de widgets protegido por [AuthGate].
void main() async {
  // Asegura la inicialización del engine antes de llamadas asíncronas nativas.
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const SenalVialApp());
}

/// Widget raíz que configura la identidad visual y la navegación inicial.
class SenalVialApp extends StatelessWidget {
  const SenalVialApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Señal Vial',
      debugShowCheckedModeBanner: false,
      theme: SenalVialTheme.lightTheme,
      // Protege las pantallas operativas verificando el estado de sesión (RF-28).
      home: const AuthGate(),
    );
  }
}