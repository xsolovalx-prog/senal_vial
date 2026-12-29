# Guía para la Defensa Individual (10–12 min) — Señal Vial

> Nota: La guía `.docx` incluía un par de ejemplos residuales de otra temática (*"perfil infantil / temporizador / cepillado"*). Esta pauta está adaptada íntegramente a **Señal Vial** y a tu código real.

## 1. Estructura sugerida (10–12 minutos)

| Tiempo | Bloque | Qué mostrar / explicar |
| :--- | :--- | :--- |
| **2 min** | Producto y alcance | Problema de la empresa vial, rol del técnico, RF implementados (`RF-28` a `RF-45`) y exclusiones justificadas (`RF-38` a `RF-42`, `RF-46`). |
| **3 min** | Autenticación y Firestore | `LoginScreen` + `AuthGate` (`authStateChanges`), prueba de error con clave incorrecta, ingreso válido, `HomeMenuScreen` y listado en tiempo real desde Cloud Firestore. |
| **3 min** | QR, cámara, inspección e historial | Escáner QR (`mobile_scanner` + control antirebote `_isProcessing`), foto real con `ImagePicker`, carga a Storage, `WriteBatch` en Firestore y actualización instantánea del historial y `estadoActual`. |
| **2 min** | SDD, trazabilidad y arquitectura | Recorrido por `/specs` (`00` a `08`), `specs/07-traceability.md`, capas `app/`, `data/`, `features/`, reglas de seguridad en `docs/firebase/` y commits en GitHub. |
| **2 min** | Release, firma y material Play | APK en GitHub Release (`v1.0.0`), AAB firmado verificado con `jarsigner -verify` (sin mostrar secretos ni `key.properties`), ícono `512×512`, *feature graphic* `1024×500` y ficha comercial. |

## 2. Preguntas técnicas frecuentes y dónde está la respuesta

1. **¿Cómo impides que alguien entre a pantallas privadas sin iniciar sesión?**
   - En `lib/app/auth_gate.dart`: `StreamBuilder<User?>` escucha `FirebaseAuth.instance.authStateChanges()`. Si `snapshot.hasData` es `false`, retorna `LoginScreen`.
2. **¿Cómo evitas que el escáner QR abra la misma ficha varias veces?**
   - En `lib/features/qr_scanner/qr_scanner_screen.dart`: la bandera booleana `_isProcessing` bloquea eventos duplicados y llama a `_controller.stop()` antes de consultar Firestore.
3. **¿Cómo garantizas consistencia entre la nueva inspección y el estado de la señalética?**
   - En `lib/data/firebase_service.dart`: `registrarInspeccion()` usa `WriteBatch` (`batch.set` en `inspecciones` + `batch.update` en `senaleticas`), evitando actualizaciones parciales.
4. **¿Qué pasa si se cae el internet al guardar?**
   - Primero falla la subida a Storage o el `batch.commit()`, se captura en `try/catch` en `InspeccionFormScreen` y se muestra un `SnackBar` rojo sin cerrar la pantalla ni reportar éxito falso.
5. **¿Dónde están las credenciales de firma y cómo las proteges?**
   - `android/key.properties` y `android/app/upload-keystore.jks` existen solo localmente y están excluidos en `.gitignore`. En Git solo se sube la plantilla ficticia `android/key.properties.example`.
6. **¿Por qué las reglas de `inspecciones` bloquean `update` y `delete`?**
   - Para asegurar trazabilidad e inmutabilidad de auditoría; además se verifica `request.resource.data.tecnicoUid == request.auth.uid` en la creación.

## 3. Posibles modificaciones rápidas en vivo
El docente podría pedirte, por ejemplo:
- Agregar un nuevo estado controlado (ej. `Crítico`): cambiar las listas `['Bueno', 'Regular', 'Malo']` en `crear_senaletica_screen.dart`, `inspeccion_form_screen.dart` y `_colorEstado()` en `senaletica_list_screen.dart`.
- Hacer obligatoria la recomendación: añadir `validator` al `TextFormField` de `_recCtrl` en `inspeccion_form_screen.dart`.
- Validar largo mínimo o formato del código QR (`^SIG-\d{4}$`): actualizar el `validator` de `_qrCtrl` en `crear_senaletica_screen.dart`.
