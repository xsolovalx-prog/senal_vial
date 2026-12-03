# 07 - Matriz de Trazabilidad: Señal Vial

| RF | Historia de Usuario | Especificación SDD | Tarea / Módulo | Commit(s) | Caso(s) de Prueba | Evidencia |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **RF-28** (Autenticar técnicos) | HU-01 | `01-requirements`, `03-architecture`, `05-ui-spec` | `features/auth`, rutas protegidas | *Registrar hash/mensaje* | TC-01, TC-02, TC-03 | *Captura / Ficha Hito 2* |
| **RF-29** (Consultar señaléticas) | HU-02 | `01-requirements`, `04-data-model`, `05-ui-spec` | `features/senaleticas` (listado y ficha) | *Registrar hash/mensaje* | TC-04 | *Captura / Ficha Hito 2-3* |
| **RF-30** (Crear señalética desde terreno) | HU-03 | `01-requirements`, `04-data-model`, `05-ui-spec` | `features/senaleticas` (formulario creación) | *Registrar hash/mensaje* | TC-04 | *Captura / Ficha Hito 3* |
| **RF-31 / RF-32** (Capturar y asociar fotos) | HU-05 | `01-requirements`, `03-architecture`, `04-data-model` | `features/inspecciones`, `data/storage_service` | *Registrar hash/mensaje* | TC-07, TC-08, TC-09 | *Captura / Video Hito 3* |
| **RF-33 / RF-43** (Escanear QR) | HU-04 | `01-requirements`, `03-architecture`, `05-ui-spec` | `features/qr_scanner` | *Registrar hash/mensaje* | TC-05, TC-06, TC-07 | *Captura / Video Hito 3* |
| **RF-34** (Registrar inspecciones) | HU-05 | `01-requirements`, `04-data-model`, `05-ui-spec` | `features/inspecciones`, `data/inspecciones_repo` | *Registrar hash/mensaje* | TC-09, TC-11 | *Documento Firestore / Hito 3* |
| **RF-35** (Actualizar conservación) | HU-05 | `01-requirements`, `04-data-model`, `05-ui-spec` | Selector controlado (`Bueno`/`Regular`/`Malo`) | *Registrar hash/mensaje* | TC-09 | *Captura / Firestore Hito 3* |
| **RF-37** (Registrar observaciones) | HU-05 | `01-requirements`, `04-data-model`, `05-ui-spec` | Formulario observación y recomendación | *Registrar hash/mensaje* | TC-09 | *Captura / Firestore Hito 3* |
| **RF-45** (Consultar historial) | HU-06 | `01-requirements`, `04-data-model`, `05-ui-spec` | Historial ordenado descendente por `fechaHora` | *Registrar hash/mensaje* | TC-10 | *Captura / Ficha Hito 4* |