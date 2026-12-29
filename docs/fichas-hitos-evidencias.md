# Fichas de Evidencias por Hito, Declaración de Autoría y Matriz de Pruebas — Señal Vial

> Documento actualizado el **29-12-2026**, listo para copiar y pegar en el archivo `.docx` de entrega en Moodle.
> Los marcadores **`[COMPLETAR]`** indican únicamente evidencias personales externas que debes agregar tú (firma, capturas finales del QR/dispositivo y confirmación de release con el nuevo APK/AAB recompilado).

---

## 1. Declaración de autoría y uso de herramientas (Sección 15 del docx)

> Declaro que el trabajo presentado corresponde al desarrollo realizado por mí. Si utilicé herramientas de inteligencia artificial, plantillas, bibliotecas, imágenes, tipografías o recursos de terceros, los identifiqué y puedo explicar cómo fueron utilizados. Comprendo que debo demostrar individualmente el funcionamiento y las decisiones técnicas de la aplicación.

| Declaración | Registro |
| :--- | :--- |
| **Nombre del estudiante** | Valeska Jamilet Morales Hans |
| **Herramientas de IA utilizadas (si corresponde)** | Se utilizó un asistente de IA generativa (**Google Antigravity / Gemini**) como apoyo en: (1) redacción y revisión de especificaciones SDD, documentación técnica y comentarios Dartdoc; (2) implementación asistida del módulo de generación, descarga PNG, impresión y compartido de códigos QR (`RF-41`, `RF-42` mediante `qr_flutter` y canal nativo Android en `MainActivity.kt`), junto con sus pruebas de humo; y (3) apoyo en material gráfico comercial de Google Play (`assets/store_listing/`). Todo el código, la arquitectura, las reglas de seguridad y las pruebas fueron revisadas por la estudiante y son explicables y defendibles individualmente. |
| **Recursos externos y licencias** | Flutter SDK (BSD-3-Clause); Firebase SDKs (`firebase_core`, `firebase_auth`, `cloud_firestore`, `firebase_storage` — Apache-2.0); `mobile_scanner` (BSD-3-Clause); `qr_flutter` y `qr` (BSD-3-Clause); `image_picker` (Apache-2.0); `intl` (BSD-3-Clause); `uuid` (MIT); `flutter_launcher_icons` (MIT); `material_ui` (BSD-3-Clause); APIs nativas de Android SDK (`MediaStore`, `PrintManager`, `PrintedPdfDocument`, `FileProvider` — Apache-2.0); tipografía Noto Sans (SIL OFL 1.1) en gráficos Play Store. |
| **Firma** | `[COMPLETAR: firma]` |
| **Fecha** | 29-12-2026 |

---

## 2. Formato de evidencias por hito (Sección 15 del docx)

### FICHA HITO 1 – ESPECIFICACIÓN

