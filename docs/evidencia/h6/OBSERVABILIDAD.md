# H6 · Observabilidad y alertas (H6-SER-02)

[Índice H6](README.md) · [Tablero de Sergio](../../../tareas/hito-6/sergio-osorio/TAREAS.md#h6-ser-02--verificar-correlación-y-alerta) · [Rúbrica](../../../plan/hito-6/RUBRICA.md)

**Estado:** alerta **verificada** el 6-dic-2026: el historial de Azure acredita el disparo, la acción del grupo y la resolución. **Falta adjuntar** el correo recibido, con el destinatario oculto, y **comprobar** el texto ampliado del aviso en una ejecución posterior. Correlación `X-Request-Id` **desplegada** el 9-dic (backend #94); falta registrar la evidencia.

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
| Texto del aviso | La descripción de la regla viaja en el correo y dice el **flujo afectado** (llamadas de los módulos por la pasarela, rechazadas con 401) y **qué revisar**: que el módulo envíe `Ocp-Apim-Subscription-Key` y su suscripción siga activa, las métricas por `GatewayResponseCode` y, si el 401 viene del backend, los logs de Render por `X-Request-Id`. Se completó el 7-dic, después de la ejecución controlada, así que **queda por comprobar** en una ejecución posterior que el correo lo traiga |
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
| 18:27:44 | La regla pasa a **Fired** (sev 2) y el historial registra la acción del grupo `g7-seguridad-alertas` | Alerts Management |
| 18:34:12 | La regla pasa a **Resolved** sola: la ventana de 5 minutos ya no supera el umbral, y el historial registra el aviso de resolución del grupo | Alerts Management |

El historial acredita que el grupo de acción actuó; el correo recibido todavía no se adjunta como evidencia. Tiempo hasta el aviso: unos 3 minutos desde el pico. Tiempo hasta la recuperación: unos 6,5 minutos desde el disparo.

### Capturas (sanitizadas)

Tomadas del portal de Azure el 6-dic; ninguna muestra correos ni claves.

- [x] Gráfico de Azure Monitor: respuestas 401 de la pasarela en las últimas 4 horas, pico de 30 a las 18:25 (`img/SER-02-01-grafico.png`)
- [x] Resumen de la alerta: `GatewayResponseCode = 401`, valor 30 frente al umbral 20, condición «Resuelto» (`img/SER-02-02-alerta.png`)
- [x] Historial de la alerta: activada a las 18:27; el grupo `g7-seguridad-alertas` avisó a las 18:27 y a las 18:34; resuelta a las 18:34 (`img/SER-02-03-historial.png`)
- [ ] **Pendiente de adjuntar:** correo de la alerta y correo de resolución, con el destinatario oculto (`img/SER-02-04-correo.png`)

![Pico de respuestas 401 en la pasarela](img/SER-02-01-grafico.png)

![Resumen de la alerta g7-apim-rechazos](img/SER-02-02-alerta.png)

![Historial de la alerta: activada, avisos y resolución](img/SER-02-03-historial.png)

## 2. Correlación de una petición (`X-Request-Id`)

**Desplegada; evidencia pendiente.** El backend #94 (registro de peticiones con número de seguimiento) se fusionó y desplegó en Render el 9-dic-2026 (`develop` `bd605e4`). Una prueba manual sobre `GET /api/v1/auth/.well-known/jwks.json` devolvió en la respuesta el mismo `X-Request-Id` enviado, y uno generado cuando no se envía. Falta registrar aquí la línea del log de Render con ese mismo número, con hora de Lima.

## Cómo repetirlo en el ensayo

```bash
# 30 peticiones sin clave: todas deben responder 401
for i in $(seq 1 30); do curl -s -o /dev/null -w "%{http_code} " \
  https://g7-seguridad-apim.azure-api.net/seguridad/v1/auth/.well-known/jwks.json; done
```

El aviso llega en unos 3 minutos y la resolución unos 6 minutos después. Para la sustentación conviene dispararla unos 5 minutos antes del bloque del minuto 17.
