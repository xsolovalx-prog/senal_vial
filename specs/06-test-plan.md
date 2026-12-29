# 06 - Plan de Pruebas: Señal Vial

## 1. Estrategia y entorno de prueba
- **Dispositivo / entorno:** dispositivo físico Android (preferente) o emulador con cámara funcional e internet activo.
- **Criterio de validez:** las pruebas de escaneo QR y captura fotográfica deben ejecutarse con cámara real y servicios activos de Firebase (Authentication, Cloud Firestore y Firebase Storage). No se consideran válidas simulaciones ni imágenes estáticas.
- **Prueba automatizada base:** `test/widget_test.dart` verifica el renderizado inicial de `LoginScreen` con la marca `SEÑAL VIAL` y el botón `INGRESAR`.

## 2. Datos de prueba base
- **Cuenta técnico válido:** correo y contraseña habilitados en Firebase Authentication.
- **Cuenta inválida:** contraseña errónea o correo no registrado.
- **Señalética registrada en Firestore:** `id: "SIG-0001"`, `codigoQR: "SIG-0001"`, `activa: true` (sin datos personales en el QR).
- **QR desconocido / inactivo:** código QR con valor `"SIG-9999"` o texto no registrado en `senaleticas`.

## 3. Matriz de casos de prueba mínima

| ID | Escenario | Datos / Precondición | Resultado esperado | Estado | Evidencia real |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **TC-01** | Login con credenciales válidas | Usuario registrado en Firebase Auth. | Acceso al Panel Técnico y sesión activa (`AuthGate` redirige a `HomeMenuScreen`). | Pendiente evidencia | *Adjuntar captura `01_login.png` / `02_panel_tecnico.png` y video Drive* |
| **TC-02** | Login con contraseña incorrecta | Correo válido + contraseña errónea. | Mensaje de error comprensible en rojo; no se inicia sesión. | Pendiente evidencia | *Adjuntar captura de error en `docs/evidencias/`* |
| **TC-03** | Abrir pantalla privada sin sesión | Sin usuario autenticado en la app. | `AuthGate` bloquea pantallas privadas y muestra `LoginScreen`. | Verificado en código | *Revisar `lib/app/auth_gate.dart` + captura inicial sin sesión* |
| **TC-04** | Consultar señaléticas | Sesión activa; documentos en Firestore. | Listado de documentos reales de Firestore (y estado vacío si no hay registros). | Pendiente evidencia | *Adjuntar captura `03_listado_senaleticas.png`* |
| **TC-04b** | Generar, descargar e imprimir QR (RF-41 / RF-42) | Señalética creada (`SIG-0001`). | Se muestra la etiqueta QR sin datos personales; permite descargar PNG en `Pictures/SenalVial`, abrir impresión (`PrintManager`) y compartir. | Verificado en test widget | *Adjuntar captura del QR generado y archivo guardado/impreso* |
| **TC-05** | Escanear QR registrado | Cámara autorizada; QR `SIG-0001` activo. | Se resuelve el ID, se detiene el escáner (antirebote) y se abre la ficha del activo correcto. | Pendiente evidencia | *Adjuntar captura `04_escaner_qr.png` / video Drive* |
| **TC-06** | Escanear QR desconocido | Cámara autorizada; QR `SIG-9999` inexistente. | Diálogo `QR no registrado` informando que no existe o no está activo; permite reintentar. | Pendiente evidencia | *Adjuntar captura del diálogo en `docs/evidencias/`* |
| **TC-07** | Denegar permiso de cámara | Permiso `CAMERA` denegado en Android. | La app muestra vista de recuperación (`errorBuilder` / `SnackBar`) y permite volver sin bloquearse. | Pendiente evidencia | *Adjuntar captura del estado de permiso denegado* |
| **TC-08** | Capturar fotografía | Cámara real disponible; botón `Tomar fotografía`. | Se captura imagen real con `ImageSource.camera` y se muestra vista previa. | Pendiente evidencia | *Adjuntar captura `06_formulario_inspeccion.png`* |
| **TC-09** | Guardar inspección y fotografía | Formulario completo + foto real + red activa. | Archivo subido a Storage (`inspecciones/{id}/{inspId}.jpg`), documento en Firestore y `estadoActual` actualizado mediante `batch`. | Pendiente evidencia | *Adjuntar captura Firebase Console (Firestore + Storage)* |
| **TC-10** | Consultar historial | Señalética con una o más inspecciones previas. | Se muestran inspecciones del activo seleccionado ordenadas de más reciente a más antigua con foto. | Pendiente evidencia | *Adjuntar captura `05_ficha_historial.png`* |
| **TC-11** | Fallo de red al guardar | Sin conexión / modo avión al enviar inspección. | Se muestra `SnackBar` rojo de error y se evita informar éxito falso; el formulario permite reintentar. | Pendiente evidencia | *Adjuntar captura del error al guardar sin red* |
| **TC-12** | Instalar APK release | `build/app/outputs/flutter-apk/app-release.apk` (`66 MB`). | La app instala, inicia y ejecuta el flujo principal en dispositivo Android. | Pendiente evidencia | *APK compilado (`SHA-256: 688264...`); confirmar instalación en dispositivo físico* |

> **Nota de honestidad:** Antes de la entrega final en Moodle, ejecuta los casos pendientes en tu dispositivo Android físico y reemplaza la columna *Estado / Evidencia real* con tus capturas y el enlace de Google Drive.
