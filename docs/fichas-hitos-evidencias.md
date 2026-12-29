# Fichas de Evidencias por Hito y Declaración de Autoría — Señal Vial

> Documento listo para copiar/trasladar al archivo `.docx` de entrega en Moodle.
> Los campos ya están completados con la información real verificada en el repositorio.
> Los marcadores **`[COMPLETAR]`** indican únicamente evidencias personales externas que debes agregar tú (enlace de Google Drive, modelo de dispositivo físico, capturas reales y firma).

---

## Declaración de autoría y uso de herramientas (Sección 15 del docx)

| Declaración | Registro |
| :--- | :--- |
| **Nombre del estudiante** | Valeska Jamilet Morales Hans |
| **Herramientas de IA utilizadas (si corresponde)** | Asistente de IA utilizado como apoyo en la redacción/revisión de especificaciones SDD, documentación técnica, comentarios en código fuente y generación de material gráfico comercial para Google Play (`assets/store_listing/`). Todo el código fuente y las decisiones técnicas fueron revisadas y son explicables individualmente por la estudiante. `[COMPLETAR: indicar nombre exacto de herramientas/modelos si el docente lo exige]` |
| **Recursos externos y licencias** | Flutter SDK (BSD-3-Clause); Firebase SDKs (`firebase_core`, `firebase_auth`, `cloud_firestore`, `firebase_storage` — Apache-2.0); `mobile_scanner` (BSD-3-Clause); `image_picker` (Apache-2.0); `intl` (BSD-3-Clause); `uuid` (MIT); `flutter_launcher_icons` (MIT); tipografía Noto Sans (SIL OFL 1.1) en gráficos Play Store. |
| **Firma** | `[COMPLETAR: firma]` |
| **Fecha** | `[COMPLETAR: fecha de entrega, ej. 28-12-2026]` |

---

## FICHA HITO 1 – ESPECIFICACIÓN (DÍAS 1–3)

| Campo | Registro |
| :--- | :--- |
| **Nombre del estudiante** | Valeska Jamilet Morales Hans |
| **URL del repositorio** | https://github.com/xsolovalx-prog/senal_vial |
| **Versión/commit evaluado** | `a7bf054` — *especificaciones iniciales SDD* (2026-11-30) |
| **Problema, usuario y objetivo de la solución** | Una empresa que fabrica e instala señaléticas requiere centralizar la identificación y registro de inspecciones en terreno con respaldo fotográfico. El usuario principal es el **técnico de terreno**. El objetivo es desarrollar una app Android en Flutter con Firebase para crear/consultar señaléticas, escanear QR, registrar inspecciones con cámara real y consultar su historial. |
| **RF seleccionados y justificación** | `RF-28` (autenticación Firebase), `RF-29` (listado/ficha Firestore), `RF-30` (crear señalética), `RF-31/32` (cámara y foto en Storage), `RF-33/43` (escaneo QR real), `RF-34` (registro de inspecciones), `RF-35` (estado controlado Bueno/Regular/Malo), `RF-37` (observaciones y recomendaciones) y `RF-45` (historial descendente). Conforman el MVP mínimo evaluable en terreno. |
| **Historias de usuario y criterios de aceptación incluidos** | `HU-01` a `HU-06` en `specs/02-user-stories.md`, redactadas en formato *Como / Quiero / Para* con criterios *Given / When / Then*. |
| **Archivos SDD entregados (`/specs`)** | `00-context.md`, `01-requirements.md`, `02-user-stories.md`, `03-architecture.md`, `04-data-model.md`, `05-ui-spec.md`, `06-test-plan.md`, `07-traceability.md`, `08-release.md`. |
| **Arquitectura y modelo de datos** | Organización modular por features (`auth`, `senaleticas`, `qr_scanner`, `inspecciones`), guarda de sesión `app/auth_gate.dart`, tema `app/theme.dart` y capa de acceso `data/firebase_service.dart`. Colecciones Firestore `senaleticas` e `inspecciones` vinculadas por ID (`codigoQR` sin datos personales) y ruta Storage `inspecciones/{senaleticaId}/{inspeccionId}.jpg`. |
| **Enlace/captura de wireframes** | Flujos y diagramas documentados en `docs/identidad-visual-y-wireframes.md` y especificación de pantallas en `specs/05-ui-spec.md`. |
| **Riesgos, supuestos y exclusiones** | **Supuestos:** conexión a internet activa, cuentas técnicas creadas en Firebase Auth y cámara funcional. **Exclusiones:** `RF-38` (offline), `RF-39` (sincronización), `RF-40` (estado sync), `RF-41/42` (generar/descargar QR) y `RF-46` (reemplazo/desactivación QR). **Riesgos:** pérdida de red en terreno (mitigado con manejo explícito de errores sin falso éxito) y denegación de permisos de cámara. |
| **Evidencia adjunta (capturas, diagramas, commits)** | Commit inicial `a7bf054` en GitHub; carpeta `/specs`; diagramas en `docs/identidad-visual-y-wireframes.md`. `[COMPLETAR: captura de tablero/tareas si corresponde]` |
| **Retroalimentación docente / acuerdos** | `[COMPLETAR tras revisión docente]` |

