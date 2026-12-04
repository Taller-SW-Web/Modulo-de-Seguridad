# Hito 6 · Entrega final de Seguridad G7

**Estado:** plan de ejecución. **T** es el día oficial de la sustentación. Los cortes son relativos y las horas se expresan en Lima. [Tableros individuales](../../tareas/hito-6/README.md) · [Decisiones del PO](DECISIONES-PO.md) · [Rúbrica](RUBRICA.md) · [Guion](GUION-SUSTENTACION.md) · [Evidencia](../../docs/evidencia/h6/README.md)

David conduce la entrega, concentra los bloqueantes, coordina con los otros módulos y realiza la subida y el despliegue final. Sergio es el segundo responsable, dueño del contrato y respaldo de David. Los siete integrantes entregan evidencia individual. FEAT-10 conserva su origen en EP-06 y FEAT-13 continúa el alta administrativa de H5.

## Entregables

| Prioridad | Resultado | Responsable operativo |
|---|---|---|
| P1 | Auditoría de solo lectura con consulta paginada, filtros, detalle y acceso desde una cuenta. La API aplica `auditoria.ver` y registra la consulta. | David (SPA) y Christian (backend) |
| P1 | Alta recuperable. Una cuenta de personal pendiente sin términos aceptados puede recibir otro enlace con el mismo UUID, el anterior queda inválido y el nuevo activa la cuenta. La SPA orienta al titular al vencer. | Eva, con decisión de Sergio |
| P1 | Integración real de identidad G7 con Marketplace y Ventas. Dos sesiones consultan un pedido de prueba existente. Se comprueba acceso del titular y denegación para la segunda cuenta. | David, con Jose Luis |
| P1 | CI de seguridad, análisis dinámico pasivo en QA propio, trazabilidad de una petición y una alerta que llegue al equipo. | Juan José, Jose Luis y Sergio |
| P2 → P1 | Búsqueda por documento y alta asistida en el POS de Retail. Se activa como P1 si G4 confirma operadores, entorno y ventana antes de **T−5 a las 18:00 de Lima**. | David, con Eva |

El incremento de Auditoría entrega la consulta de [SPEC-13](../../specs/funcionales/SPEC-13-consulta-auditoria.md) y [FRONT-14](../../specs/front/FRONT-14-admin-auditoria.md). Exportación CSV/JSON pasa a una entrega posterior. La administración conserva el catálogo de [SPEC-11](../../specs/funcionales/SPEC-11-roles-permisos.md) y demuestra asignación y revocación sobre una cuenta.

## Cortes de la semana

| Corte | Resultado esperado | Entrega que desbloquea |
|---|---|---|
| T−7 a T−6 | SHA Live frontend y backend, acceso QA, cuentas de prueba, ventanas G1/G5 y propuesta de G4. | Sergio resuelve decisiones de contrato. Christian entrega un ejemplo de respuesta para que David avance la SPA en paralelo. |
| T−5 | Auditoría en integración. Primera revisión de seguridad. Sergio comprueba disponibilidad de la regla de alerta. | David decide si Retail pasa a P1. Si G4 no confirma, prioriza la repetición G1/G5. |
| T−4 a T−3 | Auditoría y activación listas para revisión. Ejecución conjunta G1/G5 y Retail si se activó. | Jose Luis verifica escenarios y Valery recoge evidencia UX. |
| T−2 | Congelar alcance, desplegar el candidato, verificar sus SHA y repetir smoke, E2E y controles de seguridad. | David resuelve bloqueantes del candidato y deja identificada la versión anterior. |
| T−1 | Ensayo completo con capturas de respaldo, enlaces probados y rúbrica vinculada a evidencias. | Valery entrega el resumen funcional y David prepara la subida. |
| T | Demostración final y publicación de la entrega. | David opera la entrega. Cada integrante conoce su contribución y su evidencia. |

## Flujo y definición de terminado

- Ramas de código por funcionalidad, PR a `develop`. PR de documentación a `main`. Ningún autor fusiona su propio PR. Sergio edita el OpenAPI.
- David y Christian acuerdan el mismo contrato de consulta desde el primer corte. Las decisiones pendientes detienen solo el cambio que las necesita. Por ejemplo, la exportación queda fuera de la consulta de auditoría.
- La tarea avanza de **Pendiente → En curso → En PR → Fusionada → Desplegada → Verificada**. Si se bloquea, el tablero indica dependencia y responsable del desbloqueo.
- Un cambio funcional llega a **Verificada** cuando pasa CI, tiene revisión ajena y se observa el resultado sobre la versión desplegada. Una prueba conjunta incluye datos cotejables de ambos equipos y distingue QA, CI, despliegue y resultado informado.
- David conserva la referencia del último despliegue verificado para recuperación. La subida final queda a su cargo.

Fuentes de partida: [H5](../hito-5/README.md), [compra por canal](../../docs/evidencia/h5/FEAT-20.md), [seguridad en CI](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/blob/main/docs/evidencia/h5/FEAT-15.md), [Render E2E](../../docs/evidencia/h5/FEAT-12.md), [alta de personal](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/blob/main/docs/evidencia/h5/FEAT-13.md) y [Azure](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/blob/main/docs/evidencia/h5/FEAT-19.md).
