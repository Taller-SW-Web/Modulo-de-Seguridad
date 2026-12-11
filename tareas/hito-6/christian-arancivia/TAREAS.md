# H6 · Christian Gabriel Arancivia Salas

Backend de Auditoría y apoyo a la evidencia asíncrona.

[Tablero general](../README.md) · [Plan H6](../../../plan/hito-6/README.md) · [Registro de evidencias](../../../docs/evidencia/h6/README.md)

## H6-CHR-01 · Implementar consulta administrativa de Auditoría

**Estado** · Hecha (Render, 6-dic) · falta respuesta sanitizada. **Prioridad** · P1. **Corte** · Ejemplo T−6 · PR T−3.

- **Implementación.** David Morales implementó el endpoint en backend #112; Christian registra el cierre y la evidencia.
- **Resultado.** Consulta paginada real sobre los registros de auditoría del backend.
- **Dependencia.** SER-01, SPEC-12 y SPEC-13.
- **Primer paso.** Entregar a David un ejemplo conforme al OpenAPI y reutilizar los puertos y persistencia de auditoría.
- **Aceptación.** GET /api/v1/auditoria respeta filtros, paginación, orden descendente y auditoria.ver. Consulta y denegación quedan auditadas según contrato. Devuelve 401 sin sesión y 403 sin permiso.
- **Resultado del ensayo.** El backend desplegado `b2ea489` (merge de #112) sirvió `GET /api/v1/auditoria`. El panel de David consultó con filtro por acción y cuenta; el `403` fue **reportado por David** con una sesión sin permiso. El PR implementa y prueba el registro de consultas y denegaciones, con 69 pruebas locales que cubren `401` sin sesión, `403` sin permiso, filtros, paginación y orden.
- **Evidencia.** Requisito: PR de backend, resultados de pruebas y respuesta sanitizada de la consulta en QA. Disponible: [PR de backend #112](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/pull/112), merge [`b2ea489`](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/commit/b2ea489c8c2836265c75b3f8ce8ed497c485a521) desplegado en Render, 69 pruebas locales y [ensayo de Auditoría en Render](../../../docs/evidencia/h6/README.md#ensayo-de-auditoría-en-render). Pendiente: respuesta sanitizada de `GET /api/v1/auditoria` y del `403` en QA.

## H6-CHR-02 · Verificar persistencia de eventos de seguridad

**Estado** · Pendiente. **Prioridad** · P1. **Corte** · T−3.

- **Resultado.** Asignar un rol y bloquear una cuenta produce registros consultables en Auditoría.
- **Dependencia.** CHR-01 y acceso a QA de DAV-01.
- **Primer paso.** Generar ambos eventos con datos de prueba y cotejar actor, objetivo y resultado.
- **Aceptación.** Se observan ambos eventos en la consulta y se acredita su persistencia. Con una ventana adicional de G1, apoyar el cotejo RabbitMQ.
- **Evidencia.** Ejecución, registro sanitizado y eventoId si corresponde.
