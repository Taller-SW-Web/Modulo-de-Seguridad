# H6 · Registro de evidencia

**Corte inicial:** pendiente de las ejecuciones H6. Este índice parte del [plan](../../../plan/hito-6/README.md) y de la [rúbrica](../../../plan/hito-6/RUBRICA.md). Las referencias del H5 sirven de antecedente. Cada resultado H6 lleva su propia fecha, entorno y versión.

| Evidencia | Responsable | Condición para acreditarla | Estado inicial |
|---|---|---|---|
| [Demo final](../../../plan/hito-6/GUION-SUSTENTACION.md) | David | Ensayo completo con alta, reemisión, rol, bloqueo, eventos consultables y 403 sin permiso. Captura o grabación sanitizada. | Pendiente |
| Auditoría administrativa | David y Christian | Consulta y permisos verificados en QA con eventos realmente persistidos. | Pendiente |
| [Integraciones reales](INTEGRACION.md) | David y Jose Luis | Pedido cotejado G1/G5 y sesiones A/B. Retail se incorpora con prueba de POS en la ventana acordada. | Pendiente H6 |
| Seguridad | Juan José y Jose Luis | SHA del candidato, ejecuciones de CI, informe dinámico de QA y resultados de controles en ejecución. | Pendiente |
| UX | Valery y Eva | Dos mejoras visibles con capturas antes/después y resultados de teclado, estados vacíos y errores. | Pendiente |
| Observabilidad y alertas ([H6-SER-02](../../../tareas/hito-6/sergio-osorio/TAREAS.md#h6-ser-02--verificar-correlación-y-alerta)) | Sergio | Ejecución controlada en QA con gráfico de Azure Monitor, regla disparada, aviso recibido, mismo `X-Request-Id` en respuesta y log, y recuperación del flujo. | Pendiente |
| Arquitectura | Sergio y Jose Luis | Diagramas revisados con el recorrido, el entorno y la versión final. | Pendiente |
| [Resumen funcional](RESUMEN-FUNCIONAL.md) | Valery | Estado por épica y enlace a la evidencia de la versión candidata. | Pendiente de actualización |
| Contribuciones GitHub | Todo el equipo | Tarea, PR revisado, ejecución y evidencia por integrante. | Pendiente |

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
