# H6 · Sergio Alejandro Osorio Montenegro

Segundo responsable y dueño del contrato.

[Tablero general](../README.md) · [Plan H6](../../../plan/hito-6/README.md) · [Registro de evidencias](../../../docs/evidencia/h6/README.md)

## H6-SER-01 · Cerrar decisiones de contrato

**Estado** · Pendiente. **Prioridad** · P1. **Corte** · T−6.

- **Resultado.** Consulta, reemisión y operaciones POS alineadas con las fuentes vigentes.
- **Dependencia.** Specs y PR #127, con revisión de Christian y Eva.
- **Primer paso.** Cotejar el OpenAPI para Auditoría y Retail y resolver la decisión de reemisión.
- **Aceptación.** Decisiones registradas. Si cambia el contrato, Sergio lo publica antes de implementar lo afectado.
- **Evidencia.** Decisión y diffs o PR de contrato aplicables.

## H6-SER-02 · Verificar correlación y alerta

**Estado** · Pendiente. **Prioridad** · P1. **Corte** · T−2.

- **Resultado.** Una petición correlacionada y una alerta controlada con notificación al equipo.
- **Dependencia.** Backend #94, acceso a Azure y entorno de prueba acordado.
- **Primer paso.** Cotejar el estado del PR y abrir Azure Monitor para validar métrica, condición y grupo de acción.
- **Aceptación.** Mismo X-Request-Id visible en respuesta y logs. Regla disparada de manera controlada, notificación recibida y recuperación observada.
- **Evidencia.** Trazas sanitizadas, capturas de regla/alerta y notificación sin datos personales.

## H6-SER-03 · Actualizar la arquitectura final

**Estado** · Pendiente. **Prioridad** · P1. **Corte** · T−2.

- **Resultado.** Diagrama de despliegue y diagrama de integración del candidato.
- **Dependencia.** DAV-01 y revisión técnica de Jose Luis.
- **Primer paso.** Partir de los diagramas de arquitectura del repositorio y cotejar flujos y entornos reales.
- **Aceptación.** SPA, backend, PostgreSQL, correo, APIM, RabbitMQ y consumidores identificados. Render y QA rotulados de acuerdo con cada evidencia.
- **Evidencia.** Diagramas versionados y revisados.

## H6-SER-04 · Revisar cambios y respaldar la entrega

**Estado** · Pendiente. **Prioridad** · P1. **Corte** · Durante la semana.

- **Resultado.** PR de David revisados, rúbrica confirmada y respaldo operativo.
- **Dependencia.** David, autores de PR y redacción oficial del profesor.
- **Primer paso.** Acordar las revisiones de Auditoría, permisos e interoperabilidad y cotejar los rótulos truncados.
- **Aceptación.** Hallazgos bloqueantes resueltos o escalados. Decisiones y evidencias de revisión conservadas.
- **Evidencia.** Revisiones de PR y matriz de rúbrica actualizada.