| Campo | Registro |
| :--- | :--- |
| **Nombre del estudiante** | Valeska Jamilet Morales Hans |
| **URL del repositorio** | https://github.com/xsolovalx-prog/senal_vial |
| **Versión/commit evaluado** | `a7bf054` — *especificaciones iniciales SDD* (actualizado con `RF-41`, `RF-42` y `RF-44` el 29-12-2026) |
| **Problema, usuario y objetivo de la solución** | Una empresa que fabrica e instala señaléticas necesita centralizar la identificación en terreno y el registro de inspecciones con evidencia fotográfica. El usuario principal es el **técnico de terreno**. El objetivo es desarrollar una app móvil Android en Flutter con Firebase para crear/consultar señaléticas, **generar, descargar, imprimir y escanear códigos QR**, registrar inspecciones con cámara real y consultar su historial. |
| **RF seleccionados y justificación** | `RF-28` (autenticación Firebase), `RF-29` (consulta/ficha Firestore), `RF-30` (crear señalética), `RF-31/32` (cámara real y foto en Storage), `RF-33/43` (escaneo QR real), `RF-34` (registro de inspecciones), `RF-35` (estado controlado Bueno/Regular/Malo), `RF-37` (observaciones y recomendaciones), **`RF-41` (generar QR único desde la app)**, **`RF-42` (descargar/imprimir/compartir QR)**, **`RF-44` (mostrar ficha tras escaneo QR)** y `RF-45` (historial descendente). |
| **Historias de usuario y criterios de aceptación incluidos** | `HU-01` a `HU-06` en `specs/02-user-stories.md` (formato *Como / Quiero / Para* con criterios *Given / When / Then*) y criterios verificables en `specs/01-requirements.md`. |
| **Archivos SDD entregados (`/specs`)** | `00-context.md`, `01-requirements.md`, `02-user-stories.md`, `03-architecture.md`, `04-data-model.md`, `05-ui-spec.md`, `06-test-plan.md`, `07-traceability.md`, `08-release.md`. |
| **Arquitectura y modelo de datos** | Organización modular por features (`auth`, `senaleticas`, `qr_scanner`, `qr_generator`, `inspecciones`), guarda de sesión `lib/app/auth_gate.dart`, tema `lib/app/theme.dart`, servicios `lib/data/firebase_service.dart` y `lib/data/qr_actions_service.dart` (canal nativo Android `com.example.senal_vial/qr_actions`). Colecciones Firestore `senaleticas` e `inspecciones` vinculadas por ID (`codigoQR` sin datos personales) y ruta Storage `inspecciones/{senaleticaId}/{inspeccionId}.jpg`. |
| **Enlace/captura de wireframes** | Flujos y diagramas documentados en `docs/identidad-visual-y-wireframes.md` y especificación de pantallas en `specs/05-ui-spec.md`. |
| **Riesgos, supuestos y exclusiones** | **Supuestos:** conexión a internet activa, cuentas técnicas en Firebase Auth y cámara funcional. **Exclusiones:** `RF-38` (offline), `RF-39` (sincronización), `RF-40` (estado sync) y `RF-46` (reemplazo/desactivación QR). **Riesgos:** pérdida de red en terreno (mitigado con manejo explícito de errores sin falso éxito) y denegación de permisos de cámara (pantalla de recuperación). |
| **Evidencia adjunta (capturas, diagramas, commits)** | Commit `a7bf054` en GitHub + actualización de `/specs`; diagramas en `docs/identidad-visual-y-wireframes.md`. `[COMPLETAR: captura de tablero/tareas si corresponde]` |
| **Retroalimentación docente / acuerdos** | `[COMPLETAR tras revisión docente]` |

---

### FICHA HITO 2 – FIREBASE Y AUTENTICACIÓN

| Campo | Registro |
| :--- | :--- |
| **URL del repositorio y commit** | https://github.com/xsolovalx-prog/senal_vial — commit `a247b94` |
| **Proyecto Firebase configurado (sí/no)** | Sí — proyecto `svial-c6609` (Authentication, Cloud Firestore y Firebase Storage integrados con FlutterFire). |
| **Proveedor de autenticación utilizado** | Firebase Authentication — Correo electrónico y contraseña (`signInWithEmailAndPassword` / `signOut`). |
| **Prueba de login exitoso (evidencia)** | Implementado en `lib/features/auth/login_screen.dart` y `lib/app/auth_gate.dart`. Evidencias en Google Drive: https://drive.google.com/drive/folders/17zBPja3rqDq6byVU6q8mG5ws1HGfpxU_?usp=drive_link |
| **Prueba de credenciales inválidas (resultado)** | `FirebaseAuthException` captura `user-not-found`, `wrong-password` e `invalid-credential` mostrando: *"Credenciales inválidas. Verifica tu correo y contraseña."* sin abrir sesión (`TC-02`). `[COMPLETAR: captura de error en pantalla]` |
| **Prueba de acceso sin sesión (resultado)** | `AuthGate` escucha `FirebaseAuth.instance.authStateChanges()` y bloquea todas las pantallas privadas redirigiendo a `LoginScreen` cuando no existe sesión activa (`TC-03`). |
| **Consulta de señaléticas desde Firestore (evidencia)** | `FirebaseService.getSenaleticasStream()` consulta `senaleticas` donde `activa == true` en tiempo real y renderiza estados de carga, vacío y error en `SenaleticaListScreen`. `[COMPLETAR: captura listado + consola Firestore]` |
| **Reglas de seguridad revisadas (sí/no; ubicación)** | Sí — en `specs/04-data-model.md`, `docs/firebase/firestore.rules` y `docs/firebase/storage.rules`. Acceso restringido a `request.auth != null`; `inspecciones` inmutables con validación de `tecnicoUid`; Storage limitado a `image/*` y `< 5 MB`. |
| **Incidencias y correcciones realizadas** | Se corrigió `.gitignore` (línea `android/app/google-services.json` concatenada por error con `*.keystore`) y se agregó `android/key.properties.example` como plantilla sin secretos. |

