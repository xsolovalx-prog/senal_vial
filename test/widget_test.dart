import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:senal_vial/app/theme.dart';
import 'package:senal_vial/data/qr_actions_service.dart';
import 'package:senal_vial/features/auth/login_screen.dart';
import 'package:senal_vial/features/qr_generator/qr_generator_screen.dart';

/// Pruebas de humo para inicio de sesión y generación de códigos QR (RF-28, RF-41, RF-42).
void main() {
  testWidgets('Renderiza pantalla de inicio de sesión Señal Vial',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: SenalVialTheme.lightTheme,
        home: const LoginScreen(),
      ),
    );

    expect(find.text('SEÑAL VIAL'), findsOneWidget);
    expect(find.text('INGRESAR'), findsOneWidget);
  });

  testWidgets('Renderiza pantalla de generación de QR con acciones principales',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: SenalVialTheme.lightTheme,
        home: const QrGeneratorScreen(
          codigoQR: 'SIG-0001',
          nombre: 'Disco Pare',
          ubicacionTexto: 'Av. Principal esq. Calle 2',
          mostrarBannerCreada: true,
        ),
      ),
    );

    expect(find.text('SIG-0001'), findsOneWidget);
    expect(find.text('Disco Pare'), findsOneWidget);
    expect(find.text('DESCARGAR QR (PNG)'), findsOneWidget);
    expect(find.text('IMPRIMIR ETIQUETA'), findsOneWidget);
    expect(find.text('COMPARTIR QR'), findsOneWidget);
  });

  test('Sanitiza el nombre de archivo PNG del código QR', () {
    expect(QrActionsService.buildFileName('SIG-0001'), 'QR_SIG-0001.png');
    expect(
      QrActionsService.buildFileName('SIG/00 01?'),
      'QR_SIG_00_01_.png',
    );
  });
}
