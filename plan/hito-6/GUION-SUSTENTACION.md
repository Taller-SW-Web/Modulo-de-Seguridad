# H6 · Guion de sustentación y ensayo

Duración de referencia de 20 minutos, sujeta al tiempo oficial. David abre, conduce la demo y coordina los cambios de pantalla. Antes del ensayo se deja lista la evidencia A/B de Marketplace–Ventas, la cuenta de personal con enlace vencido en QA y el respaldo de cada recorrido.

| Tiempo | En pantalla | Qué explicar |
|---|---|---|
| 0–2 | Resumen por épica y diagrama de despliegue. | David presenta a G7 como proveedor de identidad. Sergio ubica SPA, backend, APIM, PostgreSQL, correo y RabbitMQ, e identifica el entorno de cada prueba. |
| 2–10 | Centro de Seguridad. Ingreso de superadmin con MFA, alta recuperable, rol, bloqueo y Auditoría. | David muestra el nuevo enlace sobre la misma cuenta. Asigna un rol y bloquea una cuenta de prueba. Abre Auditoría, filtra por esa cuenta y señala actor, hora y resultado. Muestra la respuesta `403` con una cuenta sin el permiso. |
| 10–14 | Evidencia A/B de Marketplace y Ventas para el mismo pedido. | David y Jose Luis presentan la prueba de H5, con su fecha y entorno. A vio el pedido, el listado de B lo omitió y el detalle le denegó el acceso. Retail POS se muestra en este bloque si pasó la prueba conjunta. |
| 14–17 | Ejecución de CI, informe dinámico e imágenes de UX. | Juan José explica qué revisó cada herramienta. Valery muestra dos cambios en la experiencia de administración y activación, con sus resultados. |
| 17–20 | Gráfico de Azure Monitor, alerta disparada y aviso recibido. Respuesta y log con el mismo `X-Request-Id`, recuperación e índice de entrega. | Sergio explica qué vio el usuario en QA, por ejemplo, un fallo al iniciar sesión. Señala el umbral, la ventana y la severidad, muestra qué indica el aviso y cómo se comprobó la recuperación. David cierra con el entorno, el SHA desplegado y la evidencia por integrante. |

## Comprobaciones de ensayo

1. Usar datos sintéticos y abrir solo las vistas que se comparten. Cada operador completa su propio MFA.
2. Cotejar los bloques de Auditoría y Ventas por sus identificadores. Ensayar el caso inválido de activación antes de mostrar el nuevo enlace.
3. Confirmar estabilidad de los servicios y versiones. Si falla una demo en vivo, usar la captura o grabación de la **ejecución real del ensayo** y decir qué entorno y hora muestra.
4. Revisar las evidencias en orden. Render y Azure se abren en las vistas de logs y alertas, con secretos y datos personales fuera de pantalla.
5. Ensayar el fallo controlado en QA. Comprobar que el destinatario del grupo de acción reciba el aviso y que el flujo vuelva a funcionar. Guardar las capturas con el entorno, el SHA y la hora de Lima.
