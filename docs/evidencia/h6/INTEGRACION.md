# H6 · Prueba conjunta de integración

**Estado inicial.** Ejecución H6 pendiente. La [evidencia de H5](../h5/FEAT-20.md) es el antecedente de los canales Marketplace, Chatbot y Retail. La repetición final tendrá su propio registro.

## Mercado y Ventas con identidad G7

| Paso | Resultado esperado | Evidencia que se recoge |
|---|---|---|
| Acordar un pedido de prueba existente y dos operadores de sesión. | Pedido identificado en Ventas y asociado a A. MFA completado por el operador de cada cuenta si se solicita. | Entorno, hora Lima, SHA G1/G5/G7 y pedidoId. |
| A consulta sus pedidos y abre el mismo pedido. | Listado incluye el pedido y el detalle corresponde al mismo identificador. | Pantalla de Marketplace y resultado HTTP. |
| B consulta su listado y el detalle de ese pedido. | Listado sin ese pedido y detalle denegado según el servicio. | HTTP observado, requestId si está disponible y captura sanitizada. |
| Ventas comprueba canal y titular del pedido. | G5 confirma el mismo pedidoId y su asociación a la identidad de A. | Confirmación de G5 con hora, entorno y versión. |

La prueba usa las consultas de un pedido ya creado. Se puede repetir durante el ensayo sin crear un pedido adicional. Si la demostración en vivo se interrumpe, mostrar el respaldo de la ejecución conjunta con su fecha y alcance.

## Retail POS

David registra la decisión al corte **T−5, 18:00 Lima**. Se necesita la confirmación de G4 sobre entorno, operador y ventana. La aceptación es observar en el POS la búsqueda por documento con el permiso correspondiente, el alta asistida de un cliente de prueba y la confirmación del UUID en G7. Añadir el caso de denegación sin permiso. Usar el [contrato existente](../../../specs/funcionales/SPEC-03-alta-consulta-cuentas.md) y el [issue #37](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/issues/37).

## Evidencia adicional

Si G1/G2 aporta una ejecución real de F-032, adjuntar el entorno, el comportamiento probado y su evidencia. Registrar RabbitMQ en su entorno exacto y cotejar `eventoId` cuando se pruebe consumo por un módulo. [Antecedente de entrega automática en Marketplace QA](https://github.com/Taller-SW-Web/G1-Marketplace-Backend/issues/315#issuecomment-7206107831)
