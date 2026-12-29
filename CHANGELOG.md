# Changelog — Señal Vial

Todos los cambios relevantes de este proyecto se documentan en este archivo siguiendo [Keep a Changelog](https://keepachangelog.com/es-ES/1.1.0/) y [Semantic Versioning](https://semver.org/lang/es/).

## [1.0.0] - 2026-12-03 *(documentación y kit Play completados 2026-12-28)*

### Agregado
- **Especificaciones SDD (`/specs`):** contexto, requerimientos, historias de usuario, arquitectura, modelo de datos y reglas Firebase, especificación UI, plan de pruebas (`TC-01` a `TC-12`), matriz de trazabilidad y notas de release.
- **Autenticación y protección de rutas (`RF-28`):** inicio y cierre de sesión con Firebase Authentication (`correo/contraseña`), validación de campos, mensajes de error comprensibles y guarda reactiva `AuthGate`.
- **Señaléticas (`RF-29`, `RF-30`):** menú técnico, listado en tiempo real desde Cloud Firestore, ficha de detalle con actualización reactiva y formulario validado para registrar nuevas señaléticas sin duplicados.
- **Escáner QR (`RF-33`, `RF-43`):** lectura en vivo mediante cámara real (`mobile_scanner`), control antirebote, manejo de QR no registrado y recuperación ante permiso de cámara denegado.
- **Inspecciones y fotografía real (`RF-31`, `RF-32`, `RF-34`, `RF-35`, `RF-37`):** selector controlado de estado (`Bueno`, `Regular`, `Malo`), observación obligatoria, recomendación opcional, captura con cámara real (`image_picker`), vista previa, subida a Firebase Storage con metadatos y escritura atómica `WriteBatch` en Cloud Firestore.
- **Historial (`RF-45`):** consulta en tiempo real por señalética ordenada de más reciente a más antigua con visualización de fotografía asociada.
- **Identidad visual:** tema Material 3 (`SenalVialTheme`) y configuración de íconos launcher Android con `flutter_launcher_icons`.
- **Empaquetado y firma:** configuración de firma release con `android/key.properties` y compilación de `app-release.apk` (`66 MB`) y `app-release.aab` firmado (`61 MB`, verificado con `jarsigner`).
- **Material comercial Google Play (`assets/store_listing/`):** ícono `512 × 512 px` PNG 32 bits full-bleed, *feature graphic* `1024 × 500 px` PNG 24 bits sin transparencia, ficha comercial completa y guía de capturas reales.
- **Documentación de cierre (`docs/`):** reglas Firebase (`firestore.rules`, `storage.rules`), plantilla `android/key.properties.example`, fichas de evidencias Hitos 1–5, notas de release y guía de defensa individual.

### Actualizado (2026-12-29)
- **Generación y exportación de QR (`RF-41`, `RF-42`):** agregado `qr_flutter: ^4.1.0`, pantalla `QrGeneratorScreen`, servicio `QrActionsService` y canal nativo Android en `MainActivity.kt` (`MediaStore`, `PrintManager`, `FileProvider`) con `qr_file_paths.xml`.
- **Navegación y pruebas:** integrado el acceso al QR tras crear señalética, en la ficha de detalle, en el listado (`modoQr`) y en el menú técnico; agregadas pruebas de humo en `test/widget_test.dart` (3/3 aprobadas).
- **Documentación:** actualizadas especificaciones SDD (`01`, `03`, `06`, `07`), `README.md`, `docs/fichas-hitos-evidencias.md` (declaración de autoría, Hitos 1–5 y matriz de pruebas mínima), `docs/release-notes-v1.0.0.md` y creada `docs/guia-git-github.md`.

### Corregido
- **`.gitignore`:** separada la regla `android/app/google-services.json` que se encontraba concatenada a `*.keystore` y agregada `**/android/app/*.keystore`.
- **Limpieza de código:** eliminados imports comentados duplicados y agregada documentación Dartdoc (`///`) en `lib/` y `test/`.
