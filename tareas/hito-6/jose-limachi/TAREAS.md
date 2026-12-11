# H6 · Jose Luis Limachi Sarmiento

Pruebas de punta a punta y respaldo de integración.

[Tablero general](../README.md) · [Plan H6](../../../plan/hito-6/README.md) · [Registro de evidencias](../../../docs/evidencia/h6/README.md)

## H6-JLL-01 · Ejecutar E2E del candidato

**Estado** · Fusionada. **Prioridad** · P1. **Corte** · T−2.

- **PR.** Fusionados: [frontend #34](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/pull/34) (specs y fixtures E2E, 8-dic), [backend #111](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/pull/111) (`ref:` del checkout del job aislado, 8-dic, aprobado por David (LuisBrenis3011)) y [docs #135](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/pull/135) (tablero y evidencia, 10-dic, aprobado por Sergio).
- **Resultado.** Alta, activación, auditoría y sesión probadas en el candidato.
- **Dependencia.** Resueltas: CHR-01 ([backend #112](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/pull/112), `GET /api/v1/auditoria`, fusionado el 6-dic), DAV-02 ([frontend #33](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/pull/33), panel de Auditoría, fusionado el 6-dic) y EVA-01 ([backend #110](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/pull/110), reemisión del enlace, fusionado el 7-dic con su propia evidencia). Queda DAV-01 (cuentas QA).
- **Primer paso.** Reutilizar la suite existente y preparar fixtures para enlace vencido y permisos diferenciados.
- **Aceptación.** Activación recuperable, visibilidad de Auditoría con permiso, denegación sin permiso y cierre de sesión verificados. Los casos omitidos quedan identificados.
- **Evidencia.** Job Playwright, SHA y resultados de aceptación. [Run 47751098213](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/actions/runs/47751098213) (06-dic-2026 23:44 de Lima, backend `d2599e9`, frontend `b54f4b4`): **11 ✓ / 0 omitidos / 0 fallidos** — cierre de sesión ✓, enlace vencido `410` ✓, Auditoría con permiso (consulta `200`) ✓ y denegación para CLIENTE y VENDEDOR ✓. La reemisión se valida por separado con el PR #110 (EVA-01).

## H6-JLL-02 · Comprobar la evidencia de la integración A/B

**Estado** · En curso. **Prioridad** · P1. **Corte** · T−3.

- **Resultado.** Resultado A/B reproducible y cotejado con G1/G5.
- **Dependencia.** DAV-04 (cerrada con la evidencia de H5) y DAV-01 (entorno, SHA y cuentas, en curso: falta la clave de las cuentas A/B por canal privado y el pedidoId vigente acordado con G5).
- **Primer paso (hecho, 10-dic).** Guion [JLL-02-ab-pedido.ps1](../../../docs/evidencia/h6/guiones/JLL-02-ab-pedido.ps1): dos sesiones (A titular, B segunda cuenta) sobre un único pedido y solo operaciones no mutantes (GET de listado y detalle). Cubre Ventas `GET /pedidos/me` + `GET /pedidos/{id}` (contrato §1.4b/§1.3) y el BFF de G1 `GET /orders/me` + `GET /orders/{id}`, sin imprimir credenciales. Smoke del 10-dic: G7 discovery `200`, G5 gateway y servicio `401`, G1 BFF `401`.
- **Aceptación.** A ve el pedido, B queda fuera del listado y recibe denegación al abrirlo. Evidencia comparte pedidoId, entorno, versiones y estados HTTP.
- **Al ejecutar (nota de Sergio en el PR #147).** Registrar en `INTEGRACION.md` los SHA desplegados de G1 y de G5 junto con los estados HTTP, además del `pedidoId` y el entorno.
- **Evidencia.** Resultado sanitizado, referencias de G1 y G5 y revisión técnica de arquitectura con Sergio.
