# H6 · Resumen funcional de Seguridad G7

Base de trabajo para Valery. Los enlaces son antecedentes comprobables. La última columna se completa con la observación sobre el candidato H6.

| Épica | Capacidad demostrable y evidencia anterior | Validación H6 |
|---|---|---|
| EP-01 · Registro y gestión de usuarios | [Alta de personal y activación](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/blob/main/docs/evidencia/h5/FEAT-13.md) · [Baja y reactivación](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/blob/main/docs/evidencia/h5/FEAT-02.md) | Alta recuperable pendiente. |
| EP-02 · Autenticación y sesiones | [Playwright contra Render](../h5/FEAT-12.md) · [Token de acceso cifrado opcional](../h5/FEAT-16.md) | Ingreso y cierre de sesión en el candidato pendientes. |
| EP-03 · Credenciales | [Evidencia de acceso y recuperación con Marketplace](../h4/FEAT-11.md) | Registrar recorrido vigente que se usará en la defensa. |
| EP-04 · Segundo factor | [Segundo factor y casos negativos](../h5/FEAT-07.md) | MFA del administrador pendiente de ensayo. |
| EP-05 · Roles y permisos | [Clientes técnicos y scopes](../h5/FEAT-14.md) · [Tokens de servicio y consulta de identidad](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/blob/main/docs/evidencia/h5/FEAT-05-06.md) | Confirmar asignación de rol y su rastro en Auditoría. |
| EP-06 · Auditoría | [Contrato de actividad propia y consulta administrativa](../../../specs/funcionales/SPEC-13-consulta-auditoria.md) | Panel administrativo y evidencia del candidato pendientes. |
| EP-07 · Bloqueo y desbloqueo | [Bloqueo y revocación de sesión](../h5/FEAT-08.md) | Bloqueo de la cuenta de prueba y evento pendiente de ensayo. |
| EP-08 · Atributos de perfil | [Direcciones, datos y edición administrativa](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/blob/main/docs/evidencia/h5/FEAT-04.md) | Referenciar la versión de la SPA usada para la defensa. |

**Resultado entre módulos:** completar con la [prueba conjunta](INTEGRACION.md), incluyendo entorno y versión. **Rendimiento de respaldo:** identificar fecha, herramienta, concurrencia y límite de interpretación de cada ronda publicada de H5.
