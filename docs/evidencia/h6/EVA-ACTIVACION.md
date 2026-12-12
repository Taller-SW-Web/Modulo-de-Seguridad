# H6-EVA-01 y H6-EVA-02 · Enlace de activación recuperable

**Responsable:** Eva Lucía Moreno Zevallos. **Revisa:** Valery.
**Estado:** verificadas en Render la reemisión (H6-EVA-01) y la pantalla nueva, incluido el enlace
vencido (H6-EVA-02). El apoyo al POS de Retail depende de H6-DAV-03.
[Tablero](../../../tareas/hito-6/eva-moreno/TAREAS.md) · [Registro H6](README.md)

## Reemisión del enlace (H6-EVA-01)

| Dato | Valor |
|---|---|
| Criterio de rúbrica | Demo funcional final: alta recuperable |
| Especificación | [SPEC-03](../../../specs/funcionales/SPEC-03-alta-consulta-cuentas.md) ESC-03.14 y ESC-03.15 |
| Entorno | Render. [Backend #110](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/pull/110), merge `f16b806` |
| Momento y operador | 8-dic-2026, 17:56 y 17:57 (hora de las capturas, Lima). Eva, con una cuenta `ADMIN_SISTEMA` |
| Operación | Dos altas seguidas desde «Nueva cuenta» con el mismo correo de prueba, sin activar la cuenta |
| Esperado | La segunda alta devuelve la misma cuenta |
| Obtenido | El mismo identificador en las dos respuestas: `391cca44-731c-4136-9d22-7afb32b33401` |

| Primera alta | Segunda alta, con el mismo correo |
|---|---|
| ![](img/EVA-01-01-primera-alta.png) | ![](img/EVA-01-02-segunda-alta.png) |

El correo está tapado. El identificador se deja visible porque es lo que se compara. El ensayo de
David (docs #138) comprobó además que el primer enlace se rechaza y el segundo activa la cuenta. La
recuperación de un enlace vencido y el `409` de una cuenta activa están cubiertos en CI.

## Pantalla de activación (H6-EVA-02)

Criterio de rúbrica: interfaz de usuario y UX. Aplica las mejoras que anotó Valery en H6-VAL-01.

| Caso | Antes | Después |
|---|---|---|
| Enlace vencido | Contactar al administrador «para revisar tu activación» | Pedirle un enlace nuevo, que llega al mismo correo |
| Enlace ya usado | Solo «ya se usó» | Añade que pudo ser reemplazado e indica abrir el último correo |
| Enlace incompleto | Aviso sin salida | Explica qué hacer y enlaza al login |
| Envío con errores | El foco se quedaba en el botón | Va al primer campo inválido, con `aria-invalid` y contorno visible |
| Carga de las reglas | Aviso de fallo durante unos segundos | «Cargando las reglas de contraseña…» |
| Botón de ver contraseña | Se anunciaba en inglés | «Mostrar contraseña» |

En el alta de personal, una línea nueva explica al administrador cómo reenviar el enlace.

**Automatizado:** 232/232 pruebas del frontend y CI en verde en el
[frontend #36](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/pull/36), aprobado por
Luis.

### «Después» en Render

| Dato | Valor |
|---|---|
| Entorno | SPA en Render con el [frontend #36](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/pull/36) (merge `e7947a8`). El bundle servido, `index-XwuVfK7-.js`, contiene los textos nuevos |
| Momento y operadora | 10-dic-2026, de 10:36 a 10:37 (Lima). Eva |
| Datos | Sin cuentas reales: la página se abrió sin token y con un token inventado (`x`). No se activó ninguna cuenta |

| Caso | Resultado | Captura |
|---|---|---|
| Enlace incompleto | Explica qué hacer y ofrece «Ir a iniciar sesión» | ![](img/EVA-02-01-enlace-incompleto.png) |
| Envío vacío | El foco queda en «Contraseña», con contorno oscuro y los errores bajo cada campo | ![](img/EVA-02-02-errores-foco.png) |
| Enlace ya usado o reemplazado (token inventado) | «…o fue reemplazado por uno más reciente…», con la salida al login | ![](img/EVA-02-03-enlace-reemplazado.png) |

Las capturas del «antes» son las de Valery en [VAL-01-UX](VAL-01-UX.md).

### Enlace vencido en Render

| Dato | Valor |
|---|---|
| Momento y operadora | 11-dic-2026, 22:28 (Lima). Eva |
| Cuenta | La de la [reemisión](#reemisión-del-enlace-h6-eva-01), sin activar. Se usó el enlace de la **segunda** alta (8-dic, 17:57), que venció a las 72 horas |
| Operación | Enviar el formulario con una contraseña válida y los términos aceptados |
| Esperado | `410 ENLACE_EXPIRADO`, sin activar la cuenta, y el mensaje que indica pedir un enlace nuevo |
| Obtenido | «Este enlace venció: los enlaces de activación duran 72 horas. Pide al administrador de la plataforma que te envíe uno nuevo; te llegará al mismo correo.», con la salida al login |

![](img/EVA-02-04-enlace-vencido.png)

La cuenta sigue pendiente y con su enlace vencido, para la demo del 12-dic. No debe repetirse el
alta con su correo antes de la demo, porque eso enviaría un enlace nuevo.

## Límites

- El apoyo al POS de Retail queda pendiente de la validación desde el POS (H6-DAV-03, issue #37).
- **Clientes registrados en tienda:** `/activar-cuenta` también la usa un cliente que da de alta un
  vendedor (RF-03.6: alta asistida desplegada en Render con
  [backend #116](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/pull/116), pendiente de
  validación desde el POS). Para él no sirve «Pide al administrador de la plataforma que
  te envíe uno nuevo», porque la reemisión por `POST /api/v2/usuarios` es solo para cuentas de personal
  (contrato, docs #130). Ese caso no está cubierto (observación de Sergio en #145).
- **Pantalla del alta tras una reemisión:** sigue diciendo «Cuenta creada», porque la API responde el
  mismo `201` en los dos casos. Lo que acredita la reemisión es el mismo identificador. Quien presente
  la demo debe explicarlo.
- No se incluyen contraseñas, tokens, enlaces ni correos.
