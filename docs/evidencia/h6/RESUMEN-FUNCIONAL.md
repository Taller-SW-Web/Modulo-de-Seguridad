# H6 · Resumen funcional de Seguridad G7

**Responsable:** Valery Gutiérrez (H6-VAL-02). **Estado:** Completado para la defensa (T−1). Cada épica conserva la versión de su evidencia original; la columna «Validación H6» indica qué se comprobó en H6, qué está disponible en el candidato y con qué evidencia.
[Tablero](../../../tareas/hito-6/valery-gutierrez/TAREAS.md#h6-val-02--consolidar-el-resumen-funcional-final) · [Registro H6](README.md)

**Versión del ensayo en Render (6-dic):** [frontend `91522f3`](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/commit/91522f34504974e8e7910de17c0faaccb8b4bab1) y [backend `b2ea489`](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/commit/b2ea489c8c2836265c75b3f8ce8ed497c485a521), según el [registro H6](README.md#ensayo-de-auditoría-en-render).

**Candidato final para la defensa (H6-DAV-05, 11-dic):** [frontend `e7947a8`](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/commit/e7947a8017edaa9b2f07b38830069a115b02ed01) y [backend `699e607`](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/commit/699e607ac38655d6b99e8d0bc543465d1d42af46), desplegados en Render según David. Las evidencias anteriores mantienen las versiones con las que se obtuvieron.

## Estado por épica

| Épica | Capacidad demostrable | Último resultado comprobado | Límites conocidos | Validación H6 |
|---|---|---|---|---|
| EP-01 · Registro y gestión de usuarios | Alta de personal con activación por enlace; baja y reactivación | H5: [Alta de personal y activación](../h5/FEAT-13.md) · [Baja y reactivación](../h5/FEAT-02.md) | | Reemisión fusionada ([backend #110](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/pull/110)) y [ensayada en Render](README.md#reemisión-del-enlace-de-personal): mismo UUID, el enlace anterior queda «ya usado» y el nuevo activa la cuenta. El enlace vencido está cubierto en CI. La SPA ya indica cómo pedir un enlace nuevo ([frontend #36](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/pull/36)), verificado en [VAL-01](VAL-01-UX.md#recorrido-1--activación-de-cuenta-activar-cuenta) |
| EP-02 · Autenticación y sesiones | Ingreso, renovación y cierre de sesión; token de acceso cifrado opcional | H5: [Playwright contra Render](../h5/FEAT-12.md) · [Token cifrado](../h5/FEAT-16.md) | Rendimiento del ingreso bajo concurrencia: ver la sección de rendimiento | Disponible en el candidato (backend `699e607`); la evidencia vigente es la de H5 |
| EP-03 · Credenciales | Cambio y recuperación de contraseña | H4: [Acceso y recuperación con Marketplace](../h4/FEAT-11.md) | | Fuera del recorrido de la defensa; vigente el resultado H4 |
| EP-04 · Segundo factor | Activación de MFA y casos negativos | H5: [Segundo factor y casos negativos](../h5/FEAT-07.md) | | Disponible en el candidato (backend `699e607`); la evidencia vigente es la de H5. El MFA del administrador no tiene evidencia propia de H6 |
| EP-05 · Roles y permisos | Roles, clientes técnicos con scopes, tokens de servicio y consulta de identidad | H5: [Clientes técnicos y scopes](../h5/FEAT-14.md) · [Tokens de servicio](../h5/FEAT-05-06.md) | | Asignación del rol `VENDEDOR` visible en Auditoría como `ROL_ASIGNADO` (6-dic, 22:27) en el [ensayo en Render](README.md#ensayo-de-auditoría-en-render) |
| EP-06 · Auditoría | Consulta administrativa paginada con filtros y detalle; actividad propia | Panel ([frontend #33](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/pull/33)) y consulta ([backend #112](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/pull/112)) fusionados el 6-dic. Contrato: [SPEC-13](../../../specs/funcionales/SPEC-13-consulta-auditoria.md) | Exportación CSV/JSON fuera de H6 | [Ensayo en Render](README.md#ensayo-de-auditoría-en-render): acceso desde la cuenta, filtro por acción y eventos registrados; `403` de la API sin el permiso, reportado por David |
| EP-07 · Bloqueo y desbloqueo | Bloqueo manual, rechazo del ingreso y revocación de la renovación | H5: [Bloqueo y revocación](../h5/FEAT-08.md) | El token de acceso ya emitido sigue vigente hasta expirar | Bloqueo (18:27) y desbloqueo (18:30) del 6-dic visibles en Auditoría en el [ensayo en Render](README.md#ensayo-de-auditoría-en-render) |
| EP-08 · Atributos de perfil | Edición propia de nombre y celular, direcciones, cambio de correo y edición administrativa | H5: [Direcciones, correo y edición admin](../h5/FEAT-04.md) · H3: perfil propio desplegado, EP-08-T008 (docs PR #120, en revisión) | | Disponible en el candidato (frontend `e7947a8`); evidencia: H5 (FEAT-04) y EP-08-T008 (docs #120) |

## Integración entre módulos

| Recorrido | Último resultado comprobado | Validación H6 |
|---|---|---|
| Marketplace y Ventas con identidad G7 (cuentas A/B) | H5: [FEAT-20](../h5/FEAT-20.md), pedido PED-2026-00092: A lo ve; B obtiene listado sin el pedido y 403 en el detalle | A/B cerrado con la evidencia H5, según el [registro de integración H6](INTEGRACION.md) |
| Chatbot | H5: FEAT-20, pedido PED-2026-00091: B obtiene listado sin el pedido y 404 en el detalle | Antecedente H5 |
| Retail por API | H5: FEAT-20, pedido PED-2026-00081: B no lo ve en su listado | Confirmado por Retail (G4) el 11-dic desde el POS en producción con un DNI de prueba: búsqueda 404 → alta 201 → activación por correo → búsqueda 200 ([issue #37](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/issues/37#issuecomment-7643935116)). Pendientes: el 403 sin permiso y el cotejo del UUID |

## Observabilidad y alertas

| Recorrido | Evidencia | Estado |
|---|---|---|
| Alerta de la pasarela con disparo controlado y recuperación (H6-SER-02) | `OBSERVABILIDAD.md` en el [docs PR #141](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/pull/141) | En revisión al cierre de este resumen; disparo (12:55) y resolución (13:02) del 9-dic registrados en el PR |

## Seguridad

| Control | Resultado | Fuente |
|---|---|---|
| CodeQL | Backend: 1 alerta (`java/spring-disabled-csrf-protection`), abierta para revisión del equipo backend. Frontend: 0 alertas | [Informe H6-JJC-01](SEGURIDAD.md) (backend PR #109, frontend PR #34) |
| Gitleaks | 0 detecciones en backend y frontend | [Informe H6-JJC-01](SEGURIDAD.md) |
| Dependency Review | 0 dependencias vulnerables en los cambios de ambos PR | [Informe H6-JJC-01](SEGURIDAD.md) |
| Trivy (imagen del backend) | 0 HIGH y 0 CRITICAL activos con las excepciones vigentes (`CVE-2026-47884` y `CVE-2026-47890`, a revisar antes del 27-feb-2027) | [Informe H6-JJC-01](SEGURIDAD.md) |
| ZAP pasivo (H6-JJC-02) | Verificado el 11-dic en Render sobre la SPA `e7947a8` y el backend `520119e`: tres pantallas públicas y la salud de la API con HTTP 200. Dos tipos de alerta media en la SPA: falta de `Content-Security-Policy` y de protección contra inclusión en marcos | [ZAP pasivo](SEGURIDAD.md#zap-pasivo) · [Informe sanitizado](ZAP-JJC-02.json) |

El cotejo del informe de CI y el ZAP pasivo del backend corresponden a `520119e`; la SPA analizada con el ZAP pasivo es la del candidato (`e7947a8`). El backend del candidato, `699e607`, añade sobre `520119e` la migración `V110` de Retail, pruebas y documentación.

## Rendimiento (H5, respaldo)

Herramienta: script propio en Python ([`carga_h5.py`](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/blob/develop/docs/evidencia/carga/carga_h5.py)) contra `g7-auth-service.onrender.com`. Fuente: [informe FEAT-17](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/blob/develop/docs/evidencia/h5/FEAT-17.md).

| Escenario | Concurrencia | Muestras | p95 | Objetivo p95 | Lectura |
|---|---|---|---|---|---|
| Login | 1 | 5 | 1 666 ms (p50 581) | < 800 ms | p95 observado por encima de 800 ms, por un valor aislado |
| Renovación | 1 | 5 | 239 ms | < 300 ms | p95 observado por debajo de 300 ms |
| Login | 5 | 5 | 5 661 ms | < 800 ms | p95 observado por encima de 800 ms |
| Renovación | 5 | 5 | 1 408 ms | < 300 ms | p95 observado por encima de 300 ms |
| Login y renovación | 10 | 56 de 100 | — | — | Tramo interrumpido por 502, 503 y un 429 de origen sin confirmar |
| Emisión de token de servicio | 1 y 5 | 3 y 15 | 245 ms y 387 ms | Sin umbral | Medido el 28-nov (Backend PR #108) |
| Introspección | 1 y 5 | 3 y 15 | 471 ms y 432 ms | < 200 ms | p95 observado por encima de 200 ms; ronda corta (Backend PR #108) |
| Todos | 25 y 50 | — | — | Umbrales definidos a 50 | **Pendiente de medir.** El dictamen formal se reserva para esta concurrencia |

Comentario de la sustentación H5: para la entrega final se pidió una herramienta dedicada de rendimiento, con más estadísticas, además del script.

## Límites declarados al cierre

- Observabilidad: el docs #141 sigue en revisión.
- Retail POS: faltan el caso 403 sin permiso y el cotejo del UUID.
- ZAP: dos alertas medias de cabeceras en la SPA, pendientes de corrección; el análisis se limitó a rutas públicas.
- Rendimiento: 25 y 50 concurrentes sin medir.
