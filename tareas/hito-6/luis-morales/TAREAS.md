# H6 · Luis David Morales Brenis

Dominio: coordinación G1/G5/G4, SPA de Auditoría, integración, despliegue y subida final.

[Tablero general](../README.md) · [Plan H6](../../../plan/hito-6/README.md) · [Registro de evidencias](../../../docs/evidencia/h6/README.md)

## H6-DAV-01 · Desbloquear la semana

**Estado** · En curso. **Prioridad** · P1. **Corte** · T−6.

- **Resultado.** Entorno de ensayo, SHA Live de backend y SPA, cuentas sintéticas y estado de las coordinaciones externas registrados.
- **Dependencia.** Acceso a Render y QA, responsables de G1/G5/G4.
- **Siguiente paso.** Confirmar preparación de las cuentas y operadores del ensayo. Registrar si G4 cuenta con entorno, operador y ventana.
- **Aceptación.** SHA y entorno de ambos servicios registrados. Cierre A/B de G1/G5 y estado de G4 documentados.
- **Evidencia.** [Versiones del ensayo de Auditoría](../../../docs/evidencia/h6/README.md) y [estado de las integraciones](../../../docs/evidencia/h6/INTEGRACION.md).

## H6-DAV-02 · Construir e integrar Auditoría en la SPA

**Estado** · Verificada en Render. **Prioridad** · P1. **Corte** · T−3.

- **Resultado.** Pantalla administrativa con filtros, paginación y detalle, accesible desde administración y desde una cuenta.
- **Dependencia.** CHR-01, SER-01. El desarrollo de UI empieza con el contrato de consulta.
- **Resultado del ensayo.** Asignación de rol, bloqueo y desbloqueo comprobados el 6 de diciembre en Render. David reportó el `403` con la sesión sin permiso. Incorporar el recorrido a la demo final.
- **Aceptación.** Tabla con eventos reales y estados de carga, vacío y error. Permiso aplicado en la navegación y respuesta 403 comprobada desde API. Acceso desde detalle conserva el filtro.
- **Evidencia.** [PR de frontend #33](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/pull/33) y [registro funcional del ensayo](../../../docs/evidencia/h6/README.md).

## H6-DAV-03 · Cerrar la integración POS con Retail

**Estado** · Pendiente. **Prioridad** · P2 → P1 con confirmación. **Corte** · Decisión T−5, 18:00 Lima · prueba T−3.

- **Resultado.** Retail ejecuta búsqueda por documento y alta asistida desde su POS, con datos de prueba persistidos en G7.
- **Dependencia.** Confirmación de G4 antes del corte, SER-01 y soporte de EVA-02.
- **Primer paso.** Acordar operadores, cuentas y entorno con Retail. Cotejar sus llamadas con SPEC-03 y el OpenAPI.
- **Aceptación.** Si G4 confirma, observar búsqueda y alta, registrar UUID y resultado por operación y verificar la denegación sin el permiso correspondiente. Si falta la ventana, registrar la dependencia y avanzar DAV-05.
- **Evidencia.** PRs y registro conjunto G4/G7 del issue #37 con hora, versiones, rutas y HTTP sanitizados.

## H6-DAV-04 · Cerrar Marketplace–Ventas A/B

**Estado** · Cerrada con evidencia de H5. **Prioridad** · P1.

- **Resultado.** El pedido `PED-2026-00092` se cotejó con G1/G5 en H5. A lo vio. El listado de B lo omitió y el detalle devolvió `403`.
- **Evidencia.** Presentar la [ejecución registrada de H5](../../../docs/evidencia/h6/INTEGRACION.md#marketplace-y-ventas-con-identidad-g7) con su fecha y sus versiones.

## H6-DAV-05 · Integrar y desplegar el candidato

**Estado** · En curso. **Prioridad** · P1. **Corte** · T−2.

- **Resultado.** Versión candidata desplegada y lista para ensayo.
- **Dependencia.** PR aprobados, CHR-01, EVA-01, JJC-01 y JLL-01.
- **Siguiente paso.** Cotejar los SHA de Render con el candidato y el último despliegue verificado. Revisar la reemisión en [backend #110](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/pull/110) y el E2E en [backend #111](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/pull/111) antes de congelar el candidato.
- **Aceptación.** SHA Live coinciden con el candidato. Smoke y recorridos críticos pasan en el entorno previsto. Estado de cualquier excepción registrado.
- **Evidencia.** Ejecución de CI, registros de despliegue, smoke y verificación por SHA.

## H6-DAV-06 · Conducir la demo y hacer la subida final

**Estado** · Pendiente. **Prioridad** · P1. **Corte** · T−1 ensayo · T entrega.

- **Resultado.** Sustentación lista con respaldo y entrega final publicada por David.
- **Dependencia.** DAV-04, DAV-05, SER-02 y VAL-02.
- **Primer paso.** Ensayar con el guion H6 y abrir las vistas de respaldo en el orden de exposición.
- **Aceptación.** Ensayo completo, enlaces accesibles y paquete final revisado. David sube los entregables finales.
- **Evidencia.** Guion usado, matriz con evidencias y referencia a la entrega final.
