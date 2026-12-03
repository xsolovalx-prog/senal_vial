# 05 - Especificación de Interfaz de Usuario (UI): Señal Vial

## 1. Identidad visual y accesibilidad
- La interfaz aplica un sistema visual coherente para **Señal Vial** (colores corporativos, tipografía legible, jerarquía clara y consistencia con el ícono `512x512`, *feature graphic* `1024x500` y capturas de Google Play).
- Se consideran áreas táctiles cómodas (mínimo `48dp` en botones y acciones principales), buen contraste de texto y adaptación a distintos tamaños de pantalla sin desbordamientos.
- Cada vista contempla sus estados correspondientes: carga (`loading`), vacío (`empty`), error (`error`) y éxito (`success`).

## 2. Pantallas y flujos principales
1. **Inicio de sesión:** campos de correo y contraseña, validación de formulario, indicador de carga y mensajes claros ante credenciales inválidas o fallos de red.
2. **Inicio / menú técnico:** accesos claros al listado de señaléticas, al escáner QR (y creación de señalética si se habilita desde el menú/listado) y cierre de sesión.
3. **Listado de señaléticas:** consulta desde Cloud Firestore con indicador de carga, estado vacío cuando no hay registros, mensaje/reintento ante error y navegación a la ficha de detalle al tocar un ítem.
4. **Escáner QR:** vista de cámara real, control para evitar lecturas repetidas accidentales, resolución del identificador de la señalética y mensaje claro si el QR no existe o no está activo, además de manejo amigable si se deniega el permiso de cámara.
5. **Ficha de señalética:** muestra identificador (ej. `SIG-0001`), tipo/nombre, descripción, ubicación, estado actual (`Bueno`, `Regular`, `Malo`), botón para iniciar una nueva inspección y acceso al historial de inspecciones anteriores.
6. **Formulario de inspección:** selector controlado de estado de conservación (`Bueno`, `Regular`, `Malo`), campos de observación y recomendación, captura de fotografía real con vista previa, prevención de envíos duplicados y feedback claro de guardado o error.
7. **Confirmación / historial:** confirmación del resultado al guardar y listado de inspecciones asociadas a la señalética ordenadas de más reciente a más antigua.

## 3. Wireframes y prototipos
- Registrar aquí el enlace o ruta de los bocetos/wireframes elaborados para el Hito 1 (por ejemplo, en `docs/wireframes/`), asegurando que cubran todas las pantallas anteriores.