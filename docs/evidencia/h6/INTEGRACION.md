# H6 · Evidencia de integración

**Estado.** Marketplace–Ventas A/B cerrado con la [ejecución de H5](../h5/FEAT-20.md#feat-20-t2--prueba-desplegada-con-marketplace-g1). Retail POS queda condicionado a la confirmación de G4.

## Marketplace y Ventas con identidad G7

**H6-DAV-04 cerrado con evidencia de H5.** Se acordó presentar la ejecución del 26 de noviembre de 2026 y dar por concluida la prueba A/B. Usó el BFF de G1 desplegado en Render (`f17896d`). G5 confirmó que `PED-2026-00092` estaba pagado, correspondía a `MARKETPLACE` y pertenecía a A. A vio el pedido. El listado de B devolvió `200` sin el pedido y el detalle devolvió `403`. La fecha y las versiones son las de la evidencia H5. [Cierre G1/G5](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/issues/101#issuecomment-7233299888) · [Evidencia fusionada](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/pull/121)

**Alta de dirección en Marketplace.** Seguimiento del intento del 6 de diciembre a las 00:32 de Lima. Diego quedó en confirmar con Leonidas si el BFF llamó a APIM o directamente a Render y qué HTTP recibió. El estado del alta sigue pendiente de cotejo. [G1 #102](https://github.com/Taller-SW-Web/G1-Marketplace-Frontend/issues/102#issuecomment-7463243858)

## Retail POS

David registra la decisión al corte **T−5, 18:00 Lima**. Se necesita la confirmación de G4 sobre entorno, operador y ventana. La aceptación es observar en el POS la búsqueda por documento con el permiso correspondiente, el alta asistida de un cliente de prueba y la confirmación del UUID en G7. Añadir el caso de denegación sin permiso. Usar el [contrato existente](../../../specs/funcionales/SPEC-03-alta-consulta-cuentas.md) y el [issue #37](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/issues/37).

## Evidencia adicional

Si G1/G2 aporta una ejecución real de F-032, adjuntar el entorno, el comportamiento probado y su evidencia. Registrar RabbitMQ en su entorno exacto y cotejar `eventoId` cuando se pruebe consumo por un módulo. [Antecedente de entrega automática en Marketplace QA](https://github.com/Taller-SW-Web/G1-Marketplace-Backend/issues/315#issuecomment-7206107831)
