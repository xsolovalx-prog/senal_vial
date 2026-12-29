// lib/app/auth_gate.dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../features/auth/login_screen.dart';
import '../features/senaleticas/home_menu_screen.dart';

/// Compuerta de autenticación que escucha en tiempo real la sesión de Firebase (RF-28).
///
/// Si existe un usuario autenticado dirige a [HomeMenuScreen]; en caso
/// contrario bloquea el acceso a vistas privadas y muestra [LoginScreen].
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        if (snapshot.hasData) {
          return const HomeMenuScreen(); // Sesión activa
        }
        return const LoginScreen(); // Bloquea vistas privadas si no hay sesión
      },
    );
  }
}