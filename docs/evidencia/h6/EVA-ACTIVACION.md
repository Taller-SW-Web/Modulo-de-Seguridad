# H6-EVA-01 y H6-EVA-02 · Enlace de activación recuperable

**Responsable:** Eva Lucía Moreno Zevallos. **Revisa:** Valery.
**Estado:** reemisión comprobada en Render. Faltan las capturas del «después» de la pantalla, que
dependen del despliegue del [frontend #36](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/pull/36).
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

**Automatizado:** 232/232 pruebas del frontend en local.

**Pendiente en el despliegue:**
- capturas del enlace ya usado, del incompleto y del envío con errores;
- captura del enlace vencido, con el segundo enlace de la cuenta de arriba, que vence el 11-dic
  cerca de las 18:00.

## Límites

- El apoyo al POS de Retail depende de que David lo active (H6-DAV-03).
- No se incluyen contraseñas, tokens, enlaces ni correos.
