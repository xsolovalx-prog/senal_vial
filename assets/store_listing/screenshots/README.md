# Capturas reales de la aplicación — Señal Vial

De acuerdo con la rúbrica de evaluación (secciones 12.3, 14 y 19):
> *"Las capturas y videos deben corresponder a la aplicación ejecutándose; mockups no sustituyen pruebas funcionales."*

Por honestidad y cumplimiento de la pauta, en esta carpeta debes guardar **mínimo 4 (6 recomendadas) capturas reales** tomadas directamente desde tu dispositivo Android físico o emulador ejecutando la app (`app-release.apk`).

## Nombres sugeridos

| Archivo | Pantalla a capturar | Requerimiento / Caso relacionado |
| :--- | :--- | :--- |
| `01_login.png` | Pantalla de inicio de sesión (`SEÑAL VIAL`, correo y contraseña) | RF-28 / TC-01 |
| `02_panel_tecnico.png` | Panel técnico autenticado (accesos a QR, listado y nueva señalética) | RF-28 / HU-01 |
| `03_listado_senaleticas.png` | Listado de señaléticas activas desde Cloud Firestore con badges de estado | RF-29 / TC-04 |
| `04_escaner_qr.png` | Vista de cámara real escaneando código QR (ej. `SIG-0001`) | RF-33, RF-43 / TC-05 |
| `05_ficha_historial.png` | Ficha de señalética con historial ordenado de inspecciones y foto cargada | RF-29, RF-45 / TC-10 |
| `06_formulario_inspeccion.png` | Formulario de inspección con estado seleccionado, observación y vista previa de foto real | RF-31, RF-32, RF-34, RF-35, RF-37 / TC-08, TC-09 |

## Recomendación adicional (opcional)
- Para el **Hito 4**, también puedes guardar una captura del **error controlado de credenciales inválidas** (TC-02), **QR desconocido** (TC-06) o **permiso de cámara denegado** (TC-07) dentro de `docs/evidencias/`.
- Formato recomendado: PNG vertical (por ejemplo `1080 × 2400 px` o la resolución nativa del teléfono).
