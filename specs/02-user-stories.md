# 02 - Historias de Usuario: Señal Vial

## HU-01: Inicio y cierre de sesión de técnico (RF-28)
- **Como** técnico de terreno,
- **Quiero** iniciar y cerrar sesión con mi correo y contraseña,
- **Para** acceder de forma segura a mis herramientas de trabajo y proteger las pantallas internas cuando no haya sesión activa.

**Criterios de aceptación (Given / When / Then):**
- **Given** que el técnico está en la pantalla de inicio de sesión con credenciales válidas, **When** ingresa su correo y contraseña y envía el formulario, **Then** el sistema autentica con Firebase Authentication, inicia sesión y navega al menú técnico.
- **Given** que el técnico ingresa una contraseña incorrecta o un correo no válido, **When** intenta iniciar sesión, **Then** el sistema no inicia sesión y muestra un mensaje de error comprensible.
- **Given** que no existe una sesión activa, **When** se intenta acceder a una pantalla protegida, **Then** el sistema bloquea el acceso o redirige a la pantalla de inicio de sesión.

## HU-02: Consultar listado y detalle de señaléticas (RF-29)
- **Como** técnico de terreno,
- **Quiero** consultar el listado de señaléticas y abrir la ficha de detalle de una de ellas,
- **Para** revisar su información y estado actual antes o durante una inspección.

**Criterios de aceptación (Given / When / Then):**
- **Given** que el técnico está autenticado en el listado de señaléticas, **When** se consultan los registros desde Cloud Firestore, **Then** se muestra un indicador de carga y luego la lista de señaléticas (o un estado vacío si no hay datos).
- **Given** que se muestra el listado de señaléticas, **When** el técnico selecciona una señalética, **Then** se abre su ficha de detalle con identificador, descripción, estado actual y acceso a inspecciones anteriores.

## HU-03: Crear señalética desde terreno (RF-30)
- **Como** técnico de terreno,
- **Quiero** registrar una nueva señalética desde un formulario validado,
- **Para** incorporarla al inventario en Cloud Firestore con su identificador único y código QR asociado.

**Criterios de aceptación (Given / When / Then):**
- **Given** que el técnico está en el formulario de creación de señalética, **When** completa los campos obligatorios y un identificador válido (ej. `SIG-0001`) sin datos personales en el QR y guarda, **Then** la señalética se almacena en Cloud Firestore y aparece disponible en el sistema.
- **Given** que el formulario tiene campos obligatorios vacíos o inválidos, **When** el técnico intenta guardar, **Then** el sistema muestra validaciones claras y no envía un registro incompleto.

## HU-04: Escanear código QR de señalética (RF-33 / RF-43)
- **Como** técnico de terreno,
- **Quiero** escanear el código QR de una señalética con la cámara del dispositivo,
- **Para** identificar rápidamente el activo en terreno sin buscarlo manualmente.

**Criterios de aceptación (Given / When / Then):**
- **Given** que el técnico abre el escáner QR con permiso de cámara concedido, **When** la cámara enfoca un QR correspondiente a una señalética registrada, **Then** el sistema resuelve el identificador, evita lecturas repetidas del mismo código y abre la ficha o flujo de inspección de esa señalética.
- **Given** que la cámara lee un QR desconocido o no registrado, **When** se procesa el código, **Then** el sistema informa claramente que el código no existe o no está activo.
- **Given** que el permiso de cámara es denegado, **When** se intenta usar el escáner, **Then** el sistema informa el motivo de forma comprensible y permite reintentar o volver sin bloquearse.

## HU-05: Capturar fotografía y registrar inspección con estado y observación (RF-31, RF-32, RF-34, RF-35, RF-37)
- **Como** técnico de terreno,
- **Quiero** capturar una fotografía real con la cámara, seleccionar el estado de conservación y registrar observaciones y recomendaciones,
- **Para** dejar constancia completa y respaldada en la nube de la inspección realizada.

**Criterios de aceptación (Given / When / Then):**
- **Given** que el técnico está registrando una inspección sobre una señalética, **When** captura una fotografía con la cámara real, **Then** puede ver la vista previa de la imagen antes de confirmar.
- **Given** que el técnico selecciona un estado de conservación (*Bueno*, *Regular* o *Malo*), ingresa la observación técnica (y recomendación si aplica) y envía el formulario, **When** la operación se completa con red disponible, **Then** se sube la fotografía a Firebase Storage, se guarda la inspección vinculada a la señalética y al técnico en Cloud Firestore, se actualiza el estado y se previene el doble envío.
- **Given** que ocurre un fallo de red o carga al guardar, **When** el proceso falla, **Then** el sistema muestra un error comprensible, permite reintentar y no informa éxito falso.

## HU-06: Consultar historial de inspecciones de una señalética (RF-45)
- **Como** técnico de terreno,
- **Quiero** consultar las inspecciones anteriores de una señalética ordenadas de más reciente a más antigua,
- **Para** conocer la evolución de su estado de conservación a lo largo del tiempo.

**Criterios de aceptación (Given / When / Then):**
- **Given** que el técnico accede al historial de una señalética con inspecciones previas, **When** se cargan los registros asociados a su identificador, **Then** se muestran ordenados de forma descendente por fecha/hora (más reciente a más antigua).