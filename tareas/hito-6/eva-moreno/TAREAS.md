# H6 · Eva Lucía Moreno Zevallos

Alta y activación de cuentas; apoyo al POS si se habilita.

[Tablero general](../README.md) · [Plan H6](../../../plan/hito-6/README.md) · [Registro de evidencias](../../../docs/evidencia/h6/README.md)

## H6-EVA-01 · Reemitir el enlace de activación

**Estado** · Verificada ([backend #110](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/pull/110), fusionado el 6-dic y servido en Render con `f16b806`). **Prioridad** · P1. **Corte** · T−3.

- **Resultado.** Cuenta de personal pendiente y sin términos aceptados recuperable mediante un nuevo enlace.
- **Dependencia.** SER-01 y decisión del PR #127.
- **Primer paso.** Trazar alta, tokens de activación y entrega en outbox. Preparar un enlace vencido en QA.
- **Aceptación.** Mismo UUID tras reemisión, enlace anterior inválido, enlace nuevo activa la cuenta y alta de cuenta activa conserva la respuesta de duplicado.
- **Evidencia.** PR de backend, pruebas y captura sin URL ni token.
- **Comprobado en Render (6-dic).** Ensayo manual de David, registrado en la [evidencia H6](../../../docs/evidencia/h6/README.md#reemisión-del-enlace-de-personal) (docs #138): mismo UUID al repetir el alta, primer enlace rechazado con «Este enlace ya se usó» y segundo enlace aceptado, con la cuenta **Activa**.
- **Cubierto en CI.** La recuperación de un enlace vencido y el `409` de una cuenta ya activa, en la suite de PostgreSQL. 1261/1261 pruebas y [CI del merge](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/actions/runs/47735708431) en verde.
- **Especificación.** ESC-03.14 y ESC-03.15 de [SPEC-03](../../../specs/funcionales/SPEC-03-alta-consulta-cuentas.md).
- **Pendiente.** Adjuntar la captura sin URL ni token.

## H6-EVA-02 · Mejorar la UX de activación y apoyar el alta POS

**Estado** · Pendiente. **Prioridad** · P1 · apoyo POS condicionado. **Corte** · T−3.

- **Resultado.** La SPA indica cómo recuperar un enlace vencido y Retail recibe apoyo de alta si confirma la prueba.
- **Dependencia.** EVA-01, VAL-01 y corte de DAV-03 para POS.
- **Primer paso.** Abrir la pantalla de activación en QA y documentar mensaje actual. Alinear el nuevo texto con el camino autorizado.
- **Aceptación.** Antes y después comprobados. Si Retail entra, el alta asistida devuelve el UUID sin cambiar el contrato ni exponer información fuera de lo previsto.
- **Evidencia.** PR de interfaz y capturas sanitizadas; evidencia POS cuando corresponda.
