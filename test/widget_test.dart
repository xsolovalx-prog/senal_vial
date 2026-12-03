import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:senal_vial/app/theme.dart';
import 'package:senal_vial/features/auth/login_screen.dart';

void main() {
  testWidgets('Renderiza pantalla de inicio de sesión Señal Vial', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: SenalVialTheme.lightTheme,
        home: const LoginScreen(),
      ),
    );

    expect(find.text('SEÑAL VIAL'), findsOneWidget);
    expect(find.text('INGRESAR'), findsOneWidget);
  });
}