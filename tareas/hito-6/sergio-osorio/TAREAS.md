# H6 · Sergio Alejandro Osorio Montenegro

Segundo responsable y dueño del contrato.

[Tablero general](../README.md) · [Plan H6](../../../plan/hito-6/README.md) · [Registro de evidencias](../../../docs/evidencia/h6/README.md)

## H6-SER-01 · Cerrar decisiones de contrato

**Estado** · En PR (10-dic). **Prioridad** · P1. **Corte** · T−6.

- **Resultado.** Consulta, reemisión y operaciones POS alineadas con las fuentes vigentes.
- **Dependencia.** Specs y PR #127, con revisión de Christian y Eva.
- **Primer paso.** Cotejar el OpenAPI para Auditoría y Retail y resolver la decisión de reemisión.
- **Aceptación.** Decisiones registradas. Si cambia el contrato, Sergio lo publica antes de implementar lo afectado.
- **Evidencia.** Decisión y diffs o PR de contrato aplicables.
- **Avance.**
  - Reemisión: decisión del PO del 28-nov ([#127](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/pull/127)), implementada en el [backend #110](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/pull/110). El contrato v1 y v2 la describe en [#130](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/pull/130): solo cuentas de personal, con `POST /api/v2/usuarios` y `usuario.crear`.
  - Auditoría: el catálogo de SPEC-12 incluye `MODULO_CONSULTO_DIRECCIONES` ([#136](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/pull/136), fusionado). El contrato de `GET /auditoria` se alineó con el [backend #112](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/pull/112) en [#149](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/pull/149): `400` y `503` declarados; la exportación queda como no implementada en H6.
  - Retail: grants de pickup confirmados en la matriz ([#95](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/pull/95)) y en el SQL de concesiones ([backend #96](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/pull/96)).
  - Marketplace: `promociones:leer` aprobada y concedida ([#142](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/pull/142), [#143](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/pull/143)).

## H6-SER-02 · Verificar correlación y alerta

**Estado** · En PR (10-dic). **Prioridad** · P1. **Corte** · T−2.

- **Resultado.** Una alerta en Azure Monitor que detecte un fallo visible para el usuario en QA, por ejemplo, que el servicio impida iniciar sesión. Una petición del flujo queda correlacionada entre respuesta y logs.
- **Dependencia.** Backend #94 para la correlación, acceso a Azure Monitor y entorno de QA acordado.
- **Primer paso.** Cotejar el PR, validar una señal disponible para el flujo en QA y registrar métrica, umbral, ventana de evaluación, severidad y destinatario del grupo de acción.
- **Aceptación.** Un fallo controlado se refleja en el gráfico y dispara la regla. El destinatario recibe un aviso con el flujo afectado y qué revisar. Se muestra el mismo `X-Request-Id` en respuesta y logs y se comprueba que el flujo vuelve a funcionar.
- **Evidencia.** Entorno, SHA del candidato y hora de Lima. Capturas sanitizadas del gráfico, la regla, el aviso, la petición correlacionada y el resultado de recuperación.
- **Avance.**
  - Alerta `g7-apim-rechazos` disparada y resuelta sola dos veces, ambas documentadas en `OBSERVABILIDAD.md` ([#141](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/pull/141)):
    - 6-dic, 18:27 a 18:34 (Lima): gráfico, resumen e historial capturados.
    - 9-dic, 12:55 a 13:02 (Lima), ya con el texto ampliado del aviso: historial de Alerts Management y métrica.
  - Correlación: el [backend #94](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/pull/94) se fusionó y desplegó el 9-dic; la respuesta devuelve el `X-Request-Id` enviado.
  - Falta: captura del correo del 9-dic con el destinatario oculto, para confirmar que trae el texto ampliado, y la línea del log de Render con el mismo `X-Request-Id`.

## H6-SER-03 · Actualizar la arquitectura final

**Estado** · En curso (10-dic). **Prioridad** · P1. **Corte** · T−2.

- **Resultado.** Diagrama de despliegue y diagrama de integración del candidato.
- **Dependencia.** DAV-01 y revisión técnica de Jose Luis.
- **Primer paso.** Partir de los diagramas de arquitectura del repositorio y cotejar flujos y entornos reales.
- **Aceptación.** SPA, backend, PostgreSQL, correo, APIM, RabbitMQ y consumidores identificados. Render y QA rotulados de acuerdo con cada evidencia.
- **Evidencia.** Diagramas versionados y revisados.
- **Avance.**
  - Diagramas de despliegue e integración del candidato en el repositorio ([#131](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/pull/131), fusionado el 7-dic).
  - Pedido del profesor (9-dic): la versión final va en IcePanel. Como la cuenta de Sergio solo tenía lectura en el landscape del equipo, el 10-dic armó uno propio en el plan gratis: C1 de contexto, C2 de contenedores, C3 de componentes de auth-service y dos flujos (petición por la pasarela y alerta de 401). [Enlace de solo lectura](https://s.icepanel.io/Ovr60mcrF1EvGl/ZhE3). Falta acordar con David si este es el oficial.
  - La pasarela con CORS y 300/min quedó desplegada el 9-dic ([backend #109](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/pull/109)).

## H6-SER-04 · Revisar cambios y respaldar la entrega

**Estado** · En curso (10-dic). **Prioridad** · P1. **Corte** · Durante la semana.

- **Resultado.** PR de David revisados, rúbrica confirmada y respaldo operativo.
- **Dependencia.** David, autores de PR y redacción oficial del profesor.
- **Primer paso.** Acordar las revisiones de Auditoría, permisos e interoperabilidad y cotejar los rótulos truncados.
- **Aceptación.** Hallazgos bloqueantes resueltos o escalados. Decisiones y evidencias de revisión conservadas.
- **Evidencia.** Revisiones de PR y matriz de rúbrica actualizada.
- **Revisiones H6 (3 al 10-dic).**

  | Repositorio | PR | Autor | Resultado |
  |---|---|---|---|
  | Backend | [#112](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/pull/112) Consulta de Auditoría | David | Aprobado, fusionado |
  | Frontend | [#33](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/pull/33) Panel de Auditoría | David | Aprobado, fusionado |
  | Frontend | [#34](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/pull/34) E2E del candidato | Jose Luis | Aprobado, fusionado |
  | Frontend | [#35](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/pull/35) E2E de Auditoría en Render | David | Aprobado, fusionado |
  | Docs | [#133](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/pull/133), [#134](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/pull/134) VAL-01 y VAL-02 | Valery | Aprobado y cambios pedidos; fusionados |
  | Docs | [#135](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/pull/135) Tablero de JLL-01 | Jose Luis | Aprobado, fusionado |
  | Docs | [#137](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/pull/137) Reemisión en SPEC-03 | Eva | Aprobado, fusionado |
  | Docs | [#145](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/pull/145) Evidencia de EVA-02 | Eva | Aprobado |
  | Docs | [#140](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/pull/140) Ventana de Render con G1 | Christian | Cambios pedidos (vhost y host) |
  | Docs y backend | [#143](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/pull/143), [backend #114](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/pull/114), [backend #113](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/pull/113) | Christian | Aprobados |

