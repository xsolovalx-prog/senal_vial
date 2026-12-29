# 03 - Arquitectura del Sistema: Señal Vial

## 1. Enfoque arquitectónico
La aplicación **Señal Vial** se desarrolla en **Flutter / Dart** siguiendo una organización modular por *features* y separación por capas para mantener la UI desacoplada de la lógica y del acceso a Firebase:
- **Presentación (`lib/features/<modulo>/presentation` y `lib/shared`):** pantallas, widgets reutilizables, estados de carga/vacío/error/éxito y control de formularios.
- **Estado y lógica (`lib/features/<modulo>/application` o providers/controllers):** gestión de flujo, validaciones de negocio, prevención de envíos duplicados y coordinación con repositorios.
- **Acceso a datos (`lib/data`):** integración con Firebase Authentication, Cloud Firestore y Firebase Storage, junto con modelos serializables y manejo seguro de nulos.

## 2. Estructura de carpetas propuesta
- `lib/app/`: configuración global, tema visual de **Señal Vial**, rutas y guardas de sesión.
- `lib/features/auth/`: inicio y cierre de sesión, validación de credenciales y protección de vistas privadas.
- `lib/features/senaleticas/`: listado, ficha de detalle y creación de señaléticas.
- `lib/features/qr_scanner/`: lectura de códigos QR mediante cámara real, control antirebote y resolución de identificador.
- `lib/features/inspecciones/`: captura de fotografía con vista previa, formulario de inspección, subida a Storage, guardado en Firestore e historial ordenado.
- `lib/data/`: repositorios y servicios de Firebase (`auth_service`, `senaleticas_repository`, `inspecciones_repository`, `storage_service`) y modelos de datos.
- `lib/shared/`: widgets compartidos, manejo de permisos de cámara, formateadores de fecha/estado y componentes de error/carga.

## 3. Navegación y protección de rutas
- El estado de autenticación de **Firebase Authentication** controla el acceso a la aplicación.
- Si no hay sesión activa, cualquier intento de entrar a pantallas privadas (menú técnico, listado, ficha, escáner QR, formulario de inspección o historial) bloquea el acceso o redirige a la vista de inicio de sesión.
- Al cerrar sesión, se limpia el estado de sesión y se vuelve a la pantalla de login.

## 4. Integración con servicios Firebase y hardware
- **Firebase Authentication:** autenticación por correo y contraseña para técnicos.
- **Cloud Firestore:** almacenamiento de documentos de `senaleticas` e `inspecciones` (y `usuarios` opcional sin contraseñas), vinculados mediante identificadores estables (`id` / `senaleticaId`).
- **Firebase Storage:** almacenamiento de fotografías capturadas en terreno y recuperación de su `fotoUrl` / `fotoPath`.
- **Cámara real:** utilizada tanto para escanear códigos QR (`RF-33 / RF-43`) como para capturar fotografías reales con vista previa (`RF-31 / RF-32`) en un dispositivo o emulador con cámara funcional.

## 5. Decisiones técnicas, dependencias y uso de IA
- Las dependencias elegidas para Firebase, cámara, lectura QR, permisos y selección de archivos deben declararse y justificarse en el `README.md`, verificando compatibilidad con las versiones de Flutter y Android utilizadas.
- **Generación y exportación de QR (`RF-41 / RF-42`):** renderizado en la app con `qr_flutter` (`QrGeneratorScreen`) y canal nativo Android `com.example.senal_vial/qr_actions` (`MainActivity.kt`) para guardar PNG en `Pictures/SenalVial` (`MediaStore`), imprimir con `PrintManager` y compartir con `FileProvider`.
- No se implementan modo offline, colas de sincronización ni desactivación de QR (`RF-38` a `RF-40`, `RF-46` excluidos).
- El uso de herramientas de IA durante el desarrollo se registra y declara formalmente; todo código o especificación incluida es revisado, comprendido y defendible individualmente.