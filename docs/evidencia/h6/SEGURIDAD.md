# H6 · Seguridad y CI — Juan José Cano

## H6-JJC-01 · Informe de controles estáticos

**9 de diciembre de 2026 (Lima).** Se revisaron los informes de seguridad de los PR integrados y sus ejecuciones posteriores en `develop`. El informe queda listo para DAV-05. David debe cotejar las dos versiones con las del candidato final y, si alguna cambia, identificar la ejecución correspondiente. [Tablero de David](../../../tareas/hito-6/luis-morales/TAREAS.md)

| Componente | Versión revisada en el PR | Versión integrada en `develop` |
|---|---|---|
| Backend | [PR #109](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/pull/109) · [`822f452`](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/commit/822f452859b338a02451bf307cb07e284097f32e) | [`e394b2b`](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/commit/e394b2bd0134c2cfb1f92194b09606b617882ad9) |
| Frontend | [PR #34](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/pull/34) · [`b54f4b4`](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/commit/b54f4b4f559924327fba55891eff58c4f73f6c10) | [`ecd2f5d`](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/commit/ecd2f5deef58ae7ed5e57b840a020df431d631ac) |

En cada repositorio, `git rev-parse '<sha-del-pr>^{tree}' '<sha-del-merge>^{tree}'` devolvió el mismo árbol para ambos commits. Los resultados del PR corresponden al contenido integrado. El resultado de cada ejecución posterior se registra por separado.

### Resultados por herramienta

| Control | Backend · PR #109 | Frontend · PR #34 |
|---|---|---|
| CodeQL | **1 alerta** de protección CSRF deshabilitada en Spring. Se detalla su seguimiento debajo. [SARIF Java](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/actions/runs/48466135841/artifacts/16362134214) | **0 alertas** en el análisis JavaScript/TypeScript. [SARIF frontend](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/actions/runs/47751944625/artifacts/16030720402) |
| Gitleaks | **0 detecciones** en los cambios examinados. [SARIF backend](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/actions/runs/48466135841/artifacts/16364255368) | **0 detecciones** en los cambios examinados. [SARIF frontend](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/actions/runs/47751944625/artifacts/16030536873) |
| Dependency Review | **0 dependencias vulnerables** notificadas en los cambios del PR. El envío del snapshot de Gradle terminó correctamente. [Revisión backend](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/actions/runs/48466135841/job/148878727236) | **0 dependencias vulnerables** notificadas en los cambios del PR. [Revisión frontend](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/actions/runs/47751944625/job/146406573663) |
| Trivy | **0 HIGH y 0 CRITICAL activos** en la imagen con las excepciones vigentes. [Informe de imagen](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/actions/runs/48466135841/artifacts/16363012975) | No aplica al workflow frontend, que no escanea una imagen Docker. [Workflow ejecutado](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/actions/runs/47751944625) |

**Tratamiento de la alerta de CodeQL.** La regla `java/spring-disabled-csrf-protection` señala la desactivación de CSRF en `SeguridadConfig.java`. La misma configuración establece sesiones sin estado y deshabilita HTTP Basic y el login por formulario. Queda abierta para revisión del equipo backend la comprobación de si algún endpoint que modifica estado acepta credenciales que el navegador envía automáticamente. Esta evidencia no registra una excepción aprobada. [Configuración revisada](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/blob/822f452859b338a02451bf307cb07e284097f32e/src/main/java/com/marketplace/auth_service/configuration/SeguridadConfig.java#L118-L122)

**Alcance.** Dependency Review compara los cambios del PR y opera en modo de advertencia en ambos repositorios. Gitleaks cubre el rango de commits examinado. Trivy conserva las excepciones temporales `CVE-2026-47884` y `CVE-2026-47890`, que deben revisarse antes del 27-feb-2027. [Excepciones en la versión analizada](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/blob/822f452859b338a02451bf307cb07e284097f32e/.trivyignore)

### Resultado posterior al merge

- **Backend.** El envío de dependencias Gradle terminó correctamente. CodeQL falló antes de producir el SARIF porque Maven Central respondió HTTP 429 durante la resolución de dependencias de compilación. Gitleaks, Dependency Review y Trivy solo se ejecutaron en el PR. Queda pendiente una ejecución exitosa de CodeQL sobre el commit integrado si se requiere acreditar el evento `push` en verde. [Ejecución del merge](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/actions/runs/48467841034) · [Log de CodeQL](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/actions/runs/48467841034/job/148884294607)
- **Frontend.** CodeQL terminó correctamente con **0 alertas** en el SARIF del merge. Gitleaks y Dependency Review se ejecutaron en el PR. [Ejecución del merge](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/actions/runs/47984344329) · [SARIF del merge](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/actions/runs/47984344329/artifacts/16132479653)

### Checks obligatorios de `develop`

Se consultó la configuración efectiva de ambas ramas en GitHub. Los cuatro contextos que figuraban como obligatorios eran los siguientes. Ninguno de los jobs de seguridad aparecía en esa lista.

| Rama protegida | Contextos requeridos para fusionar |
|---|---|
| [Backend · configuración de develop](https://api.github.com/repos/Taller-SW-Web/Modulo-de-Seguridad-Backend/branches/develop) | `Backend - build y pruebas`, `Backend - destino del PR` |
| [Frontend · configuración de develop](https://api.github.com/repos/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/branches/develop) | `Frontend - build y pruebas`, `Frontend - destino del PR` |

**Cómo repetir el cotejo.** Abrir las ejecuciones enlazadas para el SHA de cada componente. En los artefactos SARIF, contar los elementos de `runs[].results`. En Trivy, revisar la tabla final junto con el archivo de excepciones de ese SHA. Para Dependency Review, consultar el resultado de la comparación en el job. Para la protección de ramas, consultar `protection.required_status_checks.contexts` con acceso al repositorio. La configuración de ramas puede cambiar después de esta revisión.

### Ejecuciones anteriores que sirven de referencia para DAV-05

En backend, el CI posterior al merge del PR #110 completó el despliegue, smoke y E2E. En el merge posterior del PR #111, el workflow de seguridad terminó correctamente, pero el E2E contra el despliegue falló en dos intentos. En frontend, el CI del merge del PR #34 terminó correctamente. DAV-05 puede cotejar esas ejecuciones con la versión que elija para el ensayo. [Backend #110 · CI](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/actions/runs/47735708431) · [Backend #111 · seguridad](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/actions/runs/47983896416) · [Backend #111 · reintento de E2E](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/actions/runs/47983896475/attempts/2) · [Frontend #34 · CI](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/actions/runs/47984344258)

## Corrección de los cuatro hallazgos HIGH de la imagen del backend

El [run de FEAT-19](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/actions/runs/48343102081) falló al escanear la imagen. En local se reprodujeron cuatro HIGH en la base Temurin. El [PR #115](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/pull/115) fijó la base por digest y actualizó libc-bin, libc6, libc-gconv-modules-extra y locales a 2.43-2ubuntu2.8. Trivy 0.76.2 reportó cero HIGH y cero CRITICAL activos en la imagen corregida con las excepciones existentes.

El [segundo intento del workflow](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/actions/runs/48365812682/attempts/2) aprobó el escaneo de imagen del commit `7bf1277`. La corrección quedó integrada en `develop` en `9f6c367`.

Juan José pidió ajustes en las comprobaciones de CORS y cuota del [PR #109](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/pull/109). Tras los ajustes, revisó los checks y la [ejecución en Azure documentada por Sergio](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/pull/109#issuecomment-7574167537), con 279 respuestas 200 y 41 respuestas 429. Juan José aprobó el PR y el equipo lo fusionó en `develop`.

## Revisión de cierre del 11-dic-2026

El [PR documental #148](https://github.com/Taller-SW-Web/Modulo-de-Seguridad/pull/148) integró el informe de JJC-01 en `main` el 10 de diciembre. Desde ese informe, ambos repositorios incorporaron cambios en `develop`.

| Versión posterior al informe | Resultado comprobado en GitHub Actions |
|---|---|
| Backend · PR #116 · `520119e` | CodeQL Java y el envío de dependencias Gradle finalizaron correctamente. El CI aprobó la compilación, las pruebas y el E2E aislado. Falló el job de despliegue a Render y se omitieron el smoke y el E2E contra el despliegue. [Seguridad](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/actions/runs/48704978263) · [CI y despliegue](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/actions/runs/48704978297) |
| Frontend · PR #36 · `e7947a8` | CodeQL TypeScript y el CI finalizaron correctamente. [Seguridad](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/actions/runs/48475230165) · [CI](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/actions/runs/48475231316) |

Estas ejecuciones corresponden a eventos de `push`. Los controles exclusivos de PR se omitieron. Los conteos de hallazgos de la sección anterior corresponden a las versiones del informe original.

**Cotejo con Render.** David confirmó como Live la SPA `e7947a8` y el backend `520119e`. Coinciden con las versiones de la tabla anterior. El SHA desplegado se atribuye a su confirmación del panel. El fallo del job de despliegue y el resultado del control de salud en vivo quedan registrados como observaciones independientes.

## ZAP pasivo

**JJC-02 verificada el 11-dic-2026, de 22:14:06 a 22:14:23 (Lima).** David autorizó el despliegue compartido de Render. Se abrieron rutas elegidas individualmente en Edge mediante Playwright, con ZAP 2.17.1 como proxy local en modo seguro. Se permitió solo GET a las rutas seleccionadas y a los recursos estáticos de la SPA. El recorrido fue público, sin sesión, rastreadores, formularios enviados ni escaneo activo. APIM y servicios de otros módulos quedaron fuera del alcance. [Informe sanitizado de ZAP](ZAP-JJC-02.json)

| Servicio y SHA Live | Consulta | Resultado observado |
|---|---|---|
| SPA · `e7947a8` | `GET /login` | HTTP 200 · Iniciar sesión |
| SPA · `e7947a8` | `GET /recuperar-contrasena` | HTTP 200 · Recuperar contraseña |
| SPA · `e7947a8` | `GET /terminos` | HTTP 200 · Términos de uso |
| Backend · `520119e` | `GET /actuator/health` | HTTP 200 · estado `UP` |

**Resultado.** La cola del análisis pasivo terminó en cero. ZAP registró **2 tipos de alerta media**, cada uno en las tres respuestas HTML de la SPA. Se comprobó en las cabeceras guardadas la ausencia de `Content-Security-Policy` (regla 10038) y de protección contra la inclusión en marcos (regla 10020). Corresponde revisar las cabeceras que entrega el sitio estático, incluida la directiva `frame-ancestors`. Si el equipo aplica una corrección, repetir las tres consultas y adjuntar la segunda ejecución.

También hubo 10 observaciones informativas sobre caché y detección de aplicación web moderna (reglas 10015, 10050 y 10109). No hubo alertas altas en el tráfico observado ni alertas en la respuesta de salud. La cobertura del backend se limita a esa respuesta. El detalle por regla, URL y número de apariciones está en el informe enlazado.
