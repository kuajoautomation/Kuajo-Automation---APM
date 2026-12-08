# 11 · Proceso de aprendizaje y uso de IA generativa

Documentación pedida en las *Indicaciones de documentación: análisis y reflexión sobre el proceso de aprendizaje* (APM 2026-2), que vale el 20 % de la nota (15 % el uso de IA generativa).

| Archivo | Contenido |
|:--|:--|
| [`Reflexiones_Kuajo_APM_2026-2.pdf`](Reflexiones_Kuajo_APM_2026-2.pdf) | Documento entregado en Classroom: reflexión grupal y reflexiones individuales de los seis integrantes |
| [`prompts/`](prompts) | Ejemplos de instrucciones usadas con IA generativa para actualizar la página y el README |

## Contenido del documento

| Ítem | Aspecto | Carácter | Dónde está |
|:--:|:--|:--|:--|
| 1 | Gestión del proyecto | Grupal | PDF, página 1 |
| 2 | Trabajo colaborativo | Grupal | PDF, página 1 |
| 3 | Proceso de aprendizaje | Individual | PDF, páginas 2 a 5 |
| 4 | Uso de IA generativa en el proyecto y en el aprendizaje | Grupal e individual | PDF, páginas 1 a 5 |
| 5 | Recomendaciones para futuros trabajos ABP | Individual | PDF, páginas 2 a 5 |

## Uso de IA generativa: síntesis del equipo

| Aspecto | Síntesis | Ejemplo o evidencia |
|:--|:--|:--|
| **Herramientas utilizadas** | Claude (principalmente Claude Opus 5.5, con razonamiento medio y alto) y ChatGPT (incluido GPT Sol, con razonamiento medio). | Cada integrante eligió la herramienta según la tarea; Juan Ángel trabajó el SCADA con ChatGPT y Duván el MES/ERP sobre todo con Claude. |
| **Ámbitos de aplicación** | Gemelo digital en NX MCD, SCADA en Node-RED, integración con MES/ERP, simulación en Tecnomatix y RobotStudio, control PLC, gestión del proyecto y documentación técnica (informes, diagramas y gráficos). | También se usó para el aprendizaje autónomo de herramientas que el equipo no dominaba. |
| **Propósitos y formas de utilización** | Aprender software, explorar alternativas, generar y depurar código, revisar configuraciones y compatibilidad, formular pruebas y entender errores de integración. La forma más útil fue pedir ayuda sobre un problema acotado y pedir explicaciones a medida que se avanzaba. | En Tecnomatix se pidió orientación concreta sobre la operación que había que realizar en el software. |
| **Alcance de sus aportes** | La IA orientó qué revisar, propuso código, pantallas y composiciones visuales, y agilizó la búsqueda. Las decisiones de diseño, el contrato de señales y tags, las pruebas en los simuladores y la aceptación de cada cambio fueron del equipo. | En NX, la IA orientó la revisión de la caja que debía desaparecer de la banda al confirmar el pick; Ian reprodujo el problema, probó el cambio en el simulador y comprobó el efecto. |
| **Verificación y validación** | Cada sugerencia se contrastó con una prueba o con los datos del proyecto antes de incorporarla: ensayos en los simuladores (NX y RobotStudio), comparación con los tags acordados y con lo observado en los otros portátiles, y revisión de cifras, escalas y relaciones en figuras y gráficos. | En el MES, la lógica de los indicadores se contrastó con conteos, tiempos de ciclo y el tablero para distinguir el rendimiento medido del ajuste académico del demostrador. |
| **Fortalezas y limitaciones** | Fortalezas: rapidez para formular preguntas, probar alternativas, aprender lenguajes nuevos y conectar aplicaciones por API. Limitaciones: propuestas incompatibles con el proceso, inconsistencias con los datos del caso y respuestas con errores que necesitaban ajustes. | En el SCADA, algunas pantallas funcionaban técnicamente pero comunicaban estados que las señales disponibles no permitían confirmar; se reorganizaron y se retiraron indicadores sin evidencia. |
| **Impacto en el aprendizaje** | Pasar de la duda a una prueba concreta y entender por qué funcionaba una solución. El criterio de ingeniería fue necesario para decidir qué aceptar, modificar o descartar, y para justificar cada cambio ante el equipo. | La IA permitió avanzar más rápido y hacer mejores preguntas; el aprendizaje principal fue poder argumentar y comprobar cada cambio. |

## Dónde se presenta

- **Página web:** sección [Proceso de aprendizaje y trabajo en equipo](https://kuajoautomation.github.io/Kuajo-Automation---APM/#aprendizaje), con la tabla de los 7 aspectos, la reflexión grupal y las seis reflexiones individuales.
- **Repositorio:** este documento y el [README principal](../README.md#proceso-de-aprendizaje-y-uso-de-ia-generativa).
