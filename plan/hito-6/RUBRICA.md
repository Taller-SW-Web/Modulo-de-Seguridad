# H6 · Matriz de la rúbrica

Pesos transcritos de la captura del aula. Los rótulos de seguridad y GitHub aparecen truncados en la fuente. La evidencia de H5 se usa como punto de partida y cada ejecución H6 registra su propio entorno y versión.

| Criterio | Peso | Entregable o prueba | Responsable |
|---|---:|---|---|
| Resumen funcional final | 10% | Resumen por épica con recorridos operativos, evidencia y límites. | Valery |
| Arquitectura final actualizada | 10% | Diagramas de despliegue e integración revisados contra la versión candidata. | Sergio y Jose Luis |
| Pruebas de seguridad y desarrollo seguro | 15% | Ejecuciones de CI, informe dinámico pasivo y controles de autorización y sesión ejercitados. | Juan José y Jose Luis |
| Demo funcional final | 25% | MFA, alta recuperable, cambio de rol y bloqueo, auditoría de ambos eventos y denegación sin permiso. | David, Christian y Eva |
| Funcionalidades operativas e integradas con otros módulos | 15% | Evidencia A/B de Marketplace y Ventas del mismo pedido, con su fecha, entorno y versiones. Retail POS si se habilita su ventana. | David y Jose Luis |
| Interfaz de usuario y UX | 10% | Antes/después del alta y Auditoría, con verificación de teclado, mensajes y estados de pantalla. | Valery, Eva y David |
| Observabilidad y alertas | 10% | Prueba controlada en QA con gráfico de la métrica en Azure Monitor, alerta disparada, notificación recibida, petición correlacionada y recuperación observada. | Sergio |
| GitHub y evidencia de uso | 5% | Tarea, PR revisado, ejecución y versión/evidencia, vinculadas por integrante. | Todo el equipo |

Para H6 se usa Azure Monitor, con las [métricas de APIM registradas en H5](../../docs/evidencia/h5/FEAT-19.md) como antecedente. Prometheus y Grafana quedan como opciones para una etapa posterior.

[Índice de evidencias](../../docs/evidencia/h6/README.md) · [Tableros individuales](../../tareas/hito-6/README.md)