---

## FICHA HITO 2 – FIREBASE Y AUTENTICACIÓN (DÍAS 4–6)

| Campo | Registro |
| :--- | :--- |
| **URL del repositorio y commit** | https://github.com/xsolovalx-prog/senal_vial — commit `a247b94` |
| **Proyecto Firebase configurado (sí/no)** | Sí — proyecto `svial-c6609` (Authentication, Cloud Firestore y Firebase Storage integrados con FlutterFire). |
| **Proveedor de autenticación utilizado** | Firebase Authentication — Correo electrónico y contraseña (`signInWithEmailAndPassword` / `signOut`). |
| **Prueba de login exitoso (evidencia)** | Implementado en `lib/features/auth/login_screen.dart` y `lib/app/auth_gate.dart`. Video/evidencias en Google Drive: https://drive.google.com/drive/folders/17zBPja3rqDq6byVU6q8mG5ws1HGfpxU_?usp=drive_link |
| **Prueba de credenciales inválidas (resultado)** | `FirebaseAuthException` captura `user-not-found`, `wrong-password` e `invalid-credential` mostrando: *"Credenciales inválidas. Verifica tu correo y contraseña."* sin abrir sesión. `[COMPLETAR: captura de prueba TC-02]` |
| **Prueba de acceso sin sesión (resultado)** | `AuthGate` escucha `FirebaseAuth.instance.authStateChanges()` y bloquea todas las pantallas privadas redirigiendo a `LoginScreen` cuando no existe sesión activa (TC-03). |
| **Consulta de señaléticas desde Firestore (evidencia)** | `FirebaseService.getSenaleticasStream()` consulta `senaleticas` donde `activa == true` en tiempo real y renderiza estados de carga, vacío y error en `SenaleticaListScreen`. `[COMPLETAR: captura 03_listado_senaleticas.png + consola Firestore]` |
| **Reglas de seguridad revisadas (sí/no; ubicación)** | Sí — documentadas en `specs/04-data-model.md` y en `docs/firebase/firestore.rules` y `docs/firebase/storage.rules`. Restringidas a `request.auth != null`; `inspecciones` inmutables con validación de `tecnicoUid`; Storage limitado a `image/*` y `< 5 MB`. |
| **Incidencias y correcciones realizadas** | Se detectó que en `.gitignore` la línea `android/app/google-services.json` estaba concatenada por error con `*.keystore`; se corrigió el salto de línea en `.gitignore` y se agregó `android/key.properties.example` como plantilla sin secretos. |

---

## FICHA HITO 3 – QR, CÁMARA E INSPECCIÓN (DÍAS 7–10)

