# Señal Vial — Aplicación Móvil de Inspección en Terreno

Aplicación móvil Android desarrollada en **Flutter / Dart** con persistencia en **Firebase** para que técnicos autenticados consulten y creen señaléticas viales, identifiquen activos mediante código QR real, registren inspecciones con evidencia fotográfica capturada con la cámara del dispositivo y revisen el historial de conservación en tiempo real.

> **Actividad Práctica N°3** — Módulo **CS-430-0 Desarrollo de Aplicaciones Móviles**
> **Estudiante:** Valeska Jamilet Morales Hans
> **Docente:** Iván Estrada Ríos
> **Versión actual:** `v1.0.0` (`1.0.0+1`)
> **Repositorio:** https://github.com/xsolovalx-prog/senal_vial
> **GitHub Release:** https://github.com/xsolovalx-prog/senal_vial/releases/tag/v1.0.0 *(crear y adjuntar `app-release.apk`)*

---

## 1. Alcance implementado (MVP) y exclusiones

### Requerimientos funcionales implementados
| ID | Requerimiento | Estado |
| :--- | :--- | :--- |
| **RF-28** | Autenticación de técnicos (inicio/cierre de sesión Firebase Auth y bloqueo de pantallas privadas con `AuthGate`) | Implementado |
| **RF-29** | Consulta en tiempo real de señaléticas activas desde Cloud Firestore y ficha de detalle | Implementado |
| **RF-30** | Creación de nueva señalética desde terreno con validación de campos y código QR único | Implementado |
| **RF-31 / RF-32** | Captura fotográfica real con cámara (`image_picker`), vista previa y carga a Firebase Storage con metadatos | Implementado |
| **RF-33 / RF-43** | Escaneo de código QR en vivo con cámara (`mobile_scanner`), antirebote y resolución del activo | Implementado |
| **RF-34** | Registro atómico (`WriteBatch`) de inspección vinculada a señalética, fecha/hora del servidor y técnico | Implementado |
| **RF-35** | Actualización controlada del estado de conservación (`Bueno`, `Regular` o `Malo`) | Implementado |
| **RF-37** | Registro de observaciones técnicas obligatorias y recomendaciones opcionales | Implementado |
| **RF-41** | Generación de código QR único desde la app (`qr_flutter`) sin datos personales | Implementado |
| **RF-42** | Descarga en PNG (`MediaStore`), impresión (`PrintManager`) y compartir (`FileProvider`) del QR | Implementado |
| **RF-44** | Visualización de la ficha de señalética identificada mediante escaneo QR | Implementado |
| **RF-45** | Historial de inspecciones por señalética ordenado de más reciente a más antigua | Implementado |

### Requerimientos excluidos (fuera del MVP)
- **RF-38 (Operación sin conexión):** excluido; requiere persistencia offline, cola de pendientes y resolución de conflictos.
- **RF-39 (Sincronización):** excluido; depende de una estrategia offline-first.
- **RF-40 (Estado de sincronización):** excluido; no aplica sin sincronización propia.
- **RF-46 (Reemplazo/desactivación QR):** excluido; implica gestión de ciclo de vida y auditoría administrativa.

---

## 2. Tecnologías y justificación de dependencias

- **Flutter / Dart SDK:** `^3.14.0` (Material Design 3)
- **Firebase project:** `svial-c6609` (Authentication, Cloud Firestore, Firebase Storage)

| Paquete | Versión (`pubspec.yaml`) | Justificación |
| :--- | :--- | :--- |
| `firebase_core` | `^5.2.0` | Inicialización base del SDK de Firebase en Android |
| `firebase_auth` | `^7.1.0` | Autenticación correo/contraseña y stream `authStateChanges()` (RF-28) |
| `cloud_firestore` | `^7.2.0` | Persistencia en tiempo real de `senaleticas` e `inspecciones` y `WriteBatch` (RF-29, RF-30, RF-34, RF-35, RF-37, RF-45) |
| `firebase_storage` | `^14.1.0` | Carga de fotografías reales con `customMetadata` y obtención de `fotoUrl` (RF-31, RF-32) |
| `mobile_scanner` | `^6.0.2` | Escaneo QR en vivo usando la cámara del dispositivo con manejo de errores/permisos (RF-33, RF-43) |
| `image_picker` | `^1.1.2` | Captura fotográfica directa desde `ImageSource.camera` con compresión y redimensionado (RF-31, RF-32) |
| `intl` | `^0.20.3` | Formateo legible de fechas `dd/MM/yyyy HH:mm` en el historial de inspecciones |
| `uuid` | `^4.5.1` | Utilidad disponible para generación de identificadores únicos |
| `material_ui` | `^1.12.0` | Soporte adicional de componentes UI |
| `flutter_launcher_icons` *(dev)* | `^0.14.4` | Generación de íconos launcher Android desde `assets/icon/icon.png` |

