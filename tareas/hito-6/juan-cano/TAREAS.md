# H6 · Juan José Cano Vasquez

Verificaciones de desarrollo seguro y evidencias de CI.

[Tablero general](../README.md) · [Plan H6](../../../plan/hito-6/README.md) · [Registro de evidencias](../../../docs/evidencia/h6/README.md)

## H6-JJC-01 · Verificar controles estáticos de CI

**Estado** · Informe completado para las versiones revisadas. Pendiente de cotejo con el candidato de DAV-05. **Prioridad** · P1. **Corte** · Primera revisión T−5 · candidato T−2.

- **Resultado.** Ejecución reproducible de CodeQL, Gitleaks, revisión de dependencias y Trivy.
- **Dependencia.** DAV-05 confirma los SHA del candidato final. El informe identifica los SHA integrados en `develop` y los artefactos correspondientes.
- **Verificación realizada.** Se revisaron los reportes del PR #109 de backend y del PR #34 de frontend, sus ejecuciones tras el merge y los checks obligatorios de ambas ramas `develop`.
- **Aceptación.** Informe por herramienta con ejecución, SHA y tratamiento de hallazgos. Cada check indicado como obligatorio está comprobado en GitHub.
- **Evidencia.** [Resultados por herramienta, tratamiento de hallazgos y checks obligatorios](../../../docs/evidencia/h6/SEGURIDAD.md).

## H6-JJC-02 · Recoger evidencia dinámica automatizada

**Estado** · Bloqueada por disponibilidad de QA. **Prioridad** · P1. **Corte** · T−2.

- **Resultado.** Informe ZAP Baseline pasivo sobre un QA propio.
- **Dependencia.** URL y autorización del entorno QA de DAV-01, más un candidato identificable. Las URLs Render disponibles en evidencias anteriores no están designadas como QA.
- **Primer paso.** Confirmar las URLs de QA y preparar ejecución pasiva conforme a la documentación oficial de ZAP.
- **Aceptación.** Informe conservado con rutas y alcance. Cuando se corrige un hallazgo confirmado, se adjunta segunda ejecución. Los controles funcionales se cotejan con JLL-01.
- **Evidencia.** [Estado de preparación y datos pendientes](../../../docs/evidencia/h6/SEGURIDAD.md); al habilitar QA, adjuntar informe sanitizado, SHA, entorno y fecha.
