# 06 - Plan de Pruebas: Señal Vial

## 1. Estrategia y entorno de prueba
- **Dispositivo / entorno:** dispositivo físico Android (preferente) o emulador con cámara funcional e internet activo[cite: 1].
- **Criterio de validez:** las pruebas de escaneo QR y captura fotográfica se ejecutan con cámara real y servicios activos de Firebase (Authentication, Cloud Firestore y Firebase Storage)[cite: 1]. No se consideran válidas simulaciones ni imágenes estáticas[cite: 1].

## 2. Datos de prueba base
- **Cuenta técnico válido:** correo y contraseña habilitados en Firebase Authentication.
- **Cuenta inválida:** contraseña errónea o correo no registrado.
- **Señalética registrada en Firestore:** `id: "SIG-0001"`, `codigoQR: "SIG-0001"`, `activa: true` (sin datos personales en el QR)[cite: 1].
- **QR desconocido / inactivo:** código QR con valor `"SIG-9999"` o texto no registrado en `senaleticas`[cite: 1].

## 3. Matriz de casos de prueba mínima

| ID | Escenario | Datos / Precondición | Resultado esperado | Estado | Evidencia real |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **TC-01** | Login con credenciales válidas | Usuario registrado en Firebase Auth. | Acceso a la aplicación y sesión activa[cite: 1]. | Pendiente | *Agregar captura/enlace* |
| **TC-02** | Login con contraseña incorrecta | Correo válido + contraseña errónea. | Mensaje de error comprensible; no se inicia sesión[cite: 1]. | Pendiente | *Agregar captura/enlace* |
| **TC-03** | Abrir pantalla privada sin sesión | Sin usuario autenticado en la app. | Redirección al login o bloqueo de acceso[cite: 1]. | Pendiente | *Agregar captura/enlace* |
| **TC-04** | Consultar señaléticas | Sesión activa; documentos en Firestore. | Listado de documentos reales de Firestore (y estado vacío si no hay registros)[cite: 1]. | Pendiente | *Agregar captura/enlace* |
| **TC-05** | Escanear QR registrado | Cámara autorizada; QR `SIG-0001` activo. | Se resuelve el ID y se abre la ficha del activo correcto