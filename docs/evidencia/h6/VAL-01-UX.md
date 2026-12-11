# H6-VAL-01 · UX de Auditoría y activación

**Responsable:** Valery Gutiérrez. **Revisa:** Eva.
**Estado:** En curso. «Antes» de ambos recorridos y «después» de Auditoría registrados; falta el «después» de activación, que depende de H6-EVA-02.
[Tablero](../../../tareas/hito-6/valery-gutierrez/TAREAS.md#h6-val-01--verificar-ux-de-auditoría-y-activación) · [Registro H6](README.md)

## Entorno

| Dato | «Antes» | «Después» de Auditoría |
|---|---|---|
| Fecha y hora | 5-dic-2026, 19:55 (Lima) | 7-dic-2026, 23:41 y 9-dic-2026, 11:42 (Lima) |
| Entorno | SPA desplegada en https://g7-seguridad-spa.onrender.com | Igual |
| Versión | Bundle `index-BGFotA_0.js` | Bundle `index-ChOd2epN.js`, con el panel de [frontend #33](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/pull/33) y la consulta de [backend #112](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/pull/112). SHA del candidato por confirmar (H6-DAV-05) |
| Datos | Sin cuentas reales. La activación se abrió sin token y con un token sintético; no se envió ninguna activación | Cuenta de prueba `+carga1` (rol CLIENTE) y cuenta administrativa del equipo. Las capturas solo muestran la cuenta de prueba; no se modificó ninguna cuenta |

## Recorrido 1 · Activación de cuenta (`/activar-cuenta`)

### Antes

| Caso | Qué se observa | Problema de UX | Captura |
|---|---|---|---|
| Enlace incompleto (sin token) | Solo un aviso amarillo: «El enlace está incompleto. Ábrelo de nuevo desde el correo que recibiste.» | Estado sin salida: no hay enlace a iniciar sesión ni a pedir ayuda | [incompleto](img/VAL-01-antes-activacion-incompleto.jpg) |
| Carga inicial | Por unos segundos aparece «No pudimos cargar las reglas de contraseña. Puedes continuar: las comprobaremos al guardar.» y luego se muestran las reglas | El aviso de error aparece aunque las reglas terminan cargando | [formulario](img/VAL-01-antes-activacion-formulario.jpg) |
| Envío vacío | Marca «Escribe tu contraseña.» y el error de términos | El foco se queda en el botón «Activar mi cuenta»; no pasa al primer campo con error. Los campos con error no llevan `aria-invalid` | [errores](img/VAL-01-antes-activacion-errores.jpg) |
| Teclado | Orden: contraseña, mostrar, repetir, mostrar, términos, enlace a términos, botón. El enlace muestra un recuadro de foco visible | En los campos con error el borde rojo no cambia al recibir el foco. El botón del primer campo se anuncia en inglés («Toggle password visibility») y el segundo en español («Mostrar confirmación») | [foco](img/VAL-01-antes-activacion-foco-teclado.jpg) |
| Enlace vencido (texto en el código) | «Este enlace venció: los enlaces de activación duran 72 horas. Contacta al administrador de la plataforma para revisar tu activación.» | No ofrece un camino de recuperación; solo remite al administrador | Requiere un enlace vencido en QA |

### Después

**Pendiente de H6-EVA-02.** La reemisión ya está fusionada en el backend ([#110](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/pull/110)), pero al 9-dic el texto de la SPA sigue remitiendo al administrador. Se capturará cuando Eva publique el texto final.

## Recorrido 2 · Auditoría administrativa (`/admin/auditoria`)

### Antes

La pantalla no existía en la SPA: las rutas de administración eran usuarios, alta, detalle de usuario y clientes técnicos.

### Después

| Caso | Qué se observa | Resultado | Captura |
|---|---|---|---|
| Cuenta sin permiso (CLIENTE) | El menú solo muestra «Mi cuenta». Al entrar directo a `/admin/auditoria` aparece «Acceso restringido. No tienes permiso para realizar esta acción.» y no se carga ningún dato | Correcto. El aviso no ofrece un botón para volver; solo queda «Mi cuenta» en la barra | [menú](img/VAL-01-despues-auditoria-menu-cliente.jpg) · [sin permiso](img/VAL-01-despues-auditoria-sin-permiso.jpg) |
| Entrada al panel | Filtros por cuenta afectada, actor, acción, resultado, IP, rango de fechas (Lima) y tamaño de página. Nota: «Tus consultas también quedan registradas en la auditoría.» | Correcto | [filtros](img/VAL-01-despues-auditoria-filtros.jpg) |
| Estado inicial vacío | «Elige al menos un filtro y pulsa Buscar.» | Correcto: dice qué hacer | [vacío](img/VAL-01-despues-auditoria-error-y-vacio.jpg) |
| Error de filtro | Con un correo en «Cuenta afectada»: «Escribe un identificador de cuenta válido.» El foco permanece en el campo | El mensaje aparece abajo, junto al botón, lejos del campo, y no explica que se espera el UUID de la cuenta | [error](img/VAL-01-despues-auditoria-error-y-vacio.jpg) |
| Acceso desde una cuenta | En el detalle de la cuenta de prueba, «Ver todo en auditoría» abre el panel con «Cuenta afectada» ya completada (`objetivoUsuarioId` en la URL) | Correcto: el filtro se conserva | [desde el detalle](img/VAL-01-despues-auditoria-desde-detalle.jpg) |
| Tabla con eventos reales | 16 eventos de la cuenta de prueba (inicios y cierres de sesión, entre otros) con fecha (Lima), acción, resultado, actor, cuenta afectada, IP y detalle | Correcto. En un ancho angosto la etiqueta de resultado se corta («CORRE…») y actor y cuenta se muestran como UUID | [tabla](img/VAL-01-despues-auditoria-tabla.jpg) |
| Detalle de un evento | «Ver detalle» despliega una fila con el agente del navegador; el botón cambia a «Ocultar detalle» y anuncia `aria-expanded="true"` | Correcto con teclado. En un ancho angosto el texto del detalle queda cortado por el desplazamiento horizontal | [detalle](img/VAL-01-despues-auditoria-detalle.jpg) |
| Sin resultados | Con una IP sin eventos: «Ningún registro coincide con los filtros.» y «0 registros» | Correcto | [sin resultados](img/VAL-01-despues-auditoria-sin-resultados.jpg) |
| Teclado | Enter en cualquier filtro ejecuta la búsqueda; «Ver detalle» se abre y cierra con teclado | Correcto | — |

## Mejoras acreditadas

1. **Auditoría disponible y guiada (verificada).** Antes no existía la pantalla. Ahora la cuenta administrativa consulta eventos reales con estados de vacío y sin resultados que indican qué hacer, el acceso desde una cuenta conserva el filtro y una cuenta sin permiso ve un aviso claro sin datos.
2. **Activación con camino de recuperación (pendiente de H6-EVA-02).** Se verifica con la captura «después» del enlace vencido o incompleto cuando el texto final esté en la SPA.

## Observaciones para el equipo

- **Auditoría:** mostrar el mensaje de «Cuenta afectada» junto al campo e indicar que se espera el UUID; mostrar el correo además del UUID en actor y cuenta; evitar el recorte de la etiqueta de resultado y del detalle en anchos angostos; añadir «Volver a Mi cuenta» en el aviso de acceso restringido.
- **Activación:** dar salida al enlace incompleto; mover el foco al primer campo con error y marcar `aria-invalid`; traducir «Toggle password visibility».
