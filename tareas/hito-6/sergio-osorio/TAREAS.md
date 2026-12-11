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

- **Resultado.** Una alerta en Azure Monitor que detecte un fallo visible para el usuario en QA, por ejemplo, que el servicio impida iniciar sesión. Una petición del flujo queda correlacionada entre respuesta y logs.
- **Dependencia.** Backend #94 para la correlación, acceso a Azure Monitor y entorno de QA acordado.
- **Primer paso.** Cotejar el PR, validar una señal disponible para el flujo en QA y registrar métrica, umbral, ventana de evaluación, severidad y destinatario del grupo de acción.
- **Aceptación.** Un fallo controlado se refleja en el gráfico y dispara la regla. El destinatario recibe un aviso con el flujo afectado y qué revisar. Se muestra el mismo `X-Request-Id` en respuesta y logs y se comprueba que el flujo vuelve a funcionar.
- **Evidencia.** Entorno, SHA del candidato y hora de Lima. Capturas sanitizadas del gráfico, la regla, el aviso, la petición correlacionada y el resultado de recuperación.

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
