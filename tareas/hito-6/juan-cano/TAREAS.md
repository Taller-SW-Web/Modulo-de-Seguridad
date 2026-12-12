# H6 · Juan José Cano Vasquez

Verificaciones de desarrollo seguro y evidencias de CI.

[Tablero general](../README.md) · [Plan H6](../../../plan/hito-6/README.md) · [Registro de evidencias](../../../docs/evidencia/h6/README.md)

## H6-JJC-01 · Verificar controles estáticos de CI

**Estado** · Informe entregado y versiones Live cotejadas el 11-dic-2026. **Prioridad** · P1. **Corte** · Primera revisión T−5 · candidato T−2.

- **Resultado.** Ejecución reproducible de CodeQL, Gitleaks, revisión de dependencias y Trivy.
- **Cotejo.** Los SHA Live confirmados por David coinciden con los de las ejecuciones posteriores de seguridad de backend y frontend registradas en el informe.
- **Verificación realizada.** Se revisaron los reportes del PR #109 de backend y del PR #34 de frontend, sus ejecuciones tras el merge y los checks obligatorios de ambas ramas `develop`.
- **Aceptación.** Informe por herramienta con ejecución, SHA y tratamiento de hallazgos. Cada check indicado como obligatorio está comprobado en GitHub.
- **Evidencia.** [Resultados por herramienta, tratamiento de hallazgos y checks obligatorios](../../../docs/evidencia/h6/SEGURIDAD.md).

## H6-JJC-02 · Recoger evidencia dinámica automatizada

**Estado** · Verificada el 11-dic-2026 en el despliegue compartido de Render. **Prioridad** · P1. **Corte** · T−2.

- **Resultado.** Informe ZAP Baseline pasivo sobre un QA propio.
- **Alcance autorizado por David.** SPA `e7947a8` y backend `520119e`. Navegación pública de solo lectura por rutas seleccionadas.
- **Resultado.** Tres pantallas y la consulta de salud respondieron HTTP 200. ZAP identificó dos tipos de alerta media en las cabeceras de la SPA. Repetir la verificación cuando se despliegue una corrección.
- **Aceptación.** Informe conservado con rutas y alcance. Cuando se corrige un hallazgo confirmado, se adjunta segunda ejecución. Los controles funcionales se cotejan con JLL-01.
- **Evidencia.** [Alcance y conclusiones](../../../docs/evidencia/h6/SEGURIDAD.md#zap-pasivo) · [Informe sanitizado por ruta](../../../docs/evidencia/h6/ZAP-JJC-02.json).
