# FEAT-15 — Revisión de seguridad del pipeline

Responsable: Juan José Cano Vasquez. Corte: 07-dic-2026, America/Lima.
Rama de código: `feat/TEC-INFRA-seguridad-pipeline` en backend y frontend.
Estado: **T1–T4 implementadas, revisadas y fusionadas en `develop` en backend y frontend.** Los PR y las ejecuciones premerge y postmerge finalizaron correctamente. Falta confirmar si Gitleaks y Trivy están configurados como obligatorios en la protección actual de `develop`.

## Ejecuciones iniciales (antes de completar T4)

| Repositorio | PR | Ejecución de seguridad | Resultado observado |
|---|---:|---:|---|
| Backend | [#98](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/pull/98) | [45941230331](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/actions/runs/45941230331) | Jobs verdes. Gitleaks: 0 hallazgos. Trivy: 11 HIGH y 7 CRITICAL en librerías Java; el reporte se descargó como artefacto `trivy-backend-45941230331-1` (ID `15172716643`). |
| Frontend | [#29](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/pull/29) | [45945578698](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/actions/runs/45945578698) | Jobs verdes. Gitleaks: 0 hallazgos. CodeQL y revisión de dependencias terminaron correctamente. |

En esas ejecuciones iniciales, los checks omitidos de deploy, smoke y E2E tenían
condiciones de ejecución; `skipped` no se interpretó como prueba funcional. Los
resultados posteriores a T4 se registran en la verificación de PR fusionados.

## PR fusionados y verificación final

| Repositorio | Fusión en `develop` | SHA del PR / merge commit | CI del PR / seguridad del PR | CI postmerge / seguridad postmerge |
|---|---|---|---|---|
| Backend [#98](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/pull/98) | 06-dic-2026 | PR `674caafc6d3af45bb10488de1ff2d25f3ed38527`<br>merge `1cfa3a775b2f9dda0e58f38e27552df5a252f7d0` | [CI #443](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/actions/runs/46091363843) y [Seguridad #11](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/actions/runs/46091363899): ambos exitosos | [CI #457](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/actions/runs/47711071762) y [Seguridad #12](https://github.com/Taller-SW-Web/Modulo-de-Seguridad-Backend/actions/runs/47711071753): exitosos. CI #457 incluye build/pruebas, imagen, deploy a Render, smoke y E2E. En `push`, los jobs exclusivos de PR se omitieron según sus condiciones. |
| Frontend [#29](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/pull/29) | 28-nov-2026 | PR `f2a147c7de90b69c13daaf2c8a5f19d88229c34d`<br>merge `1464496ae03a6a3d00bd6c48e18dcfea5da38651` | [CI #96](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/actions/runs/46081638735) y [Seguridad #5](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/actions/runs/46081638709): ambos exitosos | [CI #97](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/actions/runs/46087951663) y [Seguridad #6](https://github.com/Taller-SW-Web/G7-Modulo-de-Seguridad-Frontend/actions/runs/46087951658): ambos exitosos. |

El backend se fusionó con aprobación y checks aprobados. El PR frontend también
fue aprobado y fusionado. Los títulos originales de ambos PR conservan la
referencia T1–T2, aunque el trabajo incorporado en los PR cubrió T1–T4.

En backend, Maven Central devolvió HTTP 429 durante la resolución de Gradle. La
ejecución guardó caché; al reintentar, Gradle la restauró y el check pasó. La
construcción Docker también pasó con reintentos en la precarga y en `bootJar`.

## Política T4

- **Fallan según la política del workflow backend:** el destino/build/pruebas
  existentes; cualquier secreto nuevo detectado por Gitleaks; y vulnerabilidades
  Trivy `HIGH` o `CRITICAL` de la imagen, salvo excepción acotada, justificada y
  con vencimiento.
- **Fallan según la política del workflow frontend:** destino/build/pruebas y
  cualquier secreto detectado por Gitleaks.
- **Solo informan:** hallazgos CodeQL, Dependency Review y Trivy `MEDIUM`, `LOW`
  o `UNKNOWN`. Se revisan antes del merge cuando afectan código o dependencias
  del cambio.

Un estado verde significa que el job terminó; no significa que el reporte no
tenga hallazgos. La política está descrita en el `.github/CI.md`
de cada repositorio de código. Para que GitHub bloquee técnicamente el merge,
un administrador debe agregar los checks Gitleaks del backend/frontend y Trivy
del backend a la protección de `develop`. La captura de la vista del PR #108
mostró una aprobación obligatoria y checks requeridos de destino/build, pero no
mostró Gitleaks o Trivy como checks requeridos. Falta confirmar en Settings →
Rules/Branches si un administrador agregó estos checks después de esa captura.
Hasta verificarlo, no se afirma que los checks de seguridad sean condiciones de
merge en GitHub.

## Decisión de los hallazgos altos y críticos del reporte del backend

| CVE | Paquete/version observada | Severidad en el artefacto | Decisión T4 |
|---|---|---|---|
| CVE-2026-89407, CVE-2026-89425 | Jackson Core 2.21.4 | HIGH | Corregir actualizando Jackson a 2.21.7. |
| CVE-2026-68497, CVE-2026-91776, CVE-2026-91777 | Jackson Databind 2.21.4 | HIGH | Corregir actualizando Jackson Databind a 2.21.7. |
| CVE-2026-63337, CVE-2026-69219, CVE-2026-69220, CVE-2026-75516 | RabbitMQ AMQP client 5.25.0 | HIGH | Corregir actualizando el cliente a 5.38.0. |
| CVE-2026-55276, CVE-2026-65182, CVE-2026-65637, CVE-2026-65905, CVE-2026-68525 | Tomcat 10.1.55 | CRITICAL | Corregir actualizando Tomcat a 10.1.62. |
| CVE-2026-53404 | Tomcat 10.1.55 | HIGH | Corregir con la misma actualización a 10.1.62. |
| CVE-2026-54291 | PostgreSQL JDBC 42.7.11 | HIGH | Corregir actualizando el driver a 42.7.12. |
| CVE-2026-47884 | Spring Web MVC 6.2.19 | CRITICAL en Trivy; advisory Spring: MEDIUM | Justificación temporal: el advisory requiere `XsltView`, un mapping `/**` que resuelva una vista y que no se especifique su nombre. El código actual es API REST y no define `XsltView` ni resolución de vistas. No se ignora globalmente: vence 2027-02-27 en `.trivyignore`. |
| CVE-2026-47890 | Spring Web MVC 6.2.19 | CRITICAL en Trivy; advisory Spring: LOW | Justificación temporal: requiere SSE con fragmentos de vista y datos controlados por atacante. El backend no implementa SSE de fragmentos. Vence 2027-02-27 en `.trivyignore`. |
| CVE-2026-59901 | Netty Codec 4.1.135.Final | HIGH en el escaneo local posterior | Corregir actualizando la línea Netty a 4.2.21.Final, que cumple la versión corregida publicada para el hallazgo. |
| CVE-2026-75595 | Netty Handler 4.1.135.Final | CRITICAL en el escaneo local posterior | Corregir actualizando la línea Netty a 4.2.21.Final, que cumple la versión corregida publicada para el hallazgo. |

La clasificación del proveedor y la severidad del escáner se conservan ambas:
la diferencia de severidad no elimina el registro ni la reevaluación. El código
de producción no se modificó para falsear o suprimir resultados; el ignore solo
cubre esos dos CVE concretos y expirables.

## Cambios de T4 y límites de verificación

- El backend fija versiones del BOM de Spring Boot para Jackson, RabbitMQ, Tomcat,
  PostgreSQL y Netty; el job de Trivy falla ante HIGH/CRITICAL y el de Gitleaks
  ante secretos detectados. Las dos excepciones se registran en `.trivyignore`
  con vencimiento. Netty se actualizó a 4.2.21.Final al aparecer dos hallazgos
  en la base de vulnerabilidades más reciente.
- Frontend y backend documentan en `.github/CI.md` qué jobs bloquean y cuáles
  informan.
- Validación local posterior a las actualizaciones: JDK 21.0.12.1,
  `gradlew.bat --no-daemon --console=plain clean build` terminó `BUILD SUCCESSFUL`,
  1220 pruebas, 0 fallos, 0 errores y 0 omitidas.
- `docker build --pull --tag auth-service:feat15-t4 .` terminó correctamente;
  digest local `sha256:a458177c8fd47587e5f91484ebfd5816c1db72ecf9d1113d68bd0ad49a2b165b`.
  Trivy 0.76.2, con base actualizada, escaneó la imagen con severidad
  `HIGH,CRITICAL` y `--exit-code 1`: 0 hallazgos bloqueantes, 2 CVE suprimidos
  exactamente por `.trivyignore` (CVE-2026-47884 y CVE-2026-47890).
- La CI de PR #98 validó su SHA final antes del merge; el run postmerge #457
  también completó exitosamente el build, deploy y pruebas en `develop`.
- Tras los HTTP 429 de Maven Central, el Dockerfile añade tres intentos de
  resolución Gradle y `bootJar`, con esperas de 20/40 s. La imagen reconstruida
  localmente terminó `BUILD SUCCESSFUL`, digest
  `sha256:408c4cc368116c6440d424464d5e732d04967f356d7f9ad513c69fb2f67dcbf2`.
  Trivy 0.76.2 volvió a reportar 0 HIGH/CRITICAL activos y solo los dos CVE
  Spring ya justificados y expirables.
- En la ejecución CI `45952041008`, el job E2E falló antes de lanzar Playwright
  por un error transitorio de resolución Gradle (versiones vacías para Spring
  Boot y Lombok). En la revalidación final del SHA de PR #98, E2E pasó; no se
  requirió un cambio funcional de la aplicación.
- La primera ejecución del job `Dependencias / Gradle` para el SHA final volvió
  a recibir HTTP 429. El reintento restauró la caché y pasó. Los PR #98 y #29
  quedaron fusionados con sus checks exitosos.
- El PR de documentación #122 se fusionó antes del merge de backend #98; por
  eso, esta actualización sincroniza el tablero y la evidencia con el cierre
  posterior del backend.
- No se conectó a Supabase ni se alteró configuración de despliegue.
