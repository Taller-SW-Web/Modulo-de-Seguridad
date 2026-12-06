# H6 · Observabilidad y alertas (H6-SER-02)

[Índice H6](README.md) · [Tablero de Sergio](../../../tareas/hito-6/sergio-osorio/TAREAS.md#h6-ser-02--verificar-correlación-y-alerta) · [Rúbrica](../../../plan/hito-6/RUBRICA.md)

**Estado:** alerta **verificada** el 6-dic-2026. Correlación `X-Request-Id` **pendiente** del backend #94.

## 1. Alerta de la pasarela

### Qué vigila

| Dato | Valor |
|---|---|
| Síntoma visible | Rechazos de la pasarela por falta de clave o clave inválida: un módulo mal configurado o alguien probando claves |
| Recurso | Azure API Management `g7-seguridad-apim` (grupo `g7-seguridad`, South Central US) |
| Métrica | `Requests` filtrada por `GatewayResponseCode = 401`, agregación `Total` |
| Umbral | Más de 20 en la ventana |
| Ventana y frecuencia | 5 minutos, evaluada cada minuto |
| Severidad | 2 (advertencia) |
| Regla | `g7-apim-rechazos`, con resolución automática |
| Destinatario | Grupo de acción `g7-seguridad-alertas`, correo del equipo (PO). La dirección no se publica |
| Costo | Una serie de tiempo: unos USD 0.10 al mes del crédito Azure for Students. El grupo de acción y los correos son gratuitos. Se elimina después de la sustentación |

### Ejecución controlada

| Dato | Valor |
|---|---|
| Entorno | Pasarela en Azure delante del despliegue de Render (`https://g7-seguridad-apim.azure-api.net/seguridad/v1`) |
| Operación | 30 `GET /auth/.well-known/jwks.json` **sin clave de suscripción**. La pasarela responde 401 y la petición no llega a Render |
| Responsable | Sergio Osorio (PO) |

| Hora de Lima (6-dic-2026) | Hecho | Fuente |
|---|---|---|
| 18:25 | La métrica registra **30** respuestas 401 en un minuto (antes: 0 a 4 por minuto) | Azure Monitor, `Requests` por minuto |
| 18:27:44 | La regla pasa a **Fired** (sev 2) y el grupo de acción envía el correo | Alerts Management |
| 18:34:12 | La regla pasa a **Resolved** sola: la ventana de 5 minutos ya no supera el umbral, y llega el correo de resolución | Alerts Management |

Tiempo hasta el aviso: unos 3 minutos desde el pico. Tiempo hasta la recuperación: unos 6,5 minutos desde el disparo.

### Capturas (sanitizadas)

<!-- Pendiente de Sergio: sin direcciones de correo ni claves. -->
- [ ] Gráfico de Azure Monitor con el pico de 401 (`img/SER-02-01-grafico.png`)
- [ ] Alerta disparada y resuelta en el portal (`img/SER-02-02-alerta.png`)
- [ ] Correo de la alerta y correo de resolución, con el destinatario tapado (`img/SER-02-03-correo.png`)

## 2. Correlación de una petición (`X-Request-Id`)

**Pendiente.** Depende del backend #94 (registro de peticiones con número de seguimiento), que espera revisión. Cuando esté desplegado se registra aquí una petición con el mismo `X-Request-Id` en la respuesta y en el log de Render, con SHA y hora de Lima.

## Cómo repetirlo en el ensayo

```bash
# 30 peticiones sin clave: todas deben responder 401
for i in $(seq 1 30); do curl -s -o /dev/null -w "%{http_code} " \
  https://g7-seguridad-apim.azure-api.net/seguridad/v1/auth/.well-known/jwks.json; done
```

El aviso llega en unos 3 minutos y la resolución unos 6 minutos después. Para la sustentación conviene dispararla unos 5 minutos antes del bloque del minuto 17.