---

## 3. Estructura del repositorio

```text
senal_vial/
├── lib/
│   ├── main.dart                                  # Inicialización Firebase y MaterialApp
│   ├── app/
│   │   ├── auth_gate.dart                         # Guarda reactiva de sesión (RF-28)
│   │   └── theme.dart                             # Identidad visual Señal Vial (Material 3)
│   ├── data/
│   │   └── firebase_service.dart                  # Acceso a Firestore, Storage y Auth
│   └── features/
│       ├── auth/login_screen.dart                 # Inicio de sesión validado
│       ├── qr_scanner/qr_scanner_screen.dart      # Escáner QR con cámara real y antirebote
│       ├── senaleticas/
│       │   ├── home_menu_screen.dart              # Menú técnico principal
│       │   ├── senaletica_list_screen.dart        # Listado en tiempo real
│       │   ├── senaletica_detail_screen.dart      # Ficha de activo + historial (RF-45)
│       │   └── crear_senaletica_screen.dart       # Alta de señalética validada (RF-30)
│       └── inspecciones/
│           └── inspeccion_form_screen.dart        # Formulario + captura de foto real
├── specs/                                         # Especificaciones SDD (00 a 08)
├── docs/                                          # Reglas Firebase, fichas de hitos, release y guías
├── assets/
│   ├── icon/icon.png                              # Icono fuente de la app
│   └── store_listing/                             # Icono 512x512, feature graphic 1024x500 y ficha Play
├── android/key.properties.example                 # Plantilla de firma release sin secretos
├── test/widget_test.dart                          # Prueba de humo de pantalla de login
├── CHANGELOG.md                                   # Historial de versiones
└── README.md
```

---

## 4. Requisitos previos e instalación

1. **Requisitos:**
   - Flutter SDK compatible con Dart `^3.14.0`
   - Android Studio / Android SDK (JDK 17)
   - Dispositivo Android físico (recomendado) o emulador con cámara funcional e internet
   - Cuenta y proyecto en Firebase (Authentication correo/contraseña, Cloud Firestore y Firebase Storage habilitados)

2. **Clonar e instalar dependencias:**
   ```bash
   git clone https://github.com/xsolovalx-prog/senal_vial.git
   cd senal_vial
   flutter pub get
   ```

3. **Configurar Firebase (no subir credenciales reales a Git):**
   ```bash
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```
   Esto genera `android/app/google-services.json` y `lib/firebase_options.dart` localmente (ambos excluidos en `.gitignore`).
   - En Firebase Console habilita **Authentication → Email/Password** y crea al menos una cuenta técnica de prueba.
   - Publica las reglas de seguridad ubicadas en [`docs/firebase/firestore.rules`](docs/firebase/firestore.rules) y [`docs/firebase/storage.rules`](docs/firebase/storage.rules).
   - Crea el índice compuesto en Firestore para la colección `inspecciones` si es solicitado: `senaleticaId` (Ascendente) + `fechaHora` (Descendente).

4. **Ejecutar la aplicación:**
   ```bash
   flutter run
   ```

---

## 5. Modelo de datos, Storage y permisos

### Cloud Firestore
- **`senaleticas/{codigoQR}`:** `id`, `codigoQR` *(sin datos personales, ej. `SIG-0001`)*, `nombre`, `descripcion`, `ubicacionTexto`, `estadoActual` (`Bueno` | `Regular` | `Malo`), `fechaInstalacion` (`Timestamp`), `activa` (`bool`).
- **`inspecciones/{inspeccionId}`:** `id`, `senaleticaId`, `tecnicoUid`, `tecnicoEmail`, `fechaHora` (`Timestamp`), `estadoConservacion`, `observacion`, `recomendacion`, `fotoPath`, `fotoUrl`.

### Firebase Storage
- Ruta de almacenamiento: `inspecciones/{senaleticaId}/{inspeccionId}.jpg`
- Metadatos personalizados: `contentType: image/jpeg`, `customMetadata.senaleticaId`, `customMetadata.tecnicoUid`.

### Reglas de seguridad y permisos Android
- **Firestore:** lectura/creación/actualización restringidas a `request.auth != null`; borrado deshabilitado en `senaleticas`; `inspecciones` inmutables (`update`/`delete: false`) exigiendo `request.resource.data.tecnicoUid == request.auth.uid`.
- **Storage:** lectura y escritura solo autenticadas, validando `contentType` `image/*` y tamaño máximo de `5 MB`.
- **Permiso Android:** `android.permission.CAMERA` (declarado en `android/app/src/main/AndroidManifest.xml`), usado únicamente al escanear QR o fotografiar una inspección.

---

## 6. Material gráfico, capturas y flujo de uso

**Flujo principal:** `Login` → `Panel Técnico` → (`Escanear QR` | `Consultar señaléticas` | `Registrar señalética`) → `Ficha de señalética` (con historial) → `Registrar inspección` (estado + observación + recomendación + foto real).

- **Icono Google Play (512 × 512 px, PNG 32 bits):** [`assets/store_listing/icon_512x512.png`](assets/store_listing/icon_512x512.png)
- **Feature Graphic (1024 × 500 px, PNG 24 bits sin transparencia):** [`assets/store_listing/feature_graphic_1024x500.png`](assets/store_listing/feature_graphic_1024x500.png)
- **Textos comerciales y privacidad:** [`assets/store_listing/store_listing_copy.md`](assets/store_listing/store_listing_copy.md)
- **Capturas reales del dispositivo:** [`assets/store_listing/screenshots/`](assets/store_listing/screenshots/README.md) *(agregar mínimo 4–6 capturas reales)*
- **Video demostración (Google Drive):** https://drive.google.com/drive/folders/17zBPja3rqDq6byVU6q8mG5ws1HGfpxU_?usp=drive_link

---

## 7. Compilación y firma Release (sin exponer secretos)

1. **Generar un keystore propio fuera de Git:**
   ```bash
   keytool -genkey -v -keystore android/app/upload-keystore.jks \
     -keyalg RSA -keysize 2048 -validity 10000 -alias upload
   ```
2. **Crear `android/key.properties`** tomando como base [`android/key.properties.example`](android/key.properties.example) *(archivo ignorado en `.gitignore`)*:
   ```properties
   storePassword=TU_PASSWORD_KEYSTORE
   keyPassword=TU_PASSWORD_LLAVE
   keyAlias=upload
   storeFile=upload-keystore.jks
   ```
3. **Compilar APK release y Android App Bundle firmado:**
   ```bash
   flutter build apk --release
   flutter build appbundle --release
   ```
   Salidas generadas localmente:
   - `build/app/outputs/flutter-apk/app-release.apk` (`66 MB`, SHA-256: `68826443c5aad4080352a172b95f99347d9688ec837dda11786ec51d9d333a43`)
   - `build/app/outputs/bundle/release/app-release.aab` (`61 MB`, SHA-256: `3743645cda1218e1c14c0e6271f090c20b0b3de3cfdf3ee2cbb1067578e9908d`)

4. **Verificar firma del AAB (sin exponer contraseñas):**
   ```bash
   jarsigner -verify build/app/outputs/bundle/release/app-release.aab
   ```
   Resultado verificado: `jar verified.`

> ⚠️ **Seguridad:** Nunca subas `*.jks`, `*.keystore`, `android/key.properties`, contraseñas ni archivos de servicio privados al repositorio.

---

## 8. Release y documentación SDD

- **Notas de versión y cambios:** [`CHANGELOG.md`](CHANGELOG.md) y [`docs/release-notes-v1.0.0.md`](docs/release-notes-v1.0.0.md)
- **Especificaciones SDD:** carpeta [`specs/`](specs/) (`00-context.md` a `08-release.md`)
- **Fichas de evidencias (Hitos 1–5) y declaración de autoría:** [`docs/fichas-hitos-evidencias.md`](docs/fichas-hitos-evidencias.md)
- **Identidad visual y diagramas de flujo:** [`docs/identidad-visual-y-wireframes.md`](docs/identidad-visual-y-wireframes.md)
- **Guía de defensa individual:** [`docs/guia-defensa-individual.md`](docs/guia-defensa-individual.md)

---

## 9. Declaración de recursos externos e IA

- **Bibliotecas y licencias:** Flutter SDK (BSD-3-Clause), paquetes Firebase / `mobile_scanner` / `image_picker` / `intl` / `uuid` bajo sus respectivas licencias open source listadas en `pubspec.yaml` / `pubspec.lock`.
- **Tipografía gráfica Play Store:** Noto Sans (SIL Open Font License).
- **Uso de herramientas de IA:** Asistencia de IA empleada como apoyo en la redacción/revisión de especificaciones SDD, comentarios técnicos de documentación y generación de piezas gráficas vectoriales para la ficha de Google Play. Todo el código fuente y las decisiones técnicas fueron revisadas y pueden ser explicadas individualmente en la defensa. *(Completar detalle específico en `docs/fichas-hitos-evidencias.md`).*
