# H6 · Christian Gabriel Arancivia Salas

Backend de Auditoría y apoyo a la evidencia asíncrona.

[Tablero general](../README.md) · [Plan H6](../../../plan/hito-6/README.md) · [Registro de evidencias](../../../docs/evidencia/h6/README.md)

## H6-CHR-01 · Implementar consulta administrativa de Auditoría

**Estado** · Pendiente. **Prioridad** · P1. **Corte** · Ejemplo T−6 · PR T−3.

- **Resultado.** Consulta paginada real sobre los registros de auditoría del backend.
- **Dependencia.** SER-01, SPEC-12 y SPEC-13.
- **Primer paso.** Entregar a David un ejemplo conforme al OpenAPI y reutilizar los puertos y persistencia de auditoría.
- **Aceptación.** GET /api/v1/auditoria respeta filtros, paginación, orden descendente y auditoria.ver. Consulta y denegación quedan auditadas según contrato. Devuelve 401 sin sesión y 403 sin permiso.
- **Evidencia.** PR de backend, resultados de pruebas y respuesta sanitizada de la consulta en QA.

## H6-CHR-02 · Verificar persistencia de eventos de seguridad

**Estado** · Pendiente. **Prioridad** · P1. **Corte** · T−3.

- **Resultado.** Asignar un rol y bloquear una cuenta produce registros consultables en Auditoría.
- **Dependencia.** CHR-01 y acceso a QA de DAV-01.
- **Primer paso.** Generar ambos eventos con datos de prueba y cotejar actor, objetivo y resultado.
- **Aceptación.** Se observan ambos eventos en la consulta y se acredita su persistencia. Con una ventana adicional de G1, apoyar el cotejo RabbitMQ.
- **Evidencia.** Ejecución, registro sanitizado y eventoId si corresponde.
