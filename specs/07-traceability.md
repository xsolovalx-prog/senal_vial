# 07 - Matriz de Trazabilidad: Señal Vial

| RF | Historia de Usuario | Especificación SDD | Tarea / Módulo | Commit(s) | Caso(s) de Prueba | Evidencia |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **RF-28** (Autenticar técnicos) | HU-01 | `01-requirements`, `03-architecture`, `05-ui-spec` | `lib/app/auth_gate.dart`, `lib/features/auth/login_screen.dart`, `lib/features/senaleticas/home_menu_screen.dart` | `a7bf054`, `a247b94` | TC-01, TC-02, TC-03 | Capturas Hito 2 + `docs/fichas-hitos-evidencias.md` |
| **RF-29** (Consultar señaléticas) | HU-02 | `01-requirements`, `04-data-model`, `05-ui-spec` | `lib/data/firebase_service.dart`, `lib/features/senaleticas/senaletica_list_screen.dart`, `senaletica_detail_screen.dart` | `a7bf054`, `a247b94` | TC-04 | Captura listado/ficha Hito 2–3 |
| **RF-30** (Crear señalética desde terreno) | HU-03 | `01-requirements`, `04-data-model`, `05-ui-spec` | `lib/data/firebase_service.dart` (`crearSenaletica`), `lib/features/senaleticas/crear_senaletica_screen.dart` | `a7bf054`, `a247b94` | TC-04 | Captura formulario + Firestore Hito 3 |
| **RF-31 / RF-32** (Capturar y asociar fotos) | HU-05 | `01-requirements`, `03-architecture`, `04-data-model` | `lib/features/inspecciones/inspeccion_form_screen.dart`, `lib/data/firebase_service.dart` (`registrarInspeccion`) | `a7bf054`, `a247b94` | TC-07, TC-08, TC-09 | Captura vista previa + Storage + video Hito 3 |
| **RF-33 / RF-43** (Escanear QR) | HU-04 | `01-requirements`, `03-architecture`, `05-ui-spec` | `lib/features/qr_scanner/qr_scanner_screen.dart`, `lib/data/firebase_service.dart` (`getSenaleticaByQr`) | `a7bf054`, `a247b94` | TC-05, TC-06, TC-07 | Captura escáner QR + video Hito 3 |
| **RF-34** (Registrar inspecciones) | HU-05 | `01-requirements`, `04-data-model`, `05-ui-spec` | `lib/features/inspecciones/inspeccion_form_screen.dart`, `lib/data/firebase_service.dart` (`WriteBatch`) | `a7bf054`, `a247b94` | TC-09, TC-11 | Documento Firestore + video Hito 3 |
| **RF-35** (Actualizar conservación) | HU-05 | `01-requirements`, `04-data-model`, `05-ui-spec` | Dropdown controlado (`Bueno` / `Regular` / `Malo`) + `batch.update` en `senaleticas` | `a7bf054`, `a247b94` | TC-09 | Captura + actualización en tiempo real en ficha |
| **RF-37** (Registrar observaciones) | HU-05 | `01-requirements`, `04-data-model`, `05-ui-spec` | Campos `observacion` (obligatorio) y `recomendacion` (opcional) en `inspeccion_form_screen.dart` | `a7bf054`, `a247b94` | TC-09 | Documento Firestore Hito 3 |
| **RF-41** (Generar QR) | HU-03 / HU-04 | `01-requirements`, `03-architecture`, `05-ui-spec` | `lib/features/qr_generator/qr_generator_screen.dart`, `crear_senaletica_screen.dart`, `senaletica_detail_screen.dart`, `home_menu_screen.dart` | *Por commitear* | TC-04 (QR) | Captura etiqueta QR generada + video |
| **RF-42** (Descargar / imprimir QR) | HU-03 / HU-04 | `01-requirements`, `03-architecture`, `05-ui-spec` | `lib/data/qr_actions_service.dart`, `MainActivity.kt` (`MediaStore`, `PrintManager`, `FileProvider`), `qr_file_paths.xml` | *Por commitear* | TC-04 (QR) | PNG en galería / PDF impresión / compartir |
| **RF-44** (Mostrar Ficha) | HU-04 | `01-requirements`, `03-architecture`, `05-ui-spec` | `qr_scanner_screen.dart` → `senaletica_detail_screen.dart` | `a7bf054`, `a247b94` | TC-05 | Video demostrando escaneo → ficha |
| **RF-45** (Consultar historial) | HU-06 | `01-requirements`, `04-data-model`, `05-ui-spec` | `getHistorialStream` (`orderBy('fechaHora', descending: true)`) en `senaletica_detail_screen.dart` | `a7bf054`, `a247b94` | TC-10 | Captura historial Hito 4 |

## Referencia de commits del repositorio
- `a7bf054` — *especificaciones iniciales SDD* (2026-11-30)
- `a247b94` — *feat: configura firma digital y compila binarios release apk y aab* (2026-12-03)
- *Siguiente commit sugerido:* *docs: completa comentarios, README, CHANGELOG, especificaciones SDD, material Play y fichas de hitos*
