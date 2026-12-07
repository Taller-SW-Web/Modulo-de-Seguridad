# H6 · Eva Lucía Moreno Zevallos

Alta y activación de cuentas; apoyo al POS si se habilita.

[Tablero general](../README.md) · [Plan H6](../../../plan/hito-6/README.md) · [Registro de evidencias](../../../docs/evidencia/h6/README.md)

## H6-EVA-01 · Reemitir el enlace de activación

**Estado** · En PR ([backend #110](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/pull/110), CI en verde, a la espera de revisión). **Prioridad** · P1. **Corte** · T−3.

- **Resultado.** Cuenta de personal pendiente y sin términos aceptados recuperable mediante un nuevo enlace.
- **Dependencia.** SER-01 y decisión del PR #127.
- **Primer paso.** Trazar alta, tokens de activación y entrega en outbox. Preparar un enlace vencido en QA.
- **Aceptación.** Mismo UUID tras reemisión, enlace anterior inválido, enlace nuevo activa la cuenta y alta de cuenta activa conserva la respuesta de duplicado.
- **Evidencia.** PR de backend, pruebas y captura sin URL ni token.
- **Avance (6-dic).** 1258/1258 pruebas en local, incluidas cuatro nuevas contra PostgreSQL que cubren toda la aceptación. Escenarios en [SPEC-03](../../../specs/funcionales/SPEC-03-alta-consulta-cuentas.md) (ESC-03.14 y ESC-03.15). Faltan la revisión, el despliegue y la captura.

## H6-EVA-02 · Mejorar la UX de activación y apoyar el alta POS

**Estado** · Pendiente. **Prioridad** · P1 · apoyo POS condicionado. **Corte** · T−3.

- **Resultado.** La SPA indica cómo recuperar un enlace vencido y Retail recibe apoyo de alta si confirma la prueba.
- **Dependencia.** EVA-01, VAL-01 y corte de DAV-03 para POS.
- **Primer paso.** Abrir la pantalla de activación en QA y documentar mensaje actual. Alinear el nuevo texto con el camino autorizado.
- **Aceptación.** Antes y después comprobados. Si Retail entra, el alta asistida devuelve el UUID sin cambiar el contrato ni exponer información fuera de lo previsto.
- **Evidencia.** PR de interfaz y capturas sanitizadas; evidencia POS cuando corresponda.