---

### FICHA HITO 3 – QR, CÁMARA E INSPECCIÓN

| Campo | Registro |
| :--- | :--- |
| **URL del repositorio y commit** | https://github.com/xsolovalx-prog/senal_vial — commit `a247b94` + `[COMPLETAR: hash del nuevo commit de RF-41/RF-42]` |
| **Dispositivo/emulador utilizado** | Xiaomi Redmi 15C (dispositivo físico Android con cámara real e internet) |
| **QR válido probado y resultado** | **Generación (`RF-41`):** `QrGeneratorScreen` (`qr_flutter`) genera la etiqueta QR codificando únicamente `codigoQR` (sin datos personales), disponible tras crear una señalética, desde el menú (`GENERAR / DESCARGAR QR`) y desde la ficha. **Descarga/impresión/compartido (`RF-42`):** canal nativo `com.example.senal_vial/qr_actions` en `MainActivity.kt` (`MediaStore` → `Pictures/SenalVial`, `PrintManager` y `FileProvider`). **Lectura (`RF-43` / `RF-44`):** `QrScannerScreen` (`mobile_scanner`) resuelve el activo con control antirebote y abre `SenaleticaDetailScreen`. `[COMPLETAR: código QR probado, ej. SIG-0001 + evidencia en video/captura]` |
| **QR inválido/no registrado probado y resultado** | Muestra `AlertDialog` *"QR no registrado"* indicando que el código no corresponde a una señalética activa y permite presionar *"Reintentar"* para reactivar la cámara (`TC-06`). `[COMPLETAR: captura]` |
| **Captura con cámara real (evidencia)** | `InspeccionFormScreen` usa `ImagePicker().pickImage(source: ImageSource.camera, imageQuality: 75, maxWidth: 1280)` con vista previa antes de guardar (`TC-08`). Video en Google Drive: https://drive.google.com/drive/folders/17zBPja3rqDq6byVU6q8mG5ws1HGfpxU_?usp=drive_link |
| **Fotografía cargada a Firebase Storage (ruta/evidencia)** | Ruta: `inspecciones/{senaleticaId}/{inspeccionId}.jpg` con `contentType: 'image/jpeg'` y `customMetadata` (`senaleticaId`, `tecnicoUid`). `[COMPLETAR: captura de Firebase Storage Console]` |
| **Inspección creada en Firestore (ID/evidencia)** | Colección `inspecciones` vía `WriteBatch` en `FirebaseService.registrarInspeccion()`. `[COMPLETAR: ID de documento de prueba + captura Firestore Console]` |
| **Relación inspección-señalética-técnico verificada** | Cada inspección almacena `senaleticaId`, `tecnicoUid`, `tecnicoEmail`, `fechaHora` (`serverTimestamp()`), `fotoPath` y `fotoUrl`, y actualiza simultáneamente `estadoActual` en `senaleticas/{senaleticaId}`. |
| **Observaciones/estado guardados correctamente** | Estado controlado mediante `DropdownButtonFormField` (`Bueno`, `Regular`, `Malo`), `observacion` obligatoria validada y `recomendacion` opcional (`RF-35`, `RF-37`). |
| **Defectos conocidos y plan de corrección** | Requiere conexión a internet activa (`RF-38` excluido). Ante fallo de red al guardar, informa error explícito y permite reintentar sin falso éxito (`TC-11`). En compilación Gradle aparece aviso informativo futuro sobre KGP en `mobile_scanner`, sin afectar la compilación actual. |

