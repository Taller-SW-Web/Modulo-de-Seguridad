# H6 · Registro de evidencia

Este índice parte del [plan](../../../plan/hito-6/README.md) y de la [rúbrica](../../../plan/hito-6/RUBRICA.md). Cada resultado conserva la fecha, el entorno y la versión de su ejecución.

| Evidencia | Responsable | Condición para acreditarla | Estado inicial |
|---|---|---|---|
| [Demo final](../../../plan/hito-6/GUION-SUSTENTACION.md) | David | Ensayo completo con alta, reemisión, rol, bloqueo, eventos consultables y 403 sin permiso. Captura o grabación sanitizada. | Pendiente |
| Auditoría administrativa | David y Christian | Consulta y permisos en el despliegue candidato con eventos persistidos. | Backend #112 (`b2ea489`) desplegado; panel y consulta filtrada con eventos persistidos. Asignación de rol, bloqueo y desbloqueo comprobados en Render; `403` reportado por David. Falta respuesta sanitizada de la consulta y del `403`. |
| [Integraciones reales](INTEGRACION.md) | David y Jose Luis | Pedido cotejado G1/G5 con evidencia A/B de H5. Retail se incorpora si se habilita su ventana. | A/B cerrado con evidencia H5. |
| [Seguridad](SEGURIDAD.md) | Juan José y Jose Luis | SHA del candidato, ejecuciones de CI, informe dinámico de QA y resultados de controles en ejecución. | JJC-01 entregado y cotejado con los SHA Live. JJC-02 verificada en Render el 11-dic. Dos tipos de alerta media en las cabeceras de la SPA. [Informe ZAP](ZAP-JJC-02.json). |
| UX | Valery y Eva | Dos mejoras visibles con capturas antes/después y resultados de teclado, estados vacíos y errores. | Pendiente |
| Observabilidad y alertas ([H6-SER-02](../../../tareas/hito-6/sergio-osorio/TAREAS.md#h6-ser-02--verificar-correlación-y-alerta)) | Sergio | Ejecución controlada en QA con gráfico de Azure Monitor, regla disparada, aviso recibido, mismo `X-Request-Id` en respuesta y log, y recuperación del flujo. | Pendiente |
| Arquitectura | Sergio y Jose Luis | Diagramas revisados con el recorrido, el entorno y la versión final. | En curso: diagramas de [despliegue](../../arquitectura/despliegue.html) e [integración](../../arquitectura/integracion-h6.html) del candidato (#131). La versión final va en IcePanel |
| [Resumen funcional](RESUMEN-FUNCIONAL.md) | Valery | Estado por épica y enlace a la evidencia de la versión candidata. | Pendiente de actualización |
| Contribuciones GitHub | Todo el equipo | Tarea, PR revisado, ejecución y evidencia por integrante. | Pendiente |

## Ensayo de Auditoría en Render

El 6 de diciembre de 2026 se verificó el acceso al panel desde la cuenta, el filtro por acción y los eventos de bloqueo (18:27) y desbloqueo (18:30), hora de Lima. El operador reportó el `403` de la API con la sesión sin el permiso. A las 22:27 de Lima, David comprobó en el panel el evento `ROL_ASIGNADO` para la cuenta de prueba del ensayo de reemisión. El filtro por cuenta y acción mostró un resultado **Correcto**, con actor, cuenta afectada y rol `VENDEDOR` en el detalle.

El backend del ensayo es el merge de [backend #112](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/pull/112) (`b2ea489`), que implementa `GET /api/v1/auditoria` con filtros, paginación, orden descendente y `auditoria.ver`. El PR reporta 69 pruebas locales y registra las consultas y denegaciones; el ensayo consultó el panel con filtro y el `403` fue **reportado por David**. Queda pendiente adjuntar la respuesta sanitizada de `GET /api/v1/auditoria` y la del `403`.

David reportó estos SHA activos en Render para el ensayo: [frontend `91522f3`](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/commit/91522f34504974e8e7910de17c0faaccb8b4bab1) y [backend `b2ea489`](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/commit/b2ea489c8c2836265c75b3f8ce8ed497c485a521). El registro del candidato final debe cotejar sus propios checks y versiones.

## Reemisión del enlace de personal

El CI del merge de [backend #110](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/pull/110) verificó el SHA `f16b806` activo en Render a las 21:36 del 6 de diciembre de 2026 (Lima). El smoke y el E2E se completaron correctamente. La suite de PostgreSQL cubre la reemisión con el mismo UUID y el caso del enlace vencido. [CI del merge](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/actions/runs/47735708431)

**Ensayo manual en Render verificado por David.** Repitió el alta administrativa de una cuenta de personal de prueba pendiente y ambas respuestas en pantalla mostraron el mismo UUID. Tras reemitir, el enlace anterior mostró «Este enlace ya se usó». El enlace nuevo activó la cuenta y el detalle administrativo confirmó el estado **Activa**. El ensayo manual acredita la invalidación inmediata tras reemitir. La recuperación de un enlace vencido está cubierta en CI.

## Ficha para registrar una ejecución

| Dato | Completar |
|---|---|
| Tarea y criterio de rúbrica | ID del tablero, especificación y criterio |
| Entorno y versiones | QA, despliegue o CI. SHA de cada componente que participó |
| Momento y responsables | Fecha y hora de Lima, personas o módulos participantes |
| Operación observada | Paso de demo, ruta o evento, resultado esperado y resultado real |
| Cotejo y evidencia | HTTP, identificador de correlación de prueba cuando aplique, PR, run o enlace sanitizado |
| Estado | Verificada, pendiente o bloqueada, con motivo y siguiente responsable |

Usar cuentas y datos de prueba. Sanitizar capturas y reportes antes de incorporarlos a GitHub o a la sustentación. Las evidencias de otro equipo identifican quién comprobó el resultado.

Para la ejecución de observabilidad, registrar el síntoma visible, la métrica, el umbral, la ventana, la severidad y el destinatario del aviso. Adjuntar el gráfico, la alerta disparada, la notificación recibida, la correlación y la comprobación de recuperación, con entorno, SHA y hora de Lima.
