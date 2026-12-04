# H6 · Juan José Cano Vasquez

Verificaciones de desarrollo seguro y evidencias de CI.

[Tablero general](../README.md) · [Plan H6](../../../plan/hito-6/README.md) · [Registro de evidencias](../../../docs/evidencia/h6/README.md)

## H6-JJC-01 · Verificar controles estáticos de CI

**Estado** · Pendiente. **Prioridad** · P1. **Corte** · Primera revisión T−5 · candidato T−2.

- **Resultado.** Ejecución reproducible de CodeQL, Gitleaks, revisión de dependencias y Trivy.
- **Dependencia.** Candidato de DAV-05, acceso a CI y revisión del PR #98.
- **Primer paso.** Identificar workflows y checks activos en las ramas del candidato.
- **Aceptación.** Informe por herramienta con ejecución, SHA y tratamiento de hallazgos. Cada check indicado como obligatorio está comprobado en GitHub.
- **Evidencia.** Links a ejecuciones y artefactos de CI, estado del PR #98.

## H6-JJC-02 · Recoger evidencia dinámica automatizada

**Estado** · Pendiente. **Prioridad** · P1. **Corte** · T−2.

- **Resultado.** Informe ZAP Baseline pasivo sobre un QA propio.
- **Dependencia.** QA disponible de DAV-01 y candidato identificable.
- **Primer paso.** Confirmar las URLs de QA y preparar ejecución pasiva conforme a la documentación oficial de ZAP.
- **Aceptación.** Informe conservado con rutas y alcance. Cuando se corrige un hallazgo confirmado, se adjunta segunda ejecución. Los controles funcionales se cotejan con JLL-01.
- **Evidencia.** Informe sanitizado, SHA, entorno y fecha.