---

### FICHA HITO 4 – PRUEBAS Y MATERIAL PLAY

| Campo | Registro |
| :--- | :--- |
| **URL del repositorio y commit** | https://github.com/xsolovalx-prog/senal_vial — commit `c8dd287` + `[COMPLETAR: hash del nuevo commit]` |
| **Casos de prueba ejecutados / aprobados** | **Pruebas automatizadas:** 3/3 aprobadas (`flutter test --no-pub`: login, `QrGeneratorScreen` y sanitización PNG). **Matriz mínima:** 13 filas (`TC-01` a `TC-12`, incluyendo ambos `TC-04`) documentadas en la sección 3 de este archivo y en `specs/06-test-plan.md`. `[COMPLETAR: confirmar N/N probados en dispositivo tras recompilar]` |
| **Pruebas de permisos, errores y conectividad** | Cubiertos `TC-02` (credenciales inválidas), `TC-06` (QR desconocido), `TC-07` (permiso cámara denegado con recuperación en `QrScannerScreen`) y `TC-11` (fallo de red al guardar sin falso éxito). |
| **Historial por señalética demostrado** | `SenaleticaDetailScreen` consume `getHistorialStream(senaleticaId)` ordenado por `fechaHora` descendente (`orderBy('fechaHora', descending: true)`), con fotografía asociada (`TC-10`). `[COMPLETAR: captura 05_ficha_historial.png]` |
| **Icono 512×512 (archivo/ruta)** | `assets/store_listing/icon_512x512.png` (`512 × 512 px`, PNG 32 bits RGBA, sin bordes). |
| **Feature graphic 1024×500 (archivo/ruta)** | `assets/store_listing/feature_graphic_1024x500.png` (`1024 × 500 px`, PNG 24 bits RGB, sin transparencia). |
| **Capturas reales (mínimo 4)** | Carpeta preparada: `assets/store_listing/screenshots/`. `[COMPLETAR: agregar mínimo 4–6 capturas reales incluyendo generación/descarga QR]` |
| **Descripción breve y completa** | Completadas en `assets/store_listing/store_listing_copy.md` (descripción breve 67/80 caracteres y completa fiel al MVP). |
| **Texto de privacidad y permisos** | Completado en `assets/store_listing/store_listing_copy.md` (permiso `CAMERA`, internet, Firebase Auth/Firestore/Storage, QR sin datos personales). |
| **Mejoras realizadas tras pruebas** | Implementación de `RF-41`/`RF-42` sin plugins nativos pesados, corrección de `use_build_context_synchronously` en `QrGeneratorScreen`, `dispose()` en `CrearSenaleticaScreen`, `SingleChildScrollView` en `HomeMenuScreen` y actualización de SDD y tests. |

---

### FICHA HITO 5 – RELEASE Y DEFENSA

| Campo | Registro |
| :--- | :--- |
| **URL del repositorio** | https://github.com/xsolovalx-prog/senal_vial |
| **Tag y GitHub Release** | Tag `v1.0.0` (release previo) / sugerido `v1.1.0` tras incluir `RF-41`/`RF-42` — https://github.com/xsolovalx-prog/senal_vial/releases *(notas base en `docs/release-notes-v1.0.0.md`)* `[COMPLETAR: confirmar tag y URL final]` |
| **URL directa del APK en Release** | `https://github.com/xsolovalx-prog/senal_vial/releases/download/v1.0.0/app-release.apk` `[COMPLETAR: actualizar si publicas v1.1.0 con el nuevo APK que incluye QR]` |
| **Ruta/nombre del AAB firmado entregado** | `build/app/outputs/bundle/release/app-release.aab` *(previo v1.0.0: `61 MB`, SHA-256: `3743645cda1218e1c14c0e6271f090c20b0b3de3cfdf3ee2cbb1067578e9908d` — **recompilar con `flutter build appbundle --release` para incluir `RF-41`/`RF-42`**)* |
| **Comando de compilación APK y resultado** | Debug con QR validado el 29-12-2026: `flutter build apk --debug --no-pub` → Exitoso (`build/app/outputs/flutter-apk/app-debug.apk`). Release previo v1.0.0: `flutter build apk --release` → `66 MB`, SHA-256: `68826443c5aad4080352a172b95f99347d9688ec837dda11786ec51d9d333a43`. `[COMPLETAR: recompilar release con QR y anotar nuevo SHA-256]` |
| **Comando de compilación AAB y resultado** | `flutter build appbundle --release` → Exitoso en v1.0.0 (`61 MB`). `[COMPLETAR: recompilar con QR antes de entregar]` |
| **Verificación de firma (evidencia sin revelar secretos)** | `jarsigner -verify build/app/outputs/bundle/release/app-release.aab` → **`jar verified.`** · Certificado: `CN=Valeska Morales, L=Antofagasta, ST=Antofagasta`, RSA 2048 bits (`SHA384withRSA`), vigencia `2026-12-01` a `2054-04-18`, SHA-256 pública: `C8:65:A9:D3:58:AD:F5:FB:E7:F9:DE:6D:69:2F:22:EB:8A:1C:BB:2B:93:7F:AC:38:C3:1A:3F:E1:3C:86:88:17`. |
| **README y guía de ejecución actualizados (sí/no)** | Sí (`README.md`, `CHANGELOG.md`, `specs/01` a `08`, `docs/guia-git-github.md`, `android/key.properties.example`). |
| **Demostración funcional realizada (sí/no)** | Sí (base probada en Xiaomi Redmi 15C). Video/evidencias en Google Drive: https://drive.google.com/drive/folders/17zBPja3rqDq6byVU6q8mG5ws1HGfpxU_?usp=drive_link `[COMPLETAR: asegurar que el video muestre generación/descarga de QR → escaneo → ficha]` |
| **Preguntas técnicas / observaciones de defensa** | `[COMPLETAR durante/después de la defensa]` |
| **Autoevaluación del estudiante** | `[COMPLETAR: reflexión personal sobre aprendizajes, dificultades resueltas y mejoras futuras]` |

---

## 3. Matriz de pruebas mínima (Sección 16 del docx)

> Incluye exactamente las filas de la tabla del examen (donde `TC-04` aparece dos veces: consultar señaléticas y generar QR).

| ID | Escenario | Resultado esperado | Estado / evidencia |
| :--- | :--- | :--- | :--- |
| **TC-01** | Login con credenciales válidas | Acceso a la aplicación y sesión activa. | Implementado (`LoginScreen` + `AuthGate`). `[COMPLETAR: captura login → panel técnico / video]` |
| **TC-02** | Login con contraseña incorrecta | Mensaje de error; no se inicia sesión. | Implementado (`FirebaseAuthException` → mensaje en rojo). `[COMPLETAR: captura de error]` |
| **TC-03** | Abrir pantalla privada sin sesión | Redirección al login o bloqueo de acceso. | Verificado en código (`AuthGate` escucha `authStateChanges()` y bloquea vistas privadas). `[COMPLETAR: captura inicial sin sesión]` |
| **TC-04** | Consultar señaléticas | Listado de documentos reales de Firestore. | Implementado (`SenaleticaListScreen` con `getSenaleticasStream()`, estados de carga, vacío y error). `[COMPLETAR: captura listado]` |
| **TC-04** | Generar QR | Generación de QR desde la app. | **Aprobado en test automatizado** (`flutter test`: `QrGeneratorScreen` renderiza QR `SIG-0001`, descargar PNG, imprimir y compartir) + APK debug compilado. `[COMPLETAR: captura del QR descargado/impreso en dispositivo]` |
| **TC-05** | Escanear QR registrado | Se abre la ficha del activo correcto. | Implementado (`QrScannerScreen` → `SenaleticaDetailScreen` con antirebote). `[COMPLETAR: captura/video escaneo → ficha]` |
| **TC-06** | Escanear QR desconocido | Se informa que no existe o no está activo. | Implementado (`AlertDialog` *"QR no registrado"* con opción *"Reintentar"*). `[COMPLETAR: captura diálogo]` |
| **TC-07** | Denegar permiso de cámara | La app informa y permite recuperarse sin bloquearse. | Implementado (`errorBuilder` en `QrScannerScreen` + `PlatformException` en `InspeccionFormScreen`). `[COMPLETAR: captura estado permiso denegado]` |
| **TC-08** | Capturar fotografía | Se obtiene imagen real y se muestra vista previa. | Implementado (`ImageSource.camera` + vista previa en `InspeccionFormScreen`). `[COMPLETAR: captura vista previa]` |
| **TC-09** | Guardar inspección y fotografía | Documento en Firestore y archivo/referencia en Storage. | Implementado (`putFile` con `customMetadata` + `WriteBatch` en `inspecciones` y `estadoActual`). `[COMPLETAR: captura Firestore + Storage Console]` |
| **TC-10** | Consultar historial | Se muestran inspecciones del activo seleccionado. | Implementado (`getHistorialStream` ordenado por `fechaHora` descendente). `[COMPLETAR: captura historial]` |
| **TC-11** | Fallo de red al guardar | Se informa el error; no se comunica éxito falso. | Implementado (`try/catch` con `SnackBar` rojo; mantiene el formulario para reintentar). `[COMPLETAR: captura en modo avión]` |
| **TC-12** | Instalar APK release | La app instala, inicia y ejecuta el flujo principal. | APK debug con QR compilado (`app-debug.apk`). Release previo v1.0.0 compilado (`66 MB`). `[COMPLETAR: recompilar release con QR, instalar y confirmar en dispositivo]` |

---

## 4. Lista de cotejo final del estudiante (Sección 20 del docx)

- [x] Las especificaciones SDD están versionadas en el repositorio (`specs/00-context.md` a `08-release.md`).
- [x] Los requerimientos tienen criterios de aceptación y trazabilidad (`specs/01-requirements.md`, `specs/07-traceability.md`).
- [x] Firebase Authentication funciona y protege las pantallas privadas (`lib/app/auth_gate.dart`).
- [x] El listado y la ficha consultan Firestore (`SenaleticaListScreen`, `SenaleticaDetailScreen`).
- [x] Se genera el QR desde la App (`QrGeneratorScreen` con `qr_flutter` + descarga/impresión/compartido).
- [x] El escáner QR utiliza la cámara real y resuelve el activo (`QrScannerScreen`).
- [x] La cámara captura fotografías reales (`InspeccionFormScreen`).
- [ ] Las fotografías quedan almacenadas en el dispositivo *(nota: el PDF pág. 16 menciona dispositivo, pero págs. 4, 5 y 12 exigen Firebase Storage; la app las sube y asocia en Firebase Storage).*
- [ ] APK release **con QR** compilado, probado en dispositivo físico y adjunto a GitHub Release.
- [ ] AAB **con QR** firmado, verificado con `jarsigner` y entregado en Moodle.
- [ ] Material gráfico y comercial completo (icono 512×512, feature graphic 1024×500 y textos listos; agregar capturas reales).
- [ ] Video demostrativo (`Apellido_Nombre_SenalVial_Demo.mp4`, 4–7 min) incluyendo generación/descarga de QR → escaneo → ficha → inspección → foto → historial → GitHub/Release.
