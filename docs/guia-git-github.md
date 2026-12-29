# Guía paso a paso para subir los cambios a GitHub — Señal Vial

> **Importante antes de empezar:** actualmente tu carpeta raíz (`Documents\senal_vial\`) **no tiene carpeta `.git`** y contiene una subcarpeta duplicada `senal_vial\senal_vial\` (donde sí está `lib\firebase_options.dart`).
> Antes de ejecutar `git push`, trabaja en una **sola copia** (tu clon real del repo `https://github.com/xsolovalx-prog/senal_vial`) y **no subas la subcarpeta duplicada `senal_vial/`**.

---

## Paso 1: Verifica que no se suban secretos ni archivos privados

Revisa que en `.gitignore` existan estas líneas (ya están configuradas):

```gitignore
android/key.properties
*.jks
*.keystore
android/app/google-services.json
lib/firebase_options.dart
**/android/key.properties
**/android/app/*.jks
**/android/app/*.keystore
```

---

## Paso 2: Copia los archivos actualizados a tu repositorio Git (si trabajas desde un clon aparte)

Si ya tienes clonado `https://github.com/xsolovalx-prog/senal_vial` en otra carpeta, copia solo estas rutas (no copies `build/`, `.dart_tool/`, `google-services.json`, `firebase_options.dart` ni `key.properties`):

- `pubspec.yaml` y `pubspec.lock`
- `android/app/src/main/AndroidManifest.xml`
- `android/app/src/main/kotlin/com/example/senal_vial/MainActivity.kt`
- `android/app/src/main/res/xml/qr_file_paths.xml`
- `lib/data/qr_actions_service.dart`
- `lib/features/qr_generator/qr_generator_screen.dart`
- `lib/features/senaleticas/crear_senaletica_screen.dart`
- `lib/features/senaleticas/senaletica_detail_screen.dart`
- `lib/features/senaleticas/senaletica_list_screen.dart`
- `lib/features/senaleticas/home_menu_screen.dart`
- `test/widget_test.dart`
- `specs/` (`01-requirements.md`, `03-architecture.md`, `06-test-plan.md`, `07-traceability.md`)
- `docs/` (`fichas-hitos-evidencias.md`, `guia-git-github.md`, `release-notes-v1.0.0.md`)
- `README.md` y `CHANGELOG.md`

---

## Paso 3: Conecta o revisa tu repositorio en PowerShell

Si estás dentro de una carpeta **que todavía no tiene `.git`** (como `Documents\senal_vial\senal_vial`):

```powershell
git init
git remote add origin https://github.com/xsolovalx-prog/senal_vial.git
git fetch origin
git checkout -b main
```

*(Si ya estás dentro del clon con `.git`, salta el Paso 3 y pasa al Paso 4.)*

---

## Paso 4: Revisa qué archivos se van a subir

```powershell
git status
```

Confirma que **NO** aparezcan:
- `google-services.json`
- `firebase_options.dart`
- `key.properties`
- `*.jks` / `*.keystore`
- `build/` o `.dart_tool/`
- Una subcarpeta duplicada `senal_vial/`

---

## Paso 5: Haz commits pequeños y descriptivos (recomendado por la pág. 7 del examen)

```powershell
# 1. Dependencia y funcionalidad nativa Android para descargar, imprimir y compartir QR
git add pubspec.yaml pubspec.lock android/app/src/main/AndroidManifest.xml android/app/src/main/kotlin/com/example/senal_vial/MainActivity.kt android/app/src/main/res/xml/qr_file_paths.xml
git commit -m "feat(android): agrega canal nativo para descargar, imprimir y compartir QR (RF-42)"

# 2. Pantalla generadora de QR e integración en navegación
git add lib/data/qr_actions_service.dart lib/features/qr_generator/qr_generator_screen.dart lib/features/senaleticas/crear_senaletica_screen.dart lib/features/senaleticas/senaletica_detail_screen.dart lib/features/senaleticas/senaletica_list_screen.dart lib/features/senaleticas/home_menu_screen.dart
git commit -m "feat(qr): implementa generacion, vista previa y exportacion de QR en la app (RF-41, RF-42)"

# 3. Pruebas automatizadas
git add test/widget_test.dart
git commit -m "test(qr): agrega pruebas de widget y sanitizacion de nombre PNG"

# 4. Documentacion SDD, hitos, declaracion de autoria y matriz de pruebas
git add specs/ docs/ README.md CHANGELOG.md
git commit -m "docs: actualiza SDD, hitos, matriz de pruebas y declaracion de autoria"
```

---

## Paso 6: Sube los cambios a GitHub

```powershell
git push -u origin main
```

---

## Paso 7: (Recomendado) Recompila APK/AAB release y crea el Release con el nuevo QR

```powershell
flutter build apk --release
flutter build appbundle --release
jarsigner -verify build/app/outputs/bundle/release/app-release.aab

git tag -a v1.1.0 -m "Release v1.1.0 - Agrega generacion, descarga e impresion de QR (RF-41, RF-42)"
git push origin v1.1.0
```

Luego en GitHub (`https://github.com/xsolovalx-prog/senal_vial/releases/new`):
1. Selecciona el tag **`v1.1.0`**.
2. Título: **`Señal Vial v1.1.0 — MVP Android con Generación e Impresión de QR`**.
3. Pega el contenido actualizado de `docs/release-notes-v1.0.0.md` (ajustando la versión si creas `v1.1.0`).
4. Adjunta **`build/app/outputs/flutter-apk/app-release.apk`**.
5. Publica el Release y entrega **`app-release.aab`** en Moodle (**sin subir `key.properties` ni el `.jks`**).
