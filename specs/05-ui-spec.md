# 05 - Especificación de Interfaz de Usuario (UI): Señal Vial

## 1. Identidad visual y accesibilidad
- La interfaz aplica un sistema visual coherente para **Señal Vial** definido en `lib/app/theme.dart` (`SenalVialTheme.lightTheme`, Material Design 3):
  - **Ámbar vial preventivo (`#F59E0B`):** acciones principales y botones elevados (`ElevatedButton`).
  - **Gris asfalto operativo (`#1E293B`):** `AppBar`, textos principales y alto contraste.
  - **Azul informativo (`#1D4ED8`):** color terciario de soporte.
  - **Superficie clara (`#F8FAFC`):** legibilidad en exteriores.
  - **Identidad de ícono y marca Play Store:** teal profundo (`#0C7186`), naranja señal (`#FB750C`) y verde menta (`#1BB7AB`).
- Colores semánticos para estado de conservación: `Bueno` (verde), `Regular` (naranja/ámbar) y `Malo` (rojo).
- Se consideran áreas táctiles cómodas (mínimo `48dp` en botones y acciones principales), buen contraste de texto y desplazamiento vertical (`SingleChildScrollView` / `ListView`) para evitar desbordamientos en distintos tamaños de pantalla.
- Cada vista contempla sus estados correspondientes: carga (`loading`), vacío (`empty`), error (`error`) y éxito (`success`).

## 2. Pantallas y flujos principales
1. **Inicio de sesión (`LoginScreen`):** campos de correo y contraseña, validación de formulario, indicador de carga y mensajes claros ante credenciales inválidas o fallos de red.
2. **Inicio / menú técnico (`HomeMenuScreen`):** tarjeta del técnico autenticado, accesos claros a escanear QR, consultar listado, registrar nueva señalética y cerrar sesión.
3. **Listado de señaléticas (`SenaleticaListScreen`):** consulta en tiempo real desde Cloud Firestore con indicador de carga, estado vacío cuando no hay registros, mensaje ante error, botón flotante `Nueva` y navegación a la ficha de detalle al tocar un ítem.
4. **Creación de señalética (`CrearSenaleticaScreen`):** formulario validado con código QR único, nombre/tipo, ubicación, descripción opcional y selector controlado de estado inicial.
5. **Escáner QR (`QrScannerScreen`):** vista de cámara real (`mobile_scanner`), control antirebote (`_isProcessing`), diálogo claro si el QR no existe o no está activo y vista de recuperación si se deniega el permiso de cámara.
6. **Ficha de señalética (`SenaleticaDetailScreen`):** muestra identificador (ej. `SIG-0001`), tipo/nombre, descripción, ubicación, estado actual actualizado en tiempo real, botón para registrar nueva inspección y listado de inspecciones anteriores con fotografía.
7. **Formulario de inspección (`InspeccionFormScreen`):** selector controlado de estado de conservación (`Bueno`, `Regular`, `Malo`), campos de observación y recomendación, captura de fotografía real con vista previa, prevención de envíos duplicados y feedback claro de guardado o error.

## 3. Wireframes, flujo y material de marca
- Diagramas de navegación, arquitectura visual y guía de marca documentados en [`docs/identidad-visual-y-wireframes.md`](../docs/identidad-visual-y-wireframes.md).
- Material gráfico de Google Play disponible en [`assets/store_listing/`](../assets/store_listing/store_listing_copy.md) (`icon_512x512.png`, `feature_graphic_1024x500.png` y carpeta `screenshots/` para capturas reales).