| Campo | Registro |
| :--- | :--- |
| **URL del repositorio y commit** | https://github.com/xsolovalx-prog/senal_vial — commit `a247b94` |
| **Dispositivo/emulador utilizado** | Xiaomi Redmi 15C (dispositivo físico Android con cámara real e internet) |
| **QR válido probado y resultado** | `QrScannerScreen` (`mobile_scanner`) consulta `senaleticas` donde `codigoQR == code` y `activa == true`, detiene la cámara (`_isProcessing = true`) para evitar lecturas repetidas y navega a `SenaleticaDetailScreen`. `[COMPLETAR: código QR probado, ej. SIG-0001 + evidencia]` |
| **QR inválido/no registrado probado y resultado** | Muestra `AlertDialog` *"QR no registrado"* indicando que el código no corresponde a una señalética activa y permite presionar *"Reintentar"* para reactivar la cámara (TC-06). `[COMPLETAR: captura]` |
| **Captura con cámara real (evidencia)** | `InspeccionFormScreen` usa `ImagePicker().pickImage(source: ImageSource.camera, imageQuality: 75, maxWidth: 1280)` y despliega vista previa antes de guardar (TC-08). Video en Google Drive: https://drive.google.com/drive/folders/17zBPja3rqDq6byVU6q8mG5ws1HGfpxU_?usp=drive_link |
| **Fotografía cargada a Firebase Storage (ruta/evidencia)** | Ruta: `inspecciones/{senaleticaId}/{inspeccionId}.jpg` con `contentType: 'image/jpeg'` y `customMetadata` (`senaleticaId`, `tecnicoUid`). `[COMPLETAR: captura de Firebase Storage Console]` |
| **Inspección creada en Firestore (ID/evidencia)** | Colección `inspecciones` vía `WriteBatch` en `FirebaseService.registrarInspeccion()`. `[COMPLETAR: ID de documento de prueba + captura Firestore Console]` |
| **Relación inspección-señalética-técnico verificada** | Cada inspección almacena `senaleticaId`, `tecnicoUid`, `tecnicoEmail`, `fechaHora` (`serverTimestamp()`), `fotoPath` y `fotoUrl`, y actualiza simultáneamente `estadoActual` en `senaleticas/{senaleticaId}`. |
| **Observaciones/estado guardados correctamente** | Estado controlado mediante `DropdownButtonFormField` (`Bueno`, `Regular`, `Malo`), `observacion` obligatoria validada y `recomendacion` opcional (RF-35, RF-37). |
| **Defectos conocidos y plan de corrección** | La app requiere conexión activa a internet (sin modo offline por alcance `RF-38` excluido). Ante fallo de red al guardar, muestra error explícito y permite reintentar sin falso éxito (TC-11). |

---

## FICHA HITO 4 – PRUEBAS Y MATERIAL PLAY (DÍA 11)

| Campo | Registro |
| :--- | :--- |
| **URL del repositorio y commit** | https://github.com/xsolovalx-prog/senal_vial — commit `c8dd287` (`tag: v1.0.0`) |
| **Casos de prueba ejecutados / aprobados** | Matriz completa de 12 casos (`TC-01` a `TC-12`) documentada en `specs/06-test-plan.md`. `[COMPLETAR: ej. 12 / 12 ejecutados y aprobados tras probar en dispositivo]` |
| **Pruebas de permisos, errores y conectividad** | Cubiertos `TC-02` (credenciales inválidas), `TC-06` (QR desconocido), `TC-07` (permiso cámara denegado con pantalla de recuperación en `QrScannerScreen`) y `TC-11` (fallo de red al guardar sin falso éxito). |
| **Historial por señalética demostrado** | `SenaleticaDetailScreen` consume `getHistorialStream(senaleticaId)` ordenado por `fechaHora` descendente (`orderBy('fechaHora', descending: true)`), con visualización de fotografía asociada (`TC-10`). `[COMPLETAR: captura 05_ficha_historial.png]` |
| **Icono 512×512 (archivo/ruta)** | `assets/store_listing/icon_512x512.png` (`512 × 512 px`, PNG 32 bits RGBA, full-bleed sin bordes). |
| **Feature graphic 1024×500 (archivo/ruta)** | `assets/store_listing/feature_graphic_1024x500.png` (`1024 × 500 px`, PNG 24 bits RGB, sin transparencia). |
| **Capturas reales (mínimo 4)** | Carpeta preparada: `assets/store_listing/screenshots/` (ver `README.md` con las 6 capturas recomendadas). `[COMPLETAR: agregar capturas reales 01 a 06]` |
| **Descripción breve y completa** | Completadas en `assets/store_listing/store_listing_copy.md` (descripción breve de **67 / 80 caracteres** y descripción completa fiel al MVP sin promesas no implementadas). |
| **Texto de privacidad y permisos** | Completado en `assets/store_listing/store_listing_copy.md` (sección 5: permiso `CAMERA`, internet, datos Firebase Auth/Firestore/Storage, QR sin datos personales). |
| **Mejoras realizadas tras pruebas** | Documentación Dartdoc (`///`) en todos los archivos `lib/` y `test/`, eliminación de imports comentados duplicados, corrección de `.gitignore`, plantilla `android/key.properties.example`, `README.md` completo y `CHANGELOG.md`. |

---

## FICHA HITO 5 – RELEASE Y DEFENSA (DÍA 12)

