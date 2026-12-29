# 08 - Plan y Notas de Release: Señal Vial

## 1. Versión y metadatos de release
- **Versión:** `v1.0.0` (`version: 1.0.0+1` en `pubspec.yaml`)
- **Plataforma:** Android
- **Application ID:** `com.example.senal_vial`
- **Repositorio:** https://github.com/xsolovalx-prog/senal_vial
- **Tag y GitHub Release:** `v1.0.0` — https://github.com/xsolovalx-prog/senal_vial/releases/tag/v1.0.0
- **Texto listo para publicar en GitHub Release:** [`docs/release-notes-v1.0.0.md`](../docs/release-notes-v1.0.0.md)

## 2. Instrucciones de compilación (sin exponer secretos)
1. Verificar entorno Flutter y dependencias actualizadas:
   ```bash
   flutter pub get
   ```
2. Asegurar la existencia local de los archivos privados **excluidos de Git**:
   - `android/app/google-services.json`
   - `lib/firebase_options.dart`
   - `android/app/upload-keystore.jks`
   - `android/key.properties` (usar [`android/key.properties.example`](../android/key.properties.example) como referencia con valores ficticios)
3. Generar APK release:
   ```bash
   flutter build apk --release
   ```
4. Generar Android App Bundle (`.aab`) firmado:
   ```bash
   flutter build appbundle --release
   ```
5. Verificar firma del `.aab` (sin revelar contraseñas):
   ```bash
   jarsigner -verify build/app/outputs/bundle/release/app-release.aab
   keytool -printcert -jarfile build/app/outputs/bundle/release/app-release.aab
   ```

## 3. Binarios generados y verificación de integridad

| Artefacto | Ruta local | Tamaño | SHA-256 |
| :--- | :--- | :--- | :--- |
| **APK Release** | `build/app/outputs/flutter-apk/app-release.apk` | `66 MB` | `68826443c5aad4080352a172b95f99347d9688ec837dda11786ec51d9d333a43` |
| **AAB Release Firmado** | `build/app/outputs/bundle/release/app-release.aab` | `61 MB` | `3743645cda1218e1c14c0e6271f090c20b0b3de3cfdf3ee2cbb1067578e9908d` |

### Ficha pública del certificado de firma (sin secretos)
- **Estado `jarsigner -verify`:** `jar verified.` *(advertencia normal por certificado autofirmado de upload keystore)*
- **Owner / Issuer:** `CN=Valeska Morales, OU=Unknown, O=Unknown, L=Antofagasta, ST=Antofagasta, C=Unknown`
- **Vigencia:** `2026-12-01` hasta `2054-04-18`
- **Algoritmo:** `SHA384withRSA` (`2048-bit RSA key`)
- **Serial:** `81efabeb37009f5c`
- **SHA-1 pública:** `48:CF:B0:7D:5E:DE:5E:72:92:43:9E:38:44:6B:B9:96:B1:06:95:ED`
- **SHA-256 pública:** `C8:65:A9:D3:58:AD:F5:FB:E7:F9:DE:6D:69:2F:22:EB:8A:1C:BB:2B:93:7F:AC:38:C3:1A:3F:E1:3C:86:88:17`

## 4. Pasos para publicar el GitHub Release `v1.0.0`
1. Confirmar y subir los cambios documentales a `main`:
   ```bash
   git add .
   git commit -m "docs: completa SDD, README, CHANGELOG, comentarios y kit Play Store"
   git push origin main
   ```
2. Crear y subir el tag versionado:
   ```bash
   git tag -a v1.0.0 -m "Release v1.0.0 - MVP Señal Vial"
   git push origin v1.0.0
   ```
3. En GitHub (`https://github.com/xsolovalx-prog/senal_vial/releases/new`):
   - Seleccionar el tag `v1.0.0`.
   - Título: `Señal Vial v1.0.0 — MVP Android`.
   - Pegar el contenido de [`docs/release-notes-v1.0.0.md`](../docs/release-notes-v1.0.0.md).
   - Adjuntar como asset el archivo `build/app/outputs/flutter-apk/app-release.apk`.
   - Publicar el release y probar la instalación del APK descargado en un dispositivo Android físico.
4. Entregar `app-release.aab` por el medio indicado en Moodle (**sin** subir el keystore ni `key.properties`).

## 5. Resumen de cambios en `v1.0.0`
Ver detalle completo en [`CHANGELOG.md`](../CHANGELOG.md).
