# H6 · Jose Luis Limachi Sarmiento

Pruebas de punta a punta y respaldo de integración.

[Tablero general](../README.md) · [Plan H6](../../../plan/hito-6/README.md) · [Registro de evidencias](../../../docs/evidencia/h6/README.md)

## H6-JLL-01 · Ejecutar E2E del candidato

**Estado** · En PR. **Prioridad** · P1. **Corte** · T−2.

- **PR.** [frontend #34](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/pull/34) (specs y fixtures E2E) y [backend #111](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/pull/111) (`ref:` del checkout del job aislado).
- **Resultado.** Alta, activación, auditoría y sesión probadas en el candidato.
- **Dependencia.** CHR-01 (Christian, `GET /api/v1/auditoria` sin issue ni PR), EVA-01 (PR #110 del backend), DAV-02 (PR #33 del frontend) y cuentas QA de DAV-01.
- **Primer paso.** Reutilizar la suite existente y preparar fixtures para enlace vencido y permisos diferenciados.
- **Aceptación.** Activación recuperable, visibilidad de Auditoría con permiso, denegación sin permiso y cierre de sesión verificados. Los casos omitidos quedan identificados.
- **Evidencia.** Job Playwright, SHA y resultados de aceptación. [Run 47613372765](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/actions/runs/47613372765) (06-dic-2026, backend `15b77aa`, frontend `b0e03ef`): **8 ✓ / 3 omitidos / 0 fallidos** — cierre de sesión ✓ y enlace vencido `410 ENLACE_EXPIRADO` ✓; omitidos por DAV-02 + CHR-01 los tres de Auditoría. Faltan activación recuperable (EVA-01) y visibilidad/denegación con permiso.

## H6-JLL-02 · Comprobar la evidencia de la integración A/B

**Estado** · Pendiente. **Prioridad** · P1. **Corte** · T−3.

- **Resultado.** Resultado A/B reproducible y cotejado con G1/G5.
- **Dependencia.** DAV-01 y DAV-04.
- **Primer paso.** Preparar el guion de dos sesiones y un único pedido con operaciones no mutantes.
- **Aceptación.** A ve el pedido, B queda fuera del listado y recibe denegación al abrirlo. Evidencia comparte pedidoId, entorno, versiones y estados HTTP.
- **Evidencia.** Resultado sanitizado, referencias de G1 y G5 y revisión técnica de arquitectura con Sergio.