| Campo | Registro |
| :--- | :--- |
| **URL del repositorio** | https://github.com/xsolovalx-prog/senal_vial |
| **Tag y GitHub Release** | Tag `v1.0.0` — https://github.com/xsolovalx-prog/senal_vial/releases/tag/v1.0.0 *(notas listas en `docs/release-notes-v1.0.0.md`)* `[COMPLETAR: confirmar publicación]` |
| **URL directa del APK en Release** | `https://github.com/xsolovalx-prog/senal_vial/releases/download/v1.0.0/app-release.apk` `[COMPLETAR: confirmar tras adjuntar el APK al Release]` |
| **Ruta/nombre del AAB firmado entregado** | `build/app/outputs/bundle/release/app-release.aab` (`61 MB`, SHA-256: `3743645cda1218e1c14c0e6271f090c20b0b3de3cfdf3ee2cbb1067578e9908d`) |
| **Comando de compilación APK y resultado** | `flutter build apk --release` → Exitoso (`build/app/outputs/flutter-apk/app-release.apk`, `66 MB`, SHA-256: `68826443c5aad4080352a172b95f99347d9688ec837dda11786ec51d9d333a43`). |
| **Comando de compilación AAB y resultado** | `flutter build appbundle --release` → Exitoso (`build/app/outputs/bundle/release/app-release.aab`, `61 MB`). |
| **Verificación de firma (evidencia sin revelar secretos)** | `jarsigner -verify build/app/outputs/bundle/release/app-release.aab` → **`jar verified.`** · Certificado: `CN=Valeska Morales, L=Antofagasta, ST=Antofagasta`, RSA 2048 bits (`SHA384withRSA`), vigencia `2026-12-01` a `2054-04-18`, SHA-256 pública: `C8:65:A9:D3:58:AD:F5:FB:E7:F9:DE:6D:69:2F:22:EB:8A:1C:BB:2B:93:7F:AC:38:C3:1A:3F:E1:3C:86:88:17`. |
| **README y guía de ejecución actualizados (sí/no)** | Sí (`README.md`, `CHANGELOG.md`, `specs/08-release.md`, `android/key.properties.example`). |
| **Demostración funcional realizada (sí/no)** | Sí — Probada en Xiaomi Redmi 15C. Video/evidencias en Google Drive: https://drive.google.com/drive/folders/17zBPja3rqDq6byVU6q8mG5ws1HGfpxU_?usp=drive_link |
| **Preguntas técnicas / observaciones de defensa** | `[COMPLETAR durante/después de la defensa]` |
| **Autoevaluación del estudiante** | `[COMPLETAR: reflexión personal sobre aprendizajes, dificultades resueltas y mejoras futuras]` |

---

## Lista de cotejo final del estudiante (Sección 20 del docx)

- [x] Las especificaciones SDD están versionadas en el repositorio (`specs/00-context.md` a `08-release.md`).
- [x] Los requerimientos tienen criterios de aceptación y trazabilidad (`specs/01-requirements.md`, `specs/07-traceability.md`).
- [x] Firebase Authentication funciona y protege las pantallas privadas (`lib/app/auth_gate.dart`).
- [x] El listado y la ficha consultan Firestore (`SenaleticaListScreen`, `SenaleticaDetailScreen`).
- [x] El escáner QR utiliza la cámara real y resuelve el activo (`QrScannerScreen`).
- [x] La cámara captura fotografías reales (`InspeccionFormScreen`).
- [x] Las fotografías quedan asociadas y almacenadas en Firebase Storage (`FirebaseService.registrarInspeccion`).
- [x] Se registra una inspección con estado y observación (`WriteBatch` + validación de formulario).
- [x] Se puede consultar el historial del activo (`getHistorialStream` descendente).
- [x] Las reglas de Firebase no están abiertas innecesariamente (`docs/firebase/firestore.rules`, `storage.rules`).
- [x] El repositorio contiene comentarios, README completo y CHANGELOG *(nota: recordar hacer push del nuevo commit)*.
- [ ] El APK release está probado en dispositivo físico y adjunto a GitHub Release *(APK ya compilado; falta subirlo al Release `v1.0.0` y confirmar instalación)*.
- [ ] El AAB está firmado y entregado en Moodle *(AAB ya compilado y verificado con `jarsigner`; falta entregarlo en Moodle)*.
- [ ] El material gráfico y comercial de Google Play está completo *(icono 512×512, feature graphic 1024×500 y textos listos; faltan las 4–6 capturas reales en `assets/store_listing/screenshots/`)*.
- [ ] Las fichas de evidencias de los cinco hitos están completas *(datos técnicos listos aquí; falta rellenar marcadores `[COMPLETAR]` con video Drive, capturas, dispositivo y firma)*.
