# Identidad Visual, Arquitectura de Pantallas y Flujos — Señal Vial

## 1. Sistema de identidad corporativa

**Señal Vial** utiliza una identidad visual de alto contraste diseñada para lectura rápida en terreno (exteriores) y coherencia entre el ícono, la aplicación y los materiales de Google Play.

### Paleta de colores

| Rol | Nombre | Hex | Uso principal |
| :--- | :--- | :--- | :--- |
| Primario UI | Gris Asfalto (`darkAsphalt`) | `#1E293B` | `AppBar`, textos principales y contraste |
| Acento UI | Ámbar Vial (`primaryAmber`) | `#F59E0B` | Botones principales (`ElevatedButton`) y alertas preventivas |
| Terciario UI | Azul Informativo (`regulatoryBlue`) | `#1D4ED8` | Referencias y acentos informativos |
| Fondo UI | Superficie Clara (`surfaceLight`) | `#F8FAFC` | Fondo general de pantallas para exteriores |
| Marca / Ícono | Teal Profundo | `#0C7186` | Fondo del ícono y banner comercial |
| Marca / Ícono | Naranja Señal | `#FB750C` | Luz superior del semáforo en el emblema |
| Marca / Ícono | Verde Menta | `#1BB7AB` | Luz inferior y verificación en el emblema |
| Semántico | Bueno / Regular / Malo | `#16A34A` / `#F59E0B` / `#DC2626` | Chips y avatares de estado de conservación |

### Recursos gráficos oficiales
- Icono fuente launcher: [`assets/icon/icon.png`](../assets/icon/icon.png) (`512 × 512 px`)
- Icono Google Play full-bleed: [`assets/store_listing/icon_512x512.png`](../assets/store_listing/icon_512x512.png) (`512 × 512 px`, PNG 32 bits RGBA)
- Feature Graphic Google Play: [`assets/store_listing/feature_graphic_1024x500.png`](../assets/store_listing/feature_graphic_1024x500.png) (`1024 × 500 px`, PNG 24 bits RGB, sin transparencia)

---

## 2. Arquitectura y flujo de navegación

```mermaid
flowchart TD
    A["main.dart (Firebase.initializeApp)"] --> B["AuthGate (authStateChanges)"]
    B -- "Sin sesión" --> C["LoginScreen (RF-28)"]
    C -- "Inicio de sesión válido" --> D["HomeMenuScreen (Panel Técnico)"]
    B -- "Sesión activa" --> D

    D --> E["QrScannerScreen (RF-33 / RF-43)"]
    D --> F["SenaleticaListScreen (RF-29)"]
    D --> G["CrearSenaleticaScreen (RF-30)"]
    D -- "Cerrar sesión" --> C

    E -- "QR válido" --> H["SenaleticaDetailScreen (RF-29 / RF-45)"]
    E -- "QR desconocido" --> E2["Diálogo: QR no registrado (TC-06)"]
    E -- "Permiso denegado" --> E3["Vista de recuperación (TC-07)"]

    F -- "Tocar ítem" --> H
    F -- "Botón Nueva" --> G
    H -- "Nueva inspección" --> I["InspeccionFormScreen (RF-31, 32, 34, 35, 37)"]
    I -- "Guardar (Storage + WriteBatch)" --> H
```

---

## 3. Flujo de persistencia en Firebase

```mermaid
sequenceDiagram
    actor Tec as Técnico
    participant App as App Flutter
    participant Auth as Firebase Auth
    participant Cam as Cámara Android
    participant Sto as Firebase Storage
    participant FS as Cloud Firestore

    Tec->>App: Ingresa correo y contraseña
    App->>Auth: signInWithEmailAndPassword()
    Auth-->>App: User (UID + email)
    Tec->>App: Escanea QR (ej. SIG-0001)
    App->>FS: Query senaleticas where codigoQR == SIG-0001
    FS-->>App: DocumentSnapshot
    Tec->>App: Toma fotografía y completa formulario
    App->>Cam: ImagePicker(ImageSource.camera)
    Cam-->>App: File (JPEG)
    App->>Sto: putFile(inspecciones/SIG-0001/inspId.jpg)
    Sto-->>App: fotoUrl
    App->>FS: WriteBatch (set inspecciones + update estadoActual)
    FS-->>App: Confirmación atómica
```

---

## 4. Boceto estructural de pantallas clave

| Pantalla | Componentes principales | Estados UI contemplados |
| :--- | :--- | :--- |
| `LoginScreen` | Logo `SEÑAL VIAL`, correo, contraseña, botón `INGRESAR` | Normal, validaciones, cargando (`_isLoading`), error rojo (`_errorMessage`) |
| `HomeMenuScreen` | Tarjeta de técnico autenticado, botones QR / Listado / Nueva, logout | Sesión activa con `user.email` |
| `SenaleticaListScreen` | `ListView.builder` de `Card`, chip semántico de estado, `FAB Nueva` | Carga, vacío, error, datos en tiempo real |
| `QrScannerScreen` | Cámara full-screen `MobileScanner` | Escaneando, procesando (overlay antirebote), QR no registrado, permiso denegado |
| `SenaleticaDetailScreen` | Cabecera con datos en vivo, botón inspección, historial descendente con foto | Carga, sin inspecciones, error, imagen fallida (`errorBuilder`) |
| `InspeccionFormScreen` | Dropdown estado, observación, recomendación, vista previa foto, botón cámara y guardar | Sin foto, con vista previa, guardando (botón bloqueado), éxito/error (`SnackBar`) |
