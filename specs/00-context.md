# 00 - Contexto del Proyecto: Señal Vial

## 1. Problema
Una empresa que fabrica e instala señaléticas requiere que sus técnicos puedan consultar activos en terreno, identificarlos de forma rápida y registrar inspecciones con respaldo fotográfico. Actualmente, parte de esta información puede quedar dispersa en formularios, fotografías o registros manuales, dificultando el seguimiento del estado de cada señalética y su trazabilidad.

## 2. Objetivo
Desarrollar individualmente una aplicación móvil Android en Flutter (**Señal Vial**) con persistencia en Firebase para que un técnico autenticado pueda crear y consultar señaléticas, escanear códigos QR con la cámara del dispositivo, registrar inspecciones, actualizar el estado de conservación, adjuntar fotografías reales y revisar el historial de inspecciones por señalética.

## 3. Usuarios y actores
- **Técnico de terreno (usuario principal):** inicia sesión en la aplicación, consulta y crea señaléticas, escanea códigos QR en terreno, registra inspecciones con fotografía y revisa el historial de cada activo.
- **Servicios de Firebase (Authentication, Cloud Firestore, Firebase Storage):** gestionan la autenticación de técnicos, la persistencia de señaléticas e inspecciones, y el almacenamiento de fotografías.

## 4. Alcance obligatorio (MVP)
- **RF-28:** Autenticación de técnicos (inicio y cierre de sesión con Firebase Authentication; bloqueo de vistas privadas sin sesión).
- **RF-29:** Consulta de señaléticas (listado desde Cloud Firestore y acceso a ficha de detalle).
- **RF-30:** Creación de señalética desde terreno (formulario con validación y guardado en Firebase).
- **RF-31 / RF-32:** Captura y asociación de fotografías (cámara real, captura, vista previa y asociación a señalética/inspección).
- **RF-33 / RF-43:** Escaneo QR (lectura con cámara real para resolver el identificador de una señalética existente).
- **RF-34:** Registro de inspecciones (vinculada a una señalética, con fecha/hora, técnico autenticado y datos requeridos).
- **RF-35:** Actualización de conservación (selección controlada: *Bueno*, *Regular* o *Malo*).
- **RF-37:** Registro de observaciones (observaciones técnicas y recomendaciones).
- **RF-45:** Consulta de historial (inspecciones anteriores de la señalética ordenadas de más reciente a más antigua).

## 5. Exclusiones y funcionalidades acotadas
- **RF-38 (Operación sin conexión):** Excluido; no se implementa persistencia local offline, cola de pendientes ni resolución de conflictos.
- **RF-39 (Sincronización):** Excluido; no se implementa estrategia offline-first ni sincronización diferida.
- **RF-40 (Estado de sincronización):** Excluido; no aplica sin sincronización propia implementada.
- **RF-41 y RF-42 (Generar/descargar QR desde la app):** Excluidos del desarrollo móvil; los QR se entregan como datos de prueba o se generan externamente y la app solo los lee.
- **RF-46 (Reemplazo/desactivación QR):** Excluido; no se implementa gestión de ciclo de vida, auditoría ni administración de identificadores QR.

## 6. Restricciones y seguridad
- El desarrollo es individual y debe seguir la metodología **Spec-Driven Development (SDD)** con trazabilidad y commits incrementales en GitHub.
- El código QR debe permitir resolver el identificador único de la señalética (por ejemplo, `SIG-0001`) y **no** debe contener datos personales.
- Las pruebas de lectura QR y captura fotográfica deben realizarse en un dispositivo o emulador con cámara funcional (sin simulaciones ni imágenes estáticas).
- No se deben publicar credenciales, claves privadas, tokens, archivos de servicio ni keystores/firmas en el repositorio.

## 7. Supuestos
- El dispositivo Android cuenta con conexión a internet funcional para operar con Firebase durante las pruebas y el uso del MVP.
- Existen cuentas de prueba habilitadas en Firebase Authentication y datos iniciales de señaléticas en Cloud Firestore (o se crean mediante el flujo habilitado).
- El código QR escaneado contiene el identificador de la señalética (o un valor resoluble directamente a su ID).