# H6 · Prueba conjunta de integración

**Estado inicial.** Ejecución H6 pendiente. La [evidencia de H5](../h5/FEAT-20.md) es el antecedente de los canales Marketplace, Chatbot y Retail. La repetición final tendrá su propio registro.

## Marketplace y Ventas con identidad G7

### Coordinación previa (H6-DAV-01)

La prueba H5 verificó el pedido `PED-2026-00092` en el canal `MARKETPLACE`. Es el primer candidato para el ensayo H6. G1 y G5 deben confirmar que el pedido y las dos cuentas de prueba siguen disponibles en el entorno acordado. Si cambian los datos de prueba, G5 confirma otro pedido existente y su vínculo con A. [Cierre de la prueba H5](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/issues/101#issuecomment-7233299888)

| Responsable | Confirmación para H6 |
|---|---|
| G1 Marketplace | Entorno, ventana en hora de Lima, operador y SHA activos de la SPA y el BFF. |
| G5 Ventas | Operador en la misma ventana, SHA activo de Ventas y confirmación del pedido, canal y pertenencia a A. Registrar la versión del gateway si interviene. [Seguimiento con G5](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/issues/100) |
| G7 Seguridad | David confirma entorno y SHA activos de la SPA y el backend. David y Jose Luis coordinan dos sesiones separadas con cuentas de prueba. Cada operador autorizado completa su propio MFA. |

Referencias G7 para cotejar en el entorno acordado:

- Backend `6e6f4b1`. El despliegue a Render y el smoke quedaron en verde el 27 de noviembre a las 19:57 de Lima. Pendiente confirmar el SHA activo en la ventana H6. [Ejecución de backend](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/actions/runs/46089996827)
- SPA `1464496`. La compilación y las pruebas de `develop` pasaron. El SHA activo queda pendiente de cotejo en Render o en el entorno acordado. [Ejecución de frontend](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/actions/runs/46087951663)

### Ejecución y cotejo (H6-DAV-04)

| Paso | Resultado esperado | Evidencia que se recoge |
|---|---|---|
| Acordar un pedido de prueba existente y dos operadores de sesión. | Pedido identificado en Ventas y asociado a A. MFA completado por el operador de cada cuenta si se solicita. | Entorno, hora Lima, SHA G1/G5/G7 y pedidoId. |
| A consulta sus pedidos y abre el mismo pedido. | Listado incluye el pedido y el detalle corresponde al mismo identificador. | Pantalla de Marketplace y resultado HTTP. |
| B consulta su listado y el detalle de ese pedido. | Listado sin ese pedido y detalle denegado según el servicio. | HTTP observado, requestId si está disponible y captura sanitizada. |
| Ventas comprueba canal y titular del pedido. | G5 confirma el mismo pedidoId y su asociación a la identidad de A. | Confirmación de G5 con hora, entorno y versión. |

La prueba usa las consultas de un pedido ya creado. Se puede repetir durante el ensayo sin crear un pedido adicional. Si la demostración en vivo se interrumpe, mostrar el respaldo de la ejecución conjunta con su fecha y alcance.

**Resultado H6: pendiente.** Registrar entorno, SHA activos, hora de Lima y `pedidoId`. Adjuntar las capturas y los HTTP observados para listado y detalle de A y B, junto con la confirmación de G5. Si algún paso queda pendiente, anotar el motivo y quién lo resuelve. Mantener credenciales, OTP, tokens y datos personales fuera de la evidencia.

## Retail POS

David registra la decisión al corte **T−5, 18:00 Lima**. Se necesita la confirmación de G4 sobre entorno, operador y ventana. La aceptación es observar en el POS la búsqueda por documento con el permiso correspondiente, el alta asistida de un cliente de prueba y la confirmación del UUID en G7. Añadir el caso de denegación sin permiso. Usar el [contrato existente](../../../specs/funcionales/SPEC-03-alta-consulta-cuentas.md) y el [issue #37](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/issues/37).

## Evidencia adicional

Si G1/G2 aporta una ejecución real de F-032, adjuntar el entorno, el comportamiento probado y su evidencia. Registrar RabbitMQ en su entorno exacto y cotejar `eventoId` cuando se pruebe consumo por un módulo. [Antecedente de entrega automática en Marketplace QA](https://github.com/Taller-SW-Web/G1-Marketplace-Backend/issues/315#issuecomment-7206107831)
