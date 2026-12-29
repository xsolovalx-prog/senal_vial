# Ficha Comercial Google Play — Señal Vial

> Material comercial y técnico preparado para la entrega de **Señal Vial** (módulo CS-430-0 Desarrollo de Aplicaciones Móviles). No requiere publicación pagada en Google Play Store.

---

## 1. Identidad de la ficha

| Campo | Contenido |
| :--- | :--- |
| **Nombre de la app** | Señal Vial |
| **Tagline / Eslogan** | Control e inspección de señaléticas en terreno con respaldo en la nube. |
| **Categoría sugerida** | Productividad *(alternativa: Herramientas / Negocios)* |
| **Público objetivo** | Técnicos de terreno, supervisores operativos y cuadrillas de mantenimiento de empresas que fabrican, instalan o mantienen señalética vial. |
| **Propuesta de valor** | Centraliza la identificación rápida mediante QR, la evaluación del estado de conservación y el respaldo fotográfico real en una sola aplicación móvil Android conectada a Firebase. |
| **Versión** | `1.0.0` (`versionCode: 1`) |
| **Plataforma** | Android |

---

## 2. Descripción breve (máximo 80 caracteres)

```text
Inspecciona señaléticas por QR con respaldo fotográfico en la nube.
```

*(Longitud verificada: **67 / 80 caracteres**)*

---

## 3. Descripción completa

```text
Señal Vial es una aplicación móvil Android diseñada para técnicos de terreno que necesitan consultar, identificar e inspeccionar señaléticas viales de forma rápida, ordenada y con respaldo fotográfico en la nube.

Olvida los formularios en papel y las fotografías dispersas. Con Señal Vial, cada activo tiene su propia ficha y su historial actualizado de inspecciones.

FUNCIONALIDADES PRINCIPALES
• Acceso seguro para técnicos: inicio y cierre de sesión con Firebase Authentication; las pantallas operativas permanecen protegidas cuando no hay sesión activa.
• Consulta de señaléticas: listado actualizado en tiempo real desde Cloud Firestore y ficha de detalle con identificador, ubicación, descripción y estado actual.
• Registro desde terreno: formulario validado para incorporar nuevas señaléticas con código identificador único (sin datos personales en el QR).
• Escáner QR con cámara real: identifica al instante una señalética activa mediante su código QR, con control antirebote e informes claros ante códigos desconocidos o permisos denegados.
• Inspecciones con fotografía real: captura una fotografía desde la cámara del dispositivo, revisa la vista previa, selecciona el estado de conservación controlado (Bueno, Regular o Malo) y registra observaciones técnicas y recomendaciones.
• Historial por activo: consulta las inspecciones anteriores de cada señalética ordenadas de la más reciente a la más antigua, junto con su respaldo fotográfico.

¿A QUIÉN ESTÁ DIRIGIDA?
A técnicos de mantenimiento vial, inspectores de terreno y equipos operativos que requieren trazabilidad confiable por cada señalética instalada.

REQUISITOS DE USO
• Dispositivo Android con cámara funcional y conexión a internet activa.
• Cuenta de técnico habilitada en Firebase Authentication.

Nota: Esta versión MVP requiere conexión a internet para consultar y guardar registros. No incluye operación sin conexión (offline), sincronización diferida ni generación o desactivación de códigos QR dentro de la app.
```

---

## 4. Etiquetas y palabras clave sugeridas

`señalización vial`, `inspección en terreno`, `código QR`, `mantenimiento vial`, `evidencia fotográfica`, `control de activos`, `historial de inspecciones`, `gestión operativa`, `activos viales`, `Firebase`

---

## 5. Política / Declaración de privacidad y permisos

> Texto transparente acorde al comportamiento real del código fuente en `v1.0.0`. No declara certificaciones ni políticas externas inexistentes.

**Permisos solicitados por la aplicación:**
- **Cámara (`android.permission.CAMERA`):** se utiliza únicamente mientras el técnico usa el escáner QR o captura una fotografía de respaldo dentro del formulario de inspección. No se graba video ni se accede a la cámara en segundo plano.
- **Acceso a internet:** necesario para autenticar al técnico y sincronizar datos en tiempo real con los servicios de Firebase.

**Datos tratados:**
- **Cuenta del técnico (Firebase Authentication):** correo electrónico y UID utilizados exclusivamente para autenticar el acceso y vincular la autoría de cada inspección. No se almacenan contraseñas en Cloud Firestore.
- **Datos de señaléticas e inspecciones (Cloud Firestore):** identificador del activo, código QR (sin datos personales), tipo/nombre, ubicación textual, descripción, estado de conservación (`Bueno`, `Regular`, `Malo`), fecha/hora, observación, recomendación, UID/correo del técnico y referencia a la fotografía.
- **Fotografías de inspección (Firebase Storage):** imágenes capturadas voluntariamente por el técnico al registrar una inspección, almacenadas bajo `inspecciones/{senaleticaId}/{inspeccionId}.jpg` con acceso restringido a usuarios autenticados.

**Alcance de privacidad:**
- Los códigos QR de las señaléticas identifican únicamente al activo (ejemplo: `SIG-0001`) y **no** deben contener datos personales.
- La aplicación no recopila ubicación GPS en segundo plano, contactos, audio ni datos con fines publicitarios.

---

## 6. Inventario de piezas gráficas

| Pieza | Archivo | Especificación | Estado |
| :--- | :--- | :--- | :--- |
| **Icono Google Play** | `assets/store_listing/icon_512x512.png` | `512 × 512 px`, PNG 32 bits (RGBA), full-bleed sin bordes | Listo |
| **Feature graphic** | `assets/store_listing/feature_graphic_1024x500.png` | `1024 × 500 px`, PNG 24 bits (RGB), sin transparencia | Listo |
| **Icono launcher** | `assets/icon/icon.png` | `512 × 512 px`, PNG usado por `flutter_launcher_icons` | Listo |
| **Capturas reales** | `assets/store_listing/screenshots/` | Mínimo 4 (6 recomendadas) reales en formato vertical | Pendiente (agregar desde dispositivo real) |
