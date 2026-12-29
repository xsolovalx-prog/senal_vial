# Señal Vial v1.0.0 — MVP Android

Primera versión estable (**MVP**) de **Señal Vial**, aplicación móvil Android desarrollada en **Flutter / Dart** con backend en **Firebase** para que técnicos de terreno consulten y registren señaléticas, identifiquen activos mediante código QR real, documenten inspecciones con evidencia fotográfica y revisen su historial de conservación.

## Funcionalidades incluidas
- **Autenticación segura (`RF-28`):** inicio y cierre de sesión con Firebase Authentication (`correo/contraseña`) y protección reactiva de vistas privadas (`AuthGate`).
- **Gestión de señaléticas (`RF-29`, `RF-30`):** menú técnico, listado en tiempo real desde Cloud Firestore, ficha de detalle y creación de nuevas señaléticas con código QR único (sin datos personales).
- **Escáner y ficha QR (`RF-33`, `RF-43`, `RF-44`):** lectura mediante cámara (`mobile_scanner`) con control antirebote, mensaje claro ante QR no registrado, recuperación ante permiso de cámara denegado y apertura de la ficha del activo.
- **Generación y exportación de QR (`RF-41`, `RF-42`):** etiqueta QR imprimible con `qr_flutter` (solo `codigoQR`, sin datos personales), descarga en PNG (`Pictures/SenalVial` vía `MediaStore`), impresión nativa (`PrintManager`) y compartir (`FileProvider`).
- **Inspecciones y fotografía real (`RF-31`, `RF-32`, `RF-34`, `RF-35`, `RF-37`):** captura con cámara real (`image_picker`), vista previa, selección controlada del estado (`Bueno`, `Regular`, `Malo`), observación técnica obligatoria, recomendación opcional, carga a Firebase Storage y guardado atómico (`WriteBatch`) en Firestore.
- **Historial por activo (`RF-45`):** listado de inspecciones ordenado de más reciente a más antigua con vista de fotografía asociada.
- **Identidad visual y kit Google Play:** tema Material 3 (`SenalVialTheme`), ícono `512 × 512 px`, *feature graphic* `1024 × 500 px` y ficha comercial en `assets/store_listing/`.

## Fuera de alcance en esta versión
- Operación sin conexión / offline-first y sincronización diferida (`RF-38`, `RF-39`, `RF-40`).
- Reemplazo/desactivación de códigos QR dentro de la app (`RF-46`).

## Instrucciones de instalación del APK
1. Descarga **`app-release.apk`** desde los *Assets* de este release.
2. En tu dispositivo Android, habilita temporalmente la instalación desde fuentes desconocidas para tu navegador o explorador de archivos.
3. Abre el APK para instalar **Señal Vial**.
4. Concede el permiso de **Cámara** cuando la app lo solicite para escanear códigos QR y capturar fotografías de inspección.
5. Inicia sesión con una cuenta técnica registrada en Firebase Authentication (requiere conexión a internet activa).

## Integridad y verificación
- **APK Release (`app-release.apk`):** `66 MB`
  - `SHA-256`: `68826443c5aad4080352a172b95f99347d9688ec837dda11786ec51d9d333a43`
- **AAB Firmado (`app-release.aab`, entregado por plataforma docente):** `61 MB`
  - `SHA-256`: `3743645cda1218e1c14c0e6271f090c20b0b3de3cfdf3ee2cbb1067578e9908d`
  - Verificación `jarsigner -verify`: `jar verified.`
  - Huella pública SHA-256 del certificado: `C8:65:A9:D3:58:AD:F5:FB:E7:F9:DE:6D:69:2F:22:EB:8A:1C:BB:2B:93:7F:AC:38:C3:1A:3F:E1:3C:86:88:17`

## Documentación completa
- [`README.md`](../README.md) · [`CHANGELOG.md`](../CHANGELOG.md) · [`specs/`](../specs/) · [`docs/fichas-hitos-evidencias.md`](fichas-hitos-evidencias.md)
