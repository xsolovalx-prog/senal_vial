# 04 - Modelo de Datos y Reglas de Seguridad: Señal Vial

## 1. Colecciones en Cloud Firestore

### Colección `senaleticas`
Representa cada activo vial registrado en el sistema.
- `id` (`string`): identificador único y estable de la señalética (ejemplo: `SIG-0001`).
- `codigoQR` (`string`): contenido codificado en el QR que permite resolver `id` (ejemplo: `SIG-0001`). **No debe incluir datos personales.**
- `nombre` / `tipo` (`string`): nombre o tipo de señalética (ejemplo: `Pare`, `Ceda el paso`, `Velocidad máxima 50`).
- `descripcion` (`string`): detalle técnico o visual del activo.
- `ubicacionTexto` (`string`): referencia legible de ubicación o tramo en terreno.
- `estadoActual` (`string`): estado controlado actual (`Bueno`, `Regular` o `Malo`).
- `fechaInstalacion` (`timestamp` / `string`, opcional): fecha de instalación si aplica.
- `activa` (`bool`): indica si la señalética está activa en el catálogo.

### Colección `inspecciones`
Representa cada inspección realizada sobre una única señalética.
- `id` (`string`): identificador único de la inspección.
- `senaleticaId` (`string`): identificador de la señalética inspeccionada (relación por ID con `senaleticas`).
- `tecnicoUid` (`string`): UID del técnico autenticado en Firebase Authentication.
- `tecnicoEmail` (`string`, opcional): correo del técnico autenticado.
- `fechaHora` (`timestamp`): fecha y hora del registro de inspección (usada para ordenar el historial de más reciente a más antigua).
- `estadoConservacion` (`string`): estado controlado seleccionado (`Bueno`, `Regular` o `Malo`).
- `observacion` (`string`): observación técnica obligatoria.
- `recomendacion` (`string`, opcional): recomendación técnica asociada.
- `fotoPath` (`string`): ruta del archivo en Firebase Storage.
- `fotoUrl` (`string`): URL de acceso/referencia de la fotografía almacenada.
- `latitud` / `longitud` (`number`, opcional): coordenadas si se capturan.

### Colección `usuarios` (opcional)
- `uid` (`string`): coincide con el UID de Firebase Authentication.
- `nombre` (`string`): nombre del técnico.
- `rol` (`string`): rol operativo (ejemplo: `tecnico`).
- `activo` (`bool`): estado de habilitación de cuenta.
- **Regla estricta:** nunca almacenar contraseñas ni tokens sensibles en Firestore; Firebase Authentication administra las credenciales.

## 2. Relaciones, consultas e índices
- Cada documento en `inspecciones` referencia a una única señalética mediante `senaleticaId` y al técnico mediante `tecnicoUid` (y/o `tecnicoEmail`).
- El historial de una señalética filtra por `senaleticaId == <id>` y ordena por `fechaHora` descendente (`orderBy('fechaHora', descending: true)`). Si Firestore solicita un índice compuesto para ese filtro + orden, se crea y documenta en este archivo.

## 3. Reglas de seguridad (Firebase)
- **Cloud Firestore:** restringir lectura y escritura a usuarios autenticados (`request.auth != null`) y validar campos/tipos en creaciones o actualizaciones relevantes en lugar de dejar reglas abiertas (`allow read, write: if true`).
- **Firebase Storage:** restringir lectura y escritura de fotografías a usuarios autenticados (`request.auth != null`) y validar tipo/tamaño de archivo cuando aplique.
- **Control de versiones:** nunca subir `google-services.json` con secretos sensibles si no corresponde o mantener estrictamente fuera del repo cualquier clave privada, archivo de servicio, keystore (`*.jks`, `*.keystore`) o `key.properties`.








rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Solo técnicos autenticados pueden leer y crear señaléticas o inspecciones
    match /senaleticas/{senaleticaId} {
      allow read, create, update: if request.auth != null;
      allow delete: if false; // Evita borrado accidental en terreno
    }
    match /inspecciones/{inspeccionId} {
      allow read, create: if request.auth != null
        && request.resource.data.tecnicoUid == request.auth.uid;
      allow update, delete: if false; // Auditoría inmutable
    }
  }
}







rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /inspecciones/{senaleticaId}/{fileName} {
      allow read: if request.auth != null;
      allow write: if request.auth != null
                   && request.resource.size < 5 * 1024 * 1024 // Máx 5MB
                   && request.resource.contentType.matches('image/.*');
    }
  }
}