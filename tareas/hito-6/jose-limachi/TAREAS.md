# H6 · Jose Luis Limachi Sarmiento

Pruebas de punta a punta y respaldo de integración.

[Tablero general](../README.md) · [Plan H6](../../../plan/hito-6/README.md) · [Registro de evidencias](../../../docs/evidencia/h6/README.md)

## H6-JLL-01 · Ejecutar E2E del candidato

**Estado** · Pendiente. **Prioridad** · P1. **Corte** · T−2.

- **Resultado.** Alta, activación, auditoría y sesión probadas en el candidato.
- **Dependencia.** CHR-01, EVA-01, DAV-02 y cuentas QA de DAV-01.
- **Primer paso.** Reutilizar la suite existente y preparar fixtures para enlace vencido y permisos diferenciados.
- **Aceptación.** Activación recuperable, visibilidad de Auditoría con permiso, denegación sin permiso y cierre de sesión verificados. Los casos omitidos quedan identificados.
- **Evidencia.** Job Playwright, SHA y resultados de aceptación.

## H6-JLL-02 · Comprobar la evidencia de la integración A/B

**Estado** · Pendiente. **Prioridad** · P1. **Corte** · T−3.

- **Resultado.** Resultado A/B reproducible y cotejado con G1/G5.
- **Dependencia.** DAV-01 y DAV-04.
- **Primer paso.** Preparar el guion de dos sesiones y un único pedido con operaciones no mutantes.
- **Aceptación.** A ve el pedido, B queda fuera del listado y recibe denegación al abrirlo. Evidencia comparte pedidoId, entorno, versiones y estados HTTP.
- **Evidencia.** Resultado sanitizado, referencias de G1 y G5 y revisión técnica de arquitectura con Sergio.
