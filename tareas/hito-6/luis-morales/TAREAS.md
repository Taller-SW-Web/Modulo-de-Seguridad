# H6 · Luis David Morales Brenis

Dominio: coordinación G1/G5/G4, SPA de Auditoría, integración, despliegue y subida final.

[Tablero general](../README.md) · [Plan H6](../../../plan/hito-6/README.md) · [Registro de evidencias](../../../docs/evidencia/h6/README.md)

## H6-DAV-01 · Desbloquear la semana

**Estado** · En curso. **Prioridad** · P1. **Corte** · T−6.

- **Resultado.** Entorno QA, SHA Live de backend y SPA, cuentas sintéticas y ventanas externas disponibles.
- **Dependencia.** Acceso a Render y QA, responsables de G1/G5/G4.
- **Primer paso.** Consultar los SHA del despliegue activo. Preparar registros para las cuentas A/B y acordar operadores y ventanas con cada equipo.
- **Aceptación.** SHA y entorno de ambos servicios registrados. G1/G5 confirma pedido y ventana. Estado de G4 anotado con el siguiente paso.
- **Evidencia.** [Ficha de coordinación G1/G5](../../../docs/evidencia/h6/INTEGRACION.md) con el pedido candidato y referencias de CI. Pendientes los SHA activos, la confirmación de operadores y la ventana.

## H6-DAV-02 · Construir e integrar Auditoría en la SPA

**Estado** · Pendiente. **Prioridad** · P1. **Corte** · T−3.

- **Resultado.** Pantalla administrativa con filtros, paginación y detalle, accesible desde administración y desde una cuenta.
- **Dependencia.** CHR-01, SER-01. El desarrollo de UI empieza con el contrato de consulta.
- **Primer paso.** Leer FRONT-14 y reutilizar la navegación, componentes y cliente HTTP de administración. Conectar el filtro desde la cuenta seleccionada.
- **Aceptación.** Tabla con eventos reales y estados de carga, vacío y error. Permiso aplicado en la navegación y respuesta 403 comprobada desde API. Acceso desde detalle conserva el filtro.
- **Evidencia.** PR de frontend, pruebas y captura del recorrido en QA con actor, acción y resultado.

## H6-DAV-03 · Cerrar la integración POS con Retail

**Estado** · Pendiente. **Prioridad** · P2 → P1 con confirmación. **Corte** · Decisión T−5, 18:00 Lima · prueba T−3.

- **Resultado.** Retail ejecuta búsqueda por documento y alta asistida desde su POS, con datos de prueba persistidos en G7.
- **Dependencia.** Confirmación de G4 antes del corte, SER-01 y soporte de EVA-02.
- **Primer paso.** Acordar operadores, cuentas y entorno con Retail. Cotejar sus llamadas con SPEC-03 y el OpenAPI.
- **Aceptación.** Si G4 confirma, observar búsqueda y alta, registrar UUID y resultado por operación y verificar la denegación sin el permiso correspondiente. Si falta la ventana, registrar la dependencia y seguir DAV-04.
- **Evidencia.** PRs y registro conjunto G4/G7 del issue #37 con hora, versiones, rutas y HTTP sanitizados.

## H6-DAV-04 · Ejecutar Marketplace–Ventas A/B

**Estado** · Pendiente. **Prioridad** · P1. **Corte** · T−3.

- **Resultado.** Recorrido conjunto repetible sobre un pedido existente con identidad G7.
- **Dependencia.** DAV-01, JLL-02 y disponibilidad de G1/G5.
- **Primer paso.** Acordar pedido existente y preparar dos sesiones de prueba operadas por sus titulares autorizados.
- **Aceptación.** A ve el pedido. El listado de B lo omite y el detalle le deniega el acceso. Ventas y Marketplace reportan el mismo pedidoId y se confirma el entorno.
- **Evidencia.** Grabación o capturas de la ejecución, rutas, HTTP, versiones y confirmación de G5.

## H6-DAV-05 · Integrar y desplegar el candidato

**Estado** · Pendiente. **Prioridad** · P1. **Corte** · T−2.

- **Resultado.** Versión candidata desplegada y lista para ensayo.
- **Dependencia.** PR aprobados, CHR-01, EVA-01, JJC-01 y JLL-01.
- **Primer paso.** Recopilar SHA y PR, comprobar rama de despliegue y dejar lista la referencia anterior.
- **Aceptación.** SHA Live coinciden con el candidato. Smoke y recorridos críticos pasan en el entorno previsto. Estado de cualquier excepción registrado.
- **Evidencia.** Ejecución de CI, registros de despliegue, smoke y verificación por SHA.

## H6-DAV-06 · Conducir la demo y hacer la subida final

**Estado** · Pendiente. **Prioridad** · P1. **Corte** · T−1 ensayo · T entrega.

- **Resultado.** Sustentación lista con respaldo y entrega final publicada por David.
- **Dependencia.** DAV-04, DAV-05, SER-02 y VAL-02.
- **Primer paso.** Ensayar con el guion H6 y abrir las vistas de respaldo en el orden de exposición.
- **Aceptación.** Ensayo completo, enlaces accesibles y paquete final revisado. David sube los entregables finales.
- **Evidencia.** Guion usado, matriz con evidencias y referencia a la entrega final.
