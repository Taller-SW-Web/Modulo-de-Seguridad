# H6 · Resumen funcional de Seguridad G7

**Responsable:** Valery Gutiérrez (H6-VAL-02). **Estado:** En curso. Base con el último resultado comprobado de cada épica; la columna «Validación H6» se completa sobre la versión candidata.
[Tablero](../../../tareas/hito-6/valery-gutierrez/TAREAS.md#h6-val-02--consolidar-el-resumen-funcional-final) · [Registro H6](README.md)

**Versión candidata:** SHA de backend y SPA por registrar (H6-DAV-01 y H6-DAV-05). Cada fila H6 indica entorno, SHA y hora de Lima.

## Estado por épica

| Épica | Capacidad demostrable | Último resultado comprobado | Límites conocidos | Validación H6 |
|---|---|---|---|---|
| EP-01 · Registro y gestión de usuarios | Alta de personal con activación por enlace; baja y reactivación | H5: [Alta de personal y activación](../h5/FEAT-13.md) · [Baja y reactivación](../h5/FEAT-02.md) | Un enlace vencido no se puede reemitir; se resuelve en H6-EVA-01 | Pendiente: alta recuperable (EVA-01) |
| EP-02 · Autenticación y sesiones | Ingreso, renovación y cierre de sesión; token de acceso cifrado opcional | H5: [Playwright contra Render](../h5/FEAT-12.md) · [Token cifrado](../h5/FEAT-16.md) | Rendimiento del ingreso bajo concurrencia: ver la sección de rendimiento | Pendiente: ingreso y cierre en el candidato |
| EP-03 · Credenciales | Cambio y recuperación de contraseña | H4: [Acceso y recuperación con Marketplace](../h4/FEAT-11.md) | | Pendiente: registrar el recorrido de la defensa |
| EP-04 · Segundo factor | Activación de MFA y casos negativos | H5: [Segundo factor y casos negativos](../h5/FEAT-07.md) | | Pendiente: MFA del administrador en el ensayo |
| EP-05 · Roles y permisos | Roles, clientes técnicos con scopes, tokens de servicio y consulta de identidad | H5: [Clientes técnicos y scopes](../h5/FEAT-14.md) · [Tokens de servicio](../h5/FEAT-05-06.md) | | Pendiente: asignación de rol y su rastro en Auditoría |
| EP-06 · Auditoría | Consulta administrativa paginada con filtros y detalle; actividad propia | Contrato: [SPEC-13](../../../specs/funcionales/SPEC-13-consulta-auditoria.md). Actividad propia en la SPA: EP-08-T008 (docs PR #120, en revisión) | Exportación CSV/JSON fuera de H6. Panel en revisión (frontend PR #33) | Pendiente: panel en el candidato (DAV-02, CHR-01) |
| EP-07 · Bloqueo y desbloqueo | Bloqueo manual, rechazo del ingreso y revocación de la renovación | H5: [Bloqueo y revocación](../h5/FEAT-08.md) | El token de acceso ya emitido sigue vigente hasta expirar | Pendiente: bloqueo de la cuenta de prueba y su evento |
| EP-08 · Atributos de perfil | Edición propia de nombre y celular, direcciones, cambio de correo y edición administrativa | H5: [Direcciones, correo y edición admin](../h5/FEAT-04.md) · H3: perfil propio desplegado, EP-08-T008 (docs PR #120, en revisión) | | Pendiente: versión de la SPA usada en la defensa |

## Integración entre módulos

| Recorrido | Último resultado comprobado | Validación H6 |
|---|---|---|
| Marketplace y Ventas con identidad G7 (cuentas A/B) | H5: [FEAT-20](../h5/FEAT-20.md), pedido PED-2026-00092: A lo ve; B obtiene listado sin el pedido y 403 en el detalle | Pendiente: [prueba conjunta H6](INTEGRACION.md) |
| Chatbot | H5: FEAT-20, pedido PED-2026-00091: B obtiene listado sin el pedido y 404 en el detalle | Antecedente H5 |
| Retail por API | H5: FEAT-20, pedido PED-2026-00081: B no lo ve en su listado | Búsqueda por documento y alta asistida del POS según la decisión de T−5 (DAV-03) |

## Rendimiento (H5, respaldo)

Herramienta: script propio en Python ([`carga_h5.py`](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/blob/develop/docs/evidencia/carga/carga_h5.py)) contra `g7-auth-service.onrender.com`. Fuente: [informe FEAT-17](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/blob/develop/docs/evidencia/h5/FEAT-17.md).

| Escenario | Concurrencia | Muestras | p95 | Objetivo p95 | Lectura |
|---|---|---|---|---|---|
| Login | 1 | 5 | 1 666 ms (p50 581) | < 800 ms | No cumple por un valor aislado |
| Renovación | 1 | 5 | 239 ms | < 300 ms | Cumple |
| Login | 5 | 5 | 5 661 ms | < 800 ms | No cumple |
| Renovación | 5 | 5 | 1 408 ms | < 300 ms | No cumple |
| Login y renovación | 10 | 56 de 100 | — | — | Tramo interrumpido por 502, 503 y un 429 de origen sin confirmar |
| Emisión de token de servicio | 1 y 5 | 3 y 15 | 245 ms y 387 ms | Sin umbral | Medido el 28-nov (Backend PR #108, en revisión) |
| Introspección | 1 y 5 | 3 y 15 | 471 ms y 432 ms | < 200 ms | p95 observado por encima de 200 ms; ronda corta (Backend PR #108) |
| Todos | 25 y 50 | — | — | Umbrales definidos a 50 | **Pendiente de medir** |

Comentario de la sustentación H5: para la entrega final se pidió una herramienta dedicada de rendimiento, con más estadísticas, además del script.

## Por completar antes de T−1

- SHA y entorno del candidato en cada fila H6.
- Resultado de Auditoría, alta recuperable, integración H6, seguridad (CI y análisis dinámico, H6-JJC) y observabilidad (H6-SER-02).
- Enlaces probados para abrir en la defensa.
