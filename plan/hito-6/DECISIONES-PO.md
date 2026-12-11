# H6 · Decisiones del PO y cortes de alcance

Sergio mantiene el OpenAPI. La columna de estado distingue el alcance del plan de las decisiones que requieren comprobarse en una rama o entorno.

| Decisión | Resolución para el H6 | Estado y corte |
|---|---|---|
| Consulta administrativa | Usar el `GET /api/v1/auditoria` publicado. Filtros, paginación y orden del contrato. Permiso `auditoria.ver` y registro de la consulta y de la denegación según contrato. | P1. Sergio y Christian revisan el contrato antes de T−6. |
| Exportación | Aplazada. Resolver la diferencia de filtros de consulta/exportación de H-08 en una entrega posterior. | Alcance del plan. |
| Reemisión de enlace | Reusar la cuenta pendiente sin términos aceptados, invalidar el enlace anterior y preservar la respuesta de duplicado para una cuenta activa. Cerrar la decisión del [PR #127](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/pull/127) y comprobar compatibilidad con el contrato vigente. | Validación de Sergio antes de T−6. |
| Retail POS | Usar las operaciones de SPEC-03 con permisos humanos `cliente.buscar` y `cliente.registrar`. Si G4 confirma entorno, operador y ventana antes del corte, el flujo pasa a P1. | Decisión de David a T−5, 18:00 Lima. [Issue #37](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/issues/37) |
| Roles | Demostrar asignación y revocación con el catálogo cerrado de SPEC-11. | Alcance del plan. |
| Integración | G1/G5 como caso principal, sobre un pedido de prueba existente. Cualquier resultado adicional se presenta con su entorno y evidencia propia. | David cerró el A/B con la prueba de H5 y presentará esa ejecución. [Registro de integración](../../docs/evidencia/h6/INTEGRACION.md) |
| Rúbrica y fecha | Validar con el profesor la redacción completa de seguridad y GitHub, el entorno admitido para la prueba real y la fecha oficial. | David y Sergio en el primer corte. |
