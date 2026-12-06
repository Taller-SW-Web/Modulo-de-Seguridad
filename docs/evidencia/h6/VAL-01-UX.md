# H6-VAL-01 · UX de Auditoría y activación

**Responsable:** Valery Gutiérrez. **Revisa:** Eva.
**Estado:** En curso. Estado «antes» registrado; falta el «después», que depende de H6-DAV-02 y H6-EVA-02.
[Tablero](../../../tareas/hito-6/valery-gutierrez/TAREAS.md#h6-val-01--verificar-ux-de-auditoría-y-activación) · [Registro H6](README.md)

## Entorno del estado «antes»

| Dato | Valor |
|---|---|
| Fecha y hora | 5-dic-2026, 19:55 (Lima) |
| Entorno | SPA desplegada en https://g7-seguridad-spa.onrender.com |
| Versión | Bundle `index-BGFotA_0.js`. SHA Live por confirmar con H6-DAV-01 |
| Datos | Sin cuentas reales. La activación se abrió sin token y con un token sintético; no se envió ninguna activación |

## Recorrido 1 · Activación de cuenta (`/activar-cuenta`)

| Caso | Qué se observa | Problema de UX | Captura |
|---|---|---|---|
| Enlace incompleto (sin token) | Solo un aviso amarillo: «El enlace está incompleto. Ábrelo de nuevo desde el correo que recibiste.» | Estado sin salida: no hay enlace a iniciar sesión ni a pedir ayuda | [incompleto](img/VAL-01-antes-activacion-incompleto.jpg) |
| Carga inicial | Por unos segundos aparece «No pudimos cargar las reglas de contraseña. Puedes continuar: las comprobaremos al guardar.» y luego se muestran las reglas | El aviso de error aparece aunque las reglas terminan cargando | [formulario](img/VAL-01-antes-activacion-formulario.jpg) |
| Envío vacío | Marca «Escribe tu contraseña.» y el error de términos | El foco se queda en el botón «Activar mi cuenta»; no pasa al primer campo con error. Los campos con error no llevan `aria-invalid` | [errores](img/VAL-01-antes-activacion-errores.jpg) |
| Teclado | Orden: contraseña, mostrar, repetir, mostrar, términos, enlace a términos, botón. El enlace muestra un recuadro de foco visible | En los campos con error el borde rojo no cambia al recibir el foco, así que no se ve dónde está el foco. El botón del primer campo se anuncia en inglés («Toggle password visibility») y el segundo en español («Mostrar confirmación») | [foco](img/VAL-01-antes-activacion-foco-teclado.jpg) |
| Enlace vencido (texto en el código) | «Este enlace venció: los enlaces de activación duran 72 horas. Contacta al administrador de la plataforma para revisar tu activación.» | No ofrece un camino de recuperación; solo remite al administrador. Es el texto que reemplaza H6-EVA-02 con la reemisión de H6-EVA-01 | Pendiente: requiere un enlace vencido en QA |

## Recorrido 2 · Auditoría administrativa

| Caso | Qué se observa |
|---|---|
| Pantalla de Auditoría | Todavía no existe en la SPA: las rutas de administración son usuarios, alta, detalle de usuario y clientes técnicos. Se construye en H6-DAV-02 |
| Actividad propia (`/mi-cuenta/actividad`) | Existe; muestra fecha, acción, resultado e IP de la cuenta. Captura de referencia en [EP-08-T008](../h3/img/EP-08-T008-06-actividad.jpg) |

El «antes» de Auditoría queda como **ausencia de la pantalla**. Al llegar H6-DAV-02 se revisarán carga, vacío, error, 403 sin permiso, teclado y el filtro conservado desde el detalle de una cuenta.

## Mejoras propuestas para el «después»

1. **Activación:** el enlace vencido o incompleto ofrece una salida (pedir un enlace nuevo o ir a iniciar sesión). Coordinar con H6-EVA-02.
2. **Activación:** al enviar con errores, el foco va al primer campo inválido y los campos llevan `aria-invalid`.
3. **Auditoría:** estados de carga, vacío y error con texto que diga qué hacer, y foco visible en filtros y paginación.

Las dos mejoras que acreditan la tarea se confirman con capturas «después» sobre la versión candidata.
