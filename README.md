<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="web/public/brand/kuajo-horizontal-negative.svg">
  <img src="web/public/brand/kuajo-horizontal.svg" alt="Kuajo Automation" width="360">
</picture>

### Conectamos cada lote con cada decisión

**Transformación Digital Industrial de la línea de yogures de Lácteos Pomar · planta Cajicá**

Proyecto integrador · Automatización de Procesos de Manufactura 2026-2 · Universidad Nacional de Colombia · Equipo 2

[![Página web](https://img.shields.io/badge/P%C3%A1gina_web-en_l%C3%ADnea-0E5A52?style=for-the-badge&logo=githubpages&logoColor=white)](https://kuajoautomation.github.io/Kuajo-Automation---APM/)
[![Video final](https://img.shields.io/badge/Video_final-YouTube-FF0000?style=for-the-badge&logo=youtube&logoColor=white)](https://youtu.be/vqcMuYr6W1k)
[![Video intermedio](https://img.shields.io/badge/Video_intermedio-YouTube-B00000?style=for-the-badge&logo=youtube&logoColor=white)](https://www.youtube.com/watch?v=E6pVgTWkzJ8)
[![Informe final](https://img.shields.io/badge/Informe_final-Word-2B579A?style=for-the-badge&logo=microsoftword&logoColor=white)](13_informes/Informe_Kuajo_APM_2026-2_Linea1_Yogures_Final.docx)
[![Excel PM4R](https://img.shields.io/badge/Planeaci%C3%B3n_PM4R-Excel-217346?style=for-the-badge&logo=microsoftexcel&logoColor=white)](05_pm4r/Planeacion_PM4R_Kuajo_Pomar_Final.xlsx)
[![MES](https://img.shields.io/badge/MES-en_la_nube-C8D94A?style=for-the-badge)](https://kuajo-apm.alwaysdata.net/mes/)
[![ERP](https://img.shields.io/badge/ERP-en_la_nube-C8D94A?style=for-the-badge)](https://kuajo-apm.alwaysdata.net/erp/)

[![Publicación](https://github.com/kuajoautomation/Kuajo-Automation---APM/actions/workflows/deploy-pagina.yml/badge.svg)](https://github.com/kuajoautomation/Kuajo-Automation---APM/actions/workflows/deploy-pagina.yml)
![ISA-95](https://img.shields.io/badge/ISA--95-integraci%C3%B3n_OT%2FIT-0E5A52)
![ISA-88](https://img.shields.io/badge/ISA--88-recetas_por_lotes-0E5A52)
![ISA-101](https://img.shields.io/badge/ISA--101-HMI-0E5A52)
![PM4R](https://img.shields.io/badge/PM4R-BID-0E5A52)

</div>

> [!NOTE]
> **Caso académico.** Lácteos Pomar es una empresa real usada como referencia de escala y portafolio. Los problemas, indicadores y datos operativos son supuestos del curso.
>
> **Estimaciones preliminares.** Las metas de proceso y las cifras financieras son estimaciones basadas en cálculos preliminares, con datos supuestos del caso académico. Se confirmarán con la medición de la línea base y con cotizaciones. El cálculo completo está en el [informe final](13_informes/Informe_Kuajo_APM_2026-2_Linea1_Yogures_Final.docx) y en el [libro de planeación](05_pm4r/Planeacion_PM4R_Kuajo_Pomar_Final.xlsx) (anexo A); el [resumen de estimaciones](05_pm4r/Resumen_Estimaciones_Kuajo.xlsx) indica de qué hoja y celda sale cada cifra.

---

## Contenido

1. [Entrega final en un vistazo](#entrega-final-en-un-vistazo)
2. [Videos](#videos)
3. [Resumen ejecutivo](#resumen-ejecutivo)
4. [Equipo](#equipo)
5. [Cliente y problema](#cliente-y-problema)
6. [Planta y líneas de producción](#planta-y-líneas-de-producción)
7. [Situación actual y VSM](#situación-actual-y-vsm)
8. [Solución propuesta](#solución-propuesta)
9. [Recetas e ISA-88](#recetas-e-isa-88)
10. [Arquitectura ISA-95 y red OT/IT](#arquitectura-isa-95-y-red-otit)
11. [Instrumentación y P&ID](#instrumentación-y-pid)
12. [Simulación en Tecnomatix](#simulación-en-tecnomatix)
13. [Demostrador: tres portátiles y la nube](#demostrador-tres-portátiles-y-la-nube)
14. [Planeación PM4R](#planeación-pm4r)
15. [Evaluación financiera](#evaluación-financiera)
16. [Oferta comercial y líneas 2 y 3](#oferta-comercial-y-líneas-2-y-3)
17. [Estado por módulo](#estado-por-módulo)
18. [Proceso de aprendizaje y uso de IA generativa](#proceso-de-aprendizaje-y-uso-de-ia-generativa)
19. [Conclusiones](#conclusiones)
20. [Entregables y enlaces](#entregables-y-enlaces)
21. [Organización del repositorio](#organización-del-repositorio)
22. [Página web: publicación y desarrollo](#página-web-publicación-y-desarrollo)

---

## Entrega final en un vistazo

Cada criterio de la [rúbrica de la sustentación final](00_curso/Rubrica_APM_2026-2_Sustentacion_Final.pdf) y dónde está su evidencia:

| Criterio | Evidencia principal | Dónde |
|:--|:--|:--|
| **Video YouTube** | Sustentación de 41 min con los 6 integrantes, animación del gemelo y demostración integrada | [youtu.be/vqcMuYr6W1k](https://youtu.be/vqcMuYr6W1k) |
| **Sitio web** | Todo el proyecto con imágenes, videos cortos por módulo y descargas | [Página web](https://kuajoautomation.github.io/Kuajo-Automation---APM/) |
| **Análisis y reflexión del aprendizaje** | Reflexión grupal, 6 reflexiones individuales y uso de IA en 7 aspectos | [`11_aprendizaje/`](11_aprendizaje) · [web](https://kuajoautomation.github.io/Kuajo-Automation---APM/#aprendizaje) |
| **Transformación digital industrial** | Arquitectura ISA-95, red OT/IT, ISA-88, P&ID y propuesta de valor | [`01_proceso`](01_proceso) · [`02_isa88`](02_isa88) · [`03_isa95`](03_isa95) |
| **Gestión y evaluación de la producción** | VSM antes y después, KPIs (OEE, takt, throughput, MLT) y Tecnomatix con 65 corridas | [`04_produccion`](04_produccion) · [`12_tecnomatix`](12_tecnomatix) |
| **Planeación y evaluación de proyectos** | EDT, cronograma, presupuesto detallado, FOB, transporte e importación, rentabilidad y oferta | [`05_pm4r`](05_pm4r) |
| **Celda robotizada · Portátil 2** | Selección y dimensionamiento, RobotStudio, RAPID y riesgos | [`10_robotstudio`](10_robotstudio) · [`Seleccion_Robots_Kuajo.xlsx`](05_pm4r/Seleccion_Robots_Kuajo.xlsx) |
| **Digital Factory NX · Portátil 1** | Gemelo de la línea 1 con 34 señales OPC DA (14 sensores, 17 actuadores, 3 de simulación) y 3 recetas | [`06_gemelo_nx`](06_gemelo_nx) · [`09_video_gemelo`](09_video_gemelo) |
| **PLC Logix Emulate · Portátil 1** | GRAFCET en tres niveles, conversión a Ladder y validación PLC–NX | [`07_plc`](07_plc) |
| **SCADA Node-RED · Portátil 3** | HMI ISA-101 con estados, lotes, recetas, alarmas, tendencias e indicadores del MES | [`08_nodered`](08_nodered) · [flujo PC3](mes/integrations/Kuajo_P3_Deltas_Enlace_MES.json) |
| **Comunicaciones industriales** | OPC DA, EtherNet/IP, OPC UA, MQTT y HTTPS; START/STOP observable en NX y ABB | [Contrato de señales](mes/integrations/Contrato_Senales_Topicos_Kuajo_L1.pdf) · [guía V3](15_guias/Guia_Implementacion_Kuajo_V3.pdf) |
| **Valor agregado** | MES y ERP funcionales en la nube, integrados con el banco | [`mes/`](mes) · [`erp/`](erp) · [MES](https://kuajo-apm.alwaysdata.net/mes/) · [ERP](https://kuajo-apm.alwaysdata.net/erp/) |

---

## Videos

<div align="center">

<a href="https://youtu.be/vqcMuYr6W1k"><img src="https://img.youtube.com/vi/vqcMuYr6W1k/hqdefault.jpg" width="49%" alt="Video de la sustentación final"></a>
<a href="https://www.youtube.com/watch?v=E6pVgTWkzJ8"><img src="https://img.youtube.com/vi/E6pVgTWkzJ8/hqdefault.jpg" width="49%" alt="Video de la entrega intermedia"></a>

**Sustentación final** (8 dic. 2026, 41 min) · **Entrega intermedia** (12 oct. 2026)

</div>

**Capítulos del video final**

| Tiempo | Parte | Tiempo | Parte |
|:--:|:--|:--:|:--|
| [0:09](https://youtu.be/vqcMuYr6W1k?t=9) | Empresa, caso y alcance | [18:09](https://youtu.be/vqcMuYr6W1k?t=1089) | Robots ABB y RobotStudio |
| [1:55](https://youtu.be/vqcMuYr6W1k?t=115) | Arquitectura ISA-95 e ISA-88 | [21:43](https://youtu.be/vqcMuYr6W1k?t=1303) | SCADA y Node-RED |
| [6:25](https://youtu.be/vqcMuYr6W1k?t=385) | Producción y VSM | [23:25](https://youtu.be/vqcMuYr6W1k?t=1405) | MES y ERP |
| [8:26](https://youtu.be/vqcMuYr6W1k?t=506) | Simulación en Tecnomatix | [24:42](https://youtu.be/vqcMuYr6W1k?t=1482) | Planeación PM4R y finanzas |
| [9:51](https://youtu.be/vqcMuYr6W1k?t=591) | Gemelo NX MCD | [27:36](https://youtu.be/vqcMuYr6W1k?t=1656) | Animación del gemelo |
| [11:48](https://youtu.be/vqcMuYr6W1k?t=708) | GRAFCET | [28:41](https://youtu.be/vqcMuYr6W1k?t=1721) | Demostración integrada |
| [14:20](https://youtu.be/vqcMuYr6W1k?t=860) | Ladder en Studio 5000 | [40:31](https://youtu.be/vqcMuYr6W1k?t=2431) | Conclusiones |

Videos cortos por módulo (en [`14_presentacion/media`](14_presentacion/media)): [planta en NX](14_presentacion/media/nx_planta.mp4) · [línea de vasos](14_presentacion/media/nx_vasos.mp4) · [línea de botellas](14_presentacion/media/nx_botellas.mp4) · [ensayo PLC–NX](14_presentacion/media/ensayo_plc_nx.mp4) · [RobotStudio](14_presentacion/media/robotstudio.mp4) · [Tecnomatix](14_presentacion/media/tecnomatix.mp4) · [demostración integrada](14_presentacion/media/demo_en_vivo.mp4) · [gemelo completo (OBS)](09_video_gemelo/Kuajo_Gemelo_Digital.mp4)

---

## Resumen ejecutivo

**Kuajo Automation S.A.S.** es un integrador B2B de automatización para la industria láctea. Integramos proceso, PLC, SCADA, MES y ERP bajo **ISA-95** e **ISA-88**.

Lácteos Pomar debe producir **20 % más** en su línea de yogures para cumplir un contrato nuevo, sin construir otra planta. Proponemos automatizar la línea 1 con:

- recetas ISA-88,
- un MES integrado con SAP (en el banco académico: MES y ERP propios de Kuajo, en la nube),
- inspección automática,
- una celda robotizada de fin de línea (2 deltas ABB IRB 360-3/1130 y un paletizador IRB 460),
- y comisionamiento virtual con gemelo digital.

Con esto, estimamos que la línea pasaría de **43.700 a ≈ 52.400 kg/día** sin comprar equipos de proceso nuevos.

<div align="center">

| | Hoy | Meta estimada |
|:--|:--:|:--:|
| **OEE de la llenadora de vasos** | 55,4 % | **≈ 78 %** |
| **Producción de la línea (kg/día)** | 43.700 | **≈ 52.400** |
| **Cumplimiento de la demanda** | 83,4 % | **≈ 100 %** |
| **Trazabilidad de un lote (recall)** | 6 h | **< 30 min** |
| **Cambio de receta Y2 → Y1** | 90 min | **≈ 35 min** |
| **Rechazo por peso o sellado** | 3 % | **≈ 1 %** |
| **Operarios de fin de línea por día** | 8 | **2** |
| **Rezago de los KPIs** | 7 días | **En línea** |

| Precio Fase 1 | VPN (TIO 13,7 %) | TIR | Recuperación | Beneficio/costo |
|:--:|:--:|:--:|:--:|:--:|
| **≈ $8.500 M** · ≈ US$2,6 M | **≈ $15.000 M** | **≈ 49 %** | **≈ 2,2 años** | **≈ 2,6** |

<sub>Cifras preliminares redondeadas. ¿De dónde sale cada una? → [Resumen de estimaciones (Excel)](05_pm4r/Resumen_Estimaciones_Kuajo.xlsx)</sub>

</div>


---

## Equipo

Cada módulo tiene dos responsables que se revisan entre sí (ver [Estado por módulo](#estado-por-módulo)).

<table align="center">
  <tr>
    <td align="center" width="33%">
      <img src="web/src/assets/equipo/duvan.jpg" width="150" alt="Duvan Felipe Pacheco Rodriguez"><br>
      <b>Duvan Felipe Pacheco Rodriguez</b><br>
      <sub><code>R1</code> Gerente de proyecto</sub><br>
      <sub>PM4R, EDT, cronograma, curva S, riesgos, finanzas y desarrollo de MES y ERP</sub><br>
      <a href="mailto:dupachecor@unal.edu.co">dupachecor@unal.edu.co</a>
    </td>
    <td align="center" width="33%">
      <img src="web/src/assets/equipo/paula.jpg" width="150" alt="Paula Valentina Alvarez Chaparro"><br>
      <b>Paula Valentina Alvarez Chaparro</b><br>
      <sub><code>R2</code> Arquitecta TDI (OT/IT)</sub><br>
      <sub>ISA-95, ISA-88, arquitectura MES/ERP, contrato de señales y Tecnomatix</sub><br>
      <a href="mailto:palvarezch@unal.edu.co">palvarezch@unal.edu.co</a>
    </td>
    <td align="center" width="33%">
      <img src="web/src/assets/equipo/david.jpg" width="150" alt="David Felipe Garcia Lopez"><br>
      <b>David Felipe Garcia Lopez</b><br>
      <sub><code>R3</code> Ingeniero de procesos</sub><br>
      <sub>Caracterización, recetas, balance de masa, diagramas y celda de RobotStudio</sub><br>
      <a href="mailto:dagarcialo@unal.edu.co">dagarcialo@unal.edu.co</a>
    </td>
  </tr>
  <tr>
    <td align="center" width="33%">
      <img src="web/src/assets/equipo/juan.jpg" width="150" alt="Juan Angel Vargas Rodriguez"><br>
      <b>Juan Angel Vargas Rodriguez</b><br>
      <sub><code>R4</code> Ingeniero de producción</sub><br>
      <sub>VSM, KPIs, simulación, SCADA y Node-RED</sub><br>
      <a href="mailto:juvargasro@unal.edu.co">juvargasro@unal.edu.co</a>
    </td>
    <td align="center" width="33%">
      <img src="web/src/assets/equipo/jose-luis.jpg" width="150" alt="Jose Luis Pulido Fonseca"><br>
      <b>Jose Luis Pulido Fonseca</b><br>
      <sub><code>R5</code> Ingeniero de control y robótica</sub><br>
      <sub>P&amp;ID, instrumentación, control PLC y Ladder en Studio 5000</sub><br>
      <a href="mailto:jpulidof@unal.edu.co">jpulidof@unal.edu.co</a>
    </td>
    <td align="center" width="33%">
      <img src="web/src/assets/equipo/ian.jpg" width="150" alt="Ian Saonni Rodriguez Pulido"><br>
      <b>Ian Saonni Rodriguez Pulido</b><br>
      <sub><code>R6</code> Ingeniero de supervisión y comunicaciones</sub><br>
      <sub>NX MCD, GRAFCET y Ladder, comunicaciones, GitHub, sitio web y video</sub><br>
      <a href="mailto:irodriguezpu@unal.edu.co">irodriguezpu@unal.edu.co</a>
    </td>
  </tr>
</table>

**Forma de trabajo:**
- **Reuniones:** una reunión semanal por Google Meet, con tareas y fechas para la semana siguiente. En la etapa final, reuniones adicionales de integración (muchas muy temprano o en la noche).
- **Documento compartido:** durante la preparación trabajamos en un Google Docs compartido que editábamos al mismo tiempo.
- **Repositorio:** GitHub reúne los documentos y los desarrollos de simulación, control, robótica, SCADA, MES, ERP y la página web.
- **Integración:** un contrato de señales y tópicos común para los tres portátiles y la nube, y pruebas cruzadas entre módulos.


---

## Cliente y problema

**Lácteos Pomar**, planta Cajicá (Cundinamarca). Acopia ≈ 260.000 L de leche al día y trabaja 2 turnos de 8 h, 6 días por semana.

Lácteos Pomar necesita aumentar su producción un 20 % y lanzar nuevas referencias sin construir una planta nueva. Hoy no lo logra porque:

- tiene islas de automatización,
- lleva sus registros en papel,
- y no tiene visibilidad en tiempo real.

| | Problema | Evidencia | Se resuelve con |
|:--:|:--|:--|:--|
| P1 | Capacidad insuficiente | Llenadora de vasos al 100 % de ocupación, OEE 55,4 % | VSM · simulación |
| P2 | Cambios de receta lentos | Setup de 90 min con CIP manual | ISA-88 · PLC |
| P3 | Trazabilidad en papel | Rastrear un lote toma ≈ 6 h | MES · ISA-95 |
| P4 | Variabilidad de calidad | 3 % de rechazo; fermentaciones fuera de pH | Control · inspección |
| P5 | Datos aislados | KPIs en Excel, una vez por semana | SCADA · MES · Power BI |
| P6 | Riesgo ergonómico | Paletizado manual de cajas de 12 a 18 kg | Celda robotizada |
| P7 | Consumos no medidos | Sin submedición de vapor, agua ni energía | SCADA · KPIs |


---

## Planta y líneas de producción

La planta tiene tres líneas con tres referencias cada una (9 recetas). Este proyecto estudia en detalle la **línea 1 (yogures)**; las líneas 2 y 3 se dimensionan en el anexo C.

| Línea | Referencias | Leche asignada | Lote |
|:--|:--|:--:|:--|
| **L1 Yogures** | Y1 batido de fresa (vaso 150 g) · Y2 griego alto en proteína (vaso 500 g) · Y3 kéfir (botella 1 L) | 70.000 L/día | Fermentador de 10.000 L |
| L2 Quesos | Q1 campesino · Q2 doble crema · Q3 cuajada | 60.000 L/día | Tina de 10.000 L |
| L3 UHT y bebidas | U1 entera · U2 deslactosada · U3 achocolatada | 90.000 L/día | Tanque de 15.000 L |

<details>
<summary><b>Ver diagrama de bloques y distribución de planta</b></summary>

<p align="center"><img src="01_proceso/Fig_5.1_Diagrama_bloques_planta.png" width="90%" alt="Diagrama de bloques de la planta"></p>
<p align="center"><sub>Figura 5.1 · Diagrama de bloques de la planta</sub></p>

<p align="center"><img src="01_proceso/Fig_5.5_Distribucion_de_planta.png" width="90%" alt="Distribución de planta"></p>
<p align="center"><sub>Figura 5.5 · Distribución de planta</sub></p>

</details>


---

## Situación actual y VSM

Hoy la **llenadora de vasos es el cuello de botella**: necesita 14,0 de las 14 h disponibles, aunque a velocidad nominal le bastarían 7,8 h. La línea trabaja a 1,15 s/kg cuando el takt time es de 0,96 s/kg, es decir, 20 % por debajo de lo que pide el cliente.

```mermaid
xychart-beta
    title "OEE de la llenadora de vasos: hoy vs. meta estimada (%)"
    x-axis ["Disp. hoy", "Disp. meta", "Rend. hoy", "Rend. meta", "Cal. hoy", "Cal. meta", "OEE hoy", "OEE meta"]
    y-axis "%" 0 --> 100
    bar [68.5, 86.3, 83.5, 91.3, 97.0, 99.0, 55.4, 78.0]
```

<sub>OEE = disponibilidad × rendimiento × calidad. Meta estimada: ≈ 86 % × 91 % × 99 % ≈ 78 %.</sub>

**¿Cómo sabemos que la meta es alcanzable?**
- El OEE se descompone pérdida por pérdida: disponibilidad ≈ 86 %, rendimiento ≈ 91 % y calidad ≈ 99 %, cada una ligada a una mejora concreta.
- Para cumplir el +20 % basta un OEE de **≈ 70 %** (9,72 de las 14 h disponibles), así que la meta de ≈ 78 % deja margen.
- La simulación en Tecnomatix (65 corridas) confirma el aumento: ≈ 50.990 kg/día vendibles con la propuesta, ≈ 97 % de la meta. El primer paso del proyecto en planta es medir la línea base para confirmarlo.

Las ocho mejoras kaizen del VSM futuro y su efecto estimado:

| | Mejora | Efecto estimado |
|:--:|:--|:--|
| K1 | Recetas ISA-88 y CIP automático | Cambio de receta de 90 a ≈ 35 min |
| K2 | pH en línea y fin de fase automático | ≈ −1,25 h por lote |
| K3 | Pesadora, detector de metales y visión | Rechazo de 3 a ≈ 1 % |
| K4 | Carril FIFO secuenciado por el MES | Espera en el pulmón de 4 a ≈ 1,5 h |
| K5 | Celda robotizada | De 4 a 1 operario por turno |
| K6 | Plan diario de SAP al MES | Inventario de 48 a ≈ 24 h |
| K7 | Genealogía del lote (Track & Trace) | Trazabilidad de 6 h a < 30 min |
| K8 | Submedición de energía, vapor y agua | Consumos por lote; ahorro de ≈ 3 % |

**MLT de un lote de Y1:** de 4,2 a ≈ 3 días. **Tiempo que agrega valor:** de 11,4 % a ≈ 15 %.

<details>
<summary><b>Ver VSM actual y futuro</b></summary>

<p align="center"><img src="04_produccion/VSM_Actual_Yogures_Kuajo.png" width="100%" alt="VSM actual"></p>
<p align="center"><sub>VSM actual · línea de yogures</sub></p>

<p align="center"><img src="04_produccion/VSM_Futuro_Yogures_Kuajo.png" width="100%" alt="VSM futuro"></p>
<p align="center"><sub>VSM futuro · heijunka en los fermentadores y FIFO aguas abajo</sub></p>

</details>


---

## Solución propuesta

```mermaid
flowchart LR
    A[Preparación<br/>U-211] --> B[Tren térmico<br/>U-212]
    B --> C[Fermentación<br/>U-221…224]
    C --> D[Separador<br/>U-228 · Y2]
    C --> E[Enfriador<br/>U-225]
    D --> E
    E --> F[Maduración<br/>U-227 · Y3]
    E --> G[Pulmón<br/>U-226]
    G --> H[Llenado<br/>U-232/233]
    F --> H
    H --> I[Inspección<br/>U-234]
    I --> J[Celda robot<br/>U-242/241]
    classDef nuevo fill:#0E5A52,color:#FBF8F2,stroke:#0E5A52
    class I,J nuevo
```

La propuesta conserva los equipos de proceso de Pomar y añade:

- PLC de línea ControlLogix con fases ISA-88,
- SCADA Ignition,
- MES Sepasoft integrado con SAP,
- pH en línea,
- inspección automática (pesadora, detector de metales y visión),
- una celda robotizada con 2 robots delta ABB IRB 360-3/1130 FlexPicker y un paletizador ABB IRB 460 (selección y dimensionamiento en `05_pm4r/Seleccion_Robots_Kuajo.xlsx` y en la sección 7.8.1 del informe final).

Con la propuesta, la restricción pasa de la llenadora a la **fermentación**, que depende de la biología del cultivo.

<details>
<summary><b>Ver PFD actual y propuesto</b></summary>

<p align="center"><img src="01_proceso/Fig_5.2a_PFD_Linea1_Actual.png" width="100%" alt="PFD actual"></p>
<p align="center"><sub>Figura 5.2a · PFD actual de la línea 1</sub></p>

<p align="center"><img src="01_proceso/Fig_5.2b_PFD_Linea1_Propuesta.png" width="100%" alt="PFD propuesto"></p>
<p align="center"><sub>Figura 5.2b · PFD propuesto de la línea 1</sub></p>

</details>


---

## Recetas e ISA-88

Un solo procedimiento ISA-88, con sus parámetros, produce las tres recetas. El PLC cambia consignas, rutas y formato automáticamente.

| Parámetro | Y1 Fresa | Y2 Griego | Y3 Kéfir |
|:--|:--:|:--:|:--:|
| Pasteurización | 90 °C · 5 min | 92 °C · 6 min | 92 °C · 5 min |
| Incubación | 43 °C ± 0,5 | 43 °C ± 0,5 | 24 °C ± 0,5 |
| pH de fin de fermentación | 4,60 | 4,50 | 4,50 |
| Tiempo esperado · alarma | 4,5 h · 6 h | 6 h · 7,5 h | 20 h · 24 h |
| Fase propia | Fruta 12 % en línea | Separador a 10 % de proteína | Maduración 12 h a 9 °C |
| Llenado nominal → objetivo | 150 → 152 g | 500 → 505 g | 1.000 → 1.008 mL |
| Vida útil (2–6 °C) | 35 días | 35 días | 21 días |

**Modelo procedimental:** 8 procedimientos de unidad (PU1 preparar … PU8 limpiar). **Modelo físico:** 13 unidades del área 200. **Recetas:** general → de sitio → maestra → de control (una por lote, por ejemplo `Y1-261005-T1-03`).

<p align="center">
  <img src="02_isa88/Fig_10.1_Modelo_fisico_ISA-88.png" width="49%" alt="Modelo físico ISA-88">
  <img src="02_isa88/Fig_10.2_Modelo_procedimental_ISA-88.png" width="49%" alt="Modelo procedimental ISA-88">
</p>
<p align="center"><sub>Figuras 10.1 y 10.2 · Modelos físico y procedimental ISA-88 · <a href="01_proceso/Fig_7.1_Rutas_recetas.png">rutas de las recetas (Fig. 7.1)</a></sub></p>


---

## Arquitectura ISA-95 y red OT/IT

```mermaid
flowchart TB
    L4["<b>Nivel 4 · ERP</b><br/>SAP ECC · Power BI"]
    DMZ["<b>Nivel 3.5 · DMZ industrial</b><br/>Firewall · réplica · gateway"]
    L3["<b>Nivel 3 · MES</b><br/>Sepasoft sobre Ignition<br/>Batch ISA-88 · Track & Trace · OEE · SPC"]
    L2["<b>Nivel 2 · SCADA</b><br/>Ignition · HMI ISA-101 · historian"]
    L1["<b>Nivel 1 · Control</b><br/>PLC ControlLogix · PLC de seguridad"]
    L0["<b>Nivel 0 · Proceso</b><br/>53 instrumentos · 24 válvulas mix-proof · 12 variadores"]
    L4 <-->|"B2MML · API REST / IDoc"| DMZ
    DMZ <--> L3
    L3 <-->|"OPC UA · SQL"| L2
    L2 <-->|"CIP sobre EtherNet/IP"| L1
    L1 <-->|"4–20 mA HART · IO-Link"| L0
    classDef it fill:#C8D94A,color:#1B1F1E,stroke:#8A9A2E
    classDef ot fill:#0E5A52,color:#FBF8F2,stroke:#0E5A52
    classDef dmz fill:#4A5754,color:#FBF8F2,stroke:#4A5754
    class L4 it
    class DMZ dmz
    class L3,L2,L1,L0 ot
```

La DMZ industrial es el único paso entre OT e IT, según la norma ISA/IEC 62443. Las llenadoras OEM y los robots se conectan al PLC por EtherNet/IP con PackML.

<p align="center">
  <img src="03_isa95/Fig_11.1_Arquitectura_ISA-95.png" width="49%" alt="Arquitectura ISA-95">
  <img src="03_isa95/Fig_11.2_Red_OT-IT.png" width="49%" alt="Red OT/IT">
</p>
<p align="center"><sub>Figuras 11.1 y 11.2 · Arquitectura ISA-95 y red OT/IT</sub></p>


---

## Instrumentación y P&ID

La lista única tiene **86 tags**, según ISA-5.1. Los lazos de control principales son:

| Lazo | Mide | Actúa sobre | Objetivo |
|:--|:--|:--|:--|
| TIC-212 | TT-212A | TCV-212 | Pasteurización a 90 o 92 °C |
| FIC-212 | FT-212 | SC-212 | Retención de 5 o 6 min |
| TIC-221…224 | TT-221…224 | TCV-22xA/B (rango dividido) | Incubación ± 0,5 °C |
| AI-221…224 | AT-221…224 | — | Fin de la fase «Esperar pH» |
| AIC-228 | AT-228 (NIR) | Separador M-228 | Proteína del griego 10,0 % ± 0,3 |
| FFIC-231 | FT-231 | SC-231 | Razón fruta : base 12 : 88 |

El desvío por temperatura del **PCC 1** no es una fase de la receta. Es un enclavamiento cableado (TSL-212B con FDV-212) que actúa aunque falle el PLC.

<p align="center"><img src="01_proceso/Fig_12.1_PID_Linea1.png" width="100%" alt="P&ID de la línea 1"></p>
<p align="center"><sub>Figura 12.1 · P&amp;ID preliminar de la línea 1</sub></p>


---

## Simulación en Tecnomatix

El modelo final está en **Tecnomatix Plant Simulation** ([`12_tecnomatix/`](12_tecnomatix)): 13 configuraciones × 5 réplicas = **65 corridas** de 91 días (7 de calentamiento y 84 de medición). El modelo simula lotes y estima el comportamiento de las llenadoras a partir de conteos y velocidades nominales.

```mermaid
xychart-beta
    title "Producción vendible en Tecnomatix (kg/día)"
    x-axis ["Actual", "Propuesta · pausas fijas 20 t", "Propuesta · escalonada 20 t"]
    y-axis "kg/día" 0 --> 55000
    bar [41395, 50963, 50995]
```

| Indicador | Actual | Propuesta · pausas fijas (20 t) | Propuesta · escalonada (20 t) |
|:--|:--:|:--:|:--:|
| Producción vendible (kg/día) | 41.395 | 50.963 | **50.995** |
| Incremento frente a hoy | — | +23,1 % | **+23,2 %** |
| Cobertura de la meta de 52.400 kg/día | 79,0 % | 97,3 % | **97,3 %** |
| OEE efectivo estimado de la llenadora U-232 | 52,1 % | 67,3 % | 58,9 % |
| Tiempo de flujo de Y1 (h) | 123,2 | 88,9 | 76,8 |
| Cola final promedio (lotes) | 2,4 | 0,4 | 0 |

Las dos propuestas con pulmón de 20 t llegan a una producción vendible parecida. La escalonada reduce la cola y el tiempo de flujo, con 144 h programadas adicionales. El OEE del 78 % es una meta de diseño. Detalle: [informe técnico](12_tecnomatix/Informe_Tecnico_Simulacion_Kuajo_Tecnomatix.pdf) · [análisis de 65 corridas](12_tecnomatix/Kuajo_Analisis_Tecnomatix_Detallado.xlsx) · [réplicas y OEE](12_tecnomatix/Analisis_replicas_Tecnomatix_OEE_CORREGIDO.xlsx).

<details>
<summary><b>Antecedente: simulador preliminar en Python (entrega intermedia)</b></summary>

El simulador propio de eventos discretos ([`sim.py`](04_produccion/simulacion/sim.py), anexo D) corrió 10 réplicas de 13 semanas con fallas exponenciales: 41.200 kg/día hoy, 50.900 con pausas escalonadas y 49.000 con pausas fijas. Tecnomatix confirmó el orden de magnitud y la necesidad de escalonar las pausas.

</details>


---

## Demostrador: tres portátiles y la nube

El banco de laboratorio materializa los cinco niveles de ISA-95. El diseño industrial de Pomar usa SAP, Sepasoft e Ignition como plataformas de referencia; en el banco se usan herramientas equivalentes.

```mermaid
flowchart LR
    subgraph PC1["Portátil 1 · Control y gemelo"]
      NX["NX MCD<br/>gemelo de la línea 1"] <-->|"OPC DA · RSLinx<br/>34 señales"| PLC["Logix Emulate v32<br/>KUAJO_L1 · V3"]
      PLC <--> B1["Node-RED PC1<br/>puente del PLC"]
    end
    subgraph PC2["Portátil 2 · Robótica"]
      RS["RobotStudio<br/>2 deltas + IRB 460"] <-->|"OPC UA<br/>ABB IoT Gateway"| B2["Node-RED PC2"]
    end
    subgraph PC3["Portátil 3 · Supervisión"]
      SC["SCADA Node-RED<br/>HMI ISA-101"]
      MQ(("Broker MQTT"))
    end
    subgraph Nube["Nube · alwaysdata"]
      MES["MES Kuajo"] <--> ERP["ERP Kuajo"]
    end
    B1 <-->|MQTT| MQ
    B2 <-->|MQTT| MQ
    SC <--> MQ
    SC <-->|HTTPS| MES
```

| Módulo | Qué se hizo | Evidencia |
|:--|:--|:--|
| **Gemelo NX MCD** | Línea 1 completa: llenado de vasos y botellas, sellado o tapado, pesaje, rechazo, encajonado y paletizado; 3 recetas | [`06_gemelo_nx`](06_gemelo_nx) · [video](14_presentacion/media/nx_planta.mp4) |
| **PLC** | GRAFCET G1 (secuencia), G2 (nivel) y G3 (marcha y fallas) en tres niveles, traducidos a Ladder | [`07_plc`](07_plc) · [ensayo PLC–NX](14_presentacion/media/ensayo_plc_nx.mp4) |
| **Celda robotizada** | 2 deltas ABB IRB 360-3/1130 (vasos y botellas) y paletizador IRB 460; RAPID por receta; riesgos y mitigación | [`10_robotstudio`](10_robotstudio) · [video](14_presentacion/media/robotstudio.mp4) |
| **SCADA** | Sinóptico, recetas, lotes, alarmas, tendencias de temperatura, nivel y peso, e indicadores del MES | [`08_nodered`](08_nodered) · [flujo PC3](mes/integrations/Kuajo_P3_Deltas_Enlace_MES.json) |
| **MES y ERP** | Órdenes, ejecución, calidad, paradas, genealogía, inventario y costos; sincronización ERP ↔ MES | [`mes/`](mes) · [`erp/`](erp) · [`deploy/`](deploy) |

**Demostración integrada (orden Y1 de 12 unidades):** crear y liberar la orden en el ERP → verla en el MES → cargar la receta desde el SCADA y dar marcha → seguir la línea en NX y la celda en RobotStudio → los conteos vuelven al SCADA y al MES → liberar el lote en calidad y consultar el inventario en el ERP. [Ver la grabación](14_presentacion/media/demo_en_vivo.mp4) o el [capítulo del video](https://youtu.be/vqcMuYr6W1k?t=1721).

<p align="center">
  <img src="14_presentacion/media/diapo-nx-mapeo.jpg" width="49%" alt="Mapeo de señales OPC DA en NX">
  <img src="14_presentacion/media/robot_celda.jpg" width="49%" alt="Celda ABB en RobotStudio">
</p>
<p align="center">
  <img src="14_presentacion/media/diapo-grafcet-transiciones.jpg" width="49%" alt="Transiciones de G1 en GRAFCET">
  <img src="14_presentacion/media/diapo-ladder-transiciones.jpg" width="49%" alt="Transiciones de G1 en Ladder">
</p>
<p align="center">
  <img src="14_presentacion/media/scada.jpg" width="49%" alt="Sinóptico del SCADA">
  <img src="14_presentacion/media/nodered.jpg" width="49%" alt="Flujos de Node-RED">
</p>
<p align="center">
  <img src="14_presentacion/media/diapo-mes.png" width="49%" alt="Resumen de planta del MES">
  <img src="14_presentacion/media/diapo-erp.png" width="49%" alt="Planeación del ERP">
</p>
<p align="center"><sub>Mapeo OPC DA en NX · celda en RobotStudio · GRAFCET y Ladder de G1 · SCADA · Node-RED · MES · ERP</sub></p>

**Comunicaciones:** OPC DA entre RSLinx y NX; EtherNet/IP en el entorno Rockwell; OPC UA entre Node-RED y el controlador ABB; MQTT entre los portátiles; HTTPS entre el SCADA y el MES. El diccionario común está en el [contrato de señales y tópicos](mes/integrations/Contrato_Senales_Topicos_Kuajo_L1.pdf). Para montar el banco: [guía de arranque NX–PLC](GUIA_ARRANQUE_NX_PLC.md) y [guía de implementación V3](15_guias/Guia_Implementacion_Kuajo_V3.pdf).


---

## Planeación PM4R

El proyecto se planeó con la metodología **PM4R del BID**. La planeación completa está en el [libro de Excel final](05_pm4r/Planeacion_PM4R_Kuajo_Pomar_Final.xlsx) (anexo A; la [versión intermedia](05_pm4r/Planeacion_PM4R_Kuajo_Pomar.xlsx) se conserva), con fórmulas vivas. Incluye:

- EDT de 38 paquetes,
- CPM con ruta crítica,
- recursos nivelados,
- curva S,
- presupuesto de 66 partidas (el 73 % de los suministros todavía son estimaciones por cotizar),
- riesgos, adquisiciones, comunicaciones y RACI.

```mermaid
gantt
    title Cronograma de 48 semanas (11/01/2027 – 12/12/2027)
    dateFormat YYYY-MM-DD
    axisFormat %b
    section Gestión
    Gestión del proyecto               :2027-01-11, 2027-12-05
    section Ingeniería
    Ingeniería conceptual              :crit, 2027-01-18, 2027-03-01
    Ingeniería básica y de detalle     :2027-03-01, 2027-08-15
    section Suministro
    Adquisiciones (robots 20 semanas)  :crit, 2027-03-29, 2027-08-22
    Comisionamiento virtual y FAT      :crit, 2027-04-26, 2027-08-30
    section Sitio
    Montaje (parada de 2 semanas)      :crit, 2027-07-05, 2027-09-12
    Pruebas y puesta en marcha         :crit, 2027-09-13, 2027-11-21
    Capacitación y cierre              :2027-10-11, 2027-12-12
    section Hitos de pago
    Anticipo 30 %                      :milestone, 2027-01-11, 0d
    Ingeniería conceptual 15 %         :milestone, 2027-02-28, 0d
    Órdenes de compra 15 %             :milestone, 2027-03-28, 0d
    Llegada de equipos 20 %            :milestone, 2027-08-15, 0d
    Aprobación FAT 10 %                :milestone, 2027-08-29, 0d
    Acta de entrega 10 %               :milestone, 2027-12-12, 0d
```

```mermaid
pie showData
    title Precio estimado Fase 1 · ≈ $8.500 M COP (millones)
    "Suministros" : 5771
    "Ingeniería de Kuajo (10.160 h)" : 1524
    "Margen sobre suministros (10 %)" : 577
    "Contingencia (7 %)" : 551
    "Póliza de cumplimiento" : 102
```

<p align="center">
  <img src="05_pm4r/gantt.png" width="100%" alt="Diagrama de Gantt">
</p>
<p align="center">
  <img src="05_pm4r/curva_s.png" width="49%" alt="Curva S">
  <img src="05_pm4r/histograma.png" width="49%" alt="Histograma de recursos">
</p>
<p align="center"><sub>Gantt nivelado, curva S e histograma de horas del equipo (pico de 254 h/semana)</sub></p>


---

## Evaluación financiera

La evaluación toma el punto de vista de Pomar, con un horizonte de 7 años sin valor residual y una TIO de 13,7 %.

```mermaid
xychart-beta
    title "Flujo de caja libre de Pomar, años 1 a 7 (cálculo preliminar, $ millones)"
    x-axis ["Año 1", "Año 2", "Año 3", "Año 4", "Año 5", "Año 6", "Año 7"]
    y-axis "$ M COP" 0 --> 10000
    bar [2541, 5273, 6057, 6285, 6523, 6679, 8718]
```

```mermaid
xychart-beta
    title "Flujo descontado acumulado (cálculo preliminar, $ millones)"
    x-axis ["Año 0", "Año 1", "Año 2", "Año 3", "Año 4", "Año 5", "Año 6", "Año 7"]
    y-axis "$ M COP" -10000 --> 16000
    line [-9227, -6993, -2916, 1201, 4958, 8386, 11472, 15014]
```

<sub>Año 0: inversión neta de ≈ −$9.200 M. El acumulado descontado se vuelve positivo en el año 3 y cierra en un VPN de ≈ $15.000 M.</sub>

| Indicador | Valor | Nota |
|:--|:--:|:--|
| Inversión de Pomar en el año 0 | ≈ $9.600 M | Precio + parada de 12 días + costo interno |
| Beneficios anuales en régimen | ≈ $8.500 M | |
| OPEX anual | ≈ $590 M | Soporte, mantenimiento, repuestos y energía |
| **VPN** | **≈ $15.000 M** | |
| **TIR** | **≈ 49 %** | ≈ 3,6 veces la TIO |
| Recuperación simple · descontada | ≈ 2,2 · ≈ 2,7 años | |
| Relación beneficio/costo | ≈ 2,6 | |
| Punto de equilibrio | ≈ 40 % | de los beneficios estimados mantiene el VPN ≥ 0 |
| Utilidad neta de Kuajo | ≈ $935 M | ≈ 11 % del contrato |
| Crédito rotativo máximo de Kuajo | ≈ $1.300 M | Mes 8; cupo de $1.500 M |
| Cobertura de la contingencia | ≈ 1,2 | La contingencia cubre ≈ 1,2 veces el riesgo retenido |

**Por qué un crédito rotativo.** El proyecto es rentable, pero cada hito se cobra a 30 días y los robots, los tableros y el montaje se pagan antes, sobre todo en el mes 8. Por eso Kuajo usa un cupo rotativo: saca solo lo que falta, por el tiempo que falta, y paga intereses solo sobre lo usado (≈ $20 M, ya descontados). Un crédito normal desembolsaría todo desde el primer día.

¿De dónde salen estas cifras? → [Resumen de estimaciones (Excel)](05_pm4r/Resumen_Estimaciones_Kuajo.xlsx)

<p align="center"><img src="05_pm4r/flujo_pomar.png" width="80%" alt="Flujo de caja de Pomar"></p>


---

## Oferta comercial y líneas 2 y 3

**Oferta `KA-OF-2026-001`** (precio estimado): diseño, suministro, comisionamiento virtual, montaje y puesta en marcha de la línea de yogures, más la plataforma de planta (SCADA, MES e integración con SAP) sobre la que luego se conectan quesos y UHT. Las condiciones son:

- montaje en una parada máxima de 2 semanas,
- 6 semanas de estabilización,
- garantía de 1 año,
- validez de 90 días.

| Fase | Precio | Semanas | VPN | TIR |
|:--|:--:|:--:|:--:|:--:|
| **Fase 1:** plataforma + yogures | ≈ $8.500 M | 48 | ≈ $15.000 M | ≈ 49 % |
| **Fase 2:** línea UHT (referencia preliminar ±30 %) | ≈ $3.150 M | 26 | ≈ $6.400 M | ≈ 57 % |
| **Fase 3:** línea de quesos (referencia preliminar ±30 %) | ≈ $3.850 M | 32 | ≈ $170 M | ≈ 15 % |
| **Planta completa** (referencia preliminar ±30 %) | **≈ $15.500 M** | **106** | **≈ $20.800 M** (combinado) | |

Se recomienda empezar por UHT, la de mejor retorno. Con las tres fases, la planta pasaría de 133.377 a ≈ 151.120 kg/día (+13 %). El detalle de las líneas 2 y 3 está en el [anexo C](13_informes/Anexo_C_Lineas_2_y_3.docx).


---

## Estado por módulo

Cada módulo tiene dos responsables que se revisan entre sí.

| Módulo | Evidencia | Responsables | Estado |
|:--|:--|:--|:--:|
| Transformación Digital Industrial | ISA-95, red OT/IT, ISA-88 físico y procedimental, P&ID con 86 tags | Paula · Jose Luis | ✅ Entregado |
| Gestión de la producción | VSM actual y futuro, KPIs y simulación preliminar en Python | Juan · David | ✅ Entregado |
| Planeación de proyectos | EDT, cronograma, presupuesto, cotizaciones, flujos y oferta | Duvan · Ian | ✅ Entregado |
| Simulación en Tecnomatix | 65 corridas e informe técnico | Paula · Juan | ✅ Entrega final |
| Controladores industriales | GRAFCET y Ladder en Logix Emulate con las recetas de la línea 1 | Jose Luis · David | ✅ Entrega final |
| SCADA | Node-RED con HMI ISA-101, lotes, alarmas e indicadores del MES | Juan · Ian | ✅ Entrega final |
| Digital Factory | Gemelo de la línea 1 en NX conectado a Logix Emulate | Ian · Juan | ✅ Entrega final |
| Celda robotizada | Selección de robots, RobotStudio, RAPID y riesgos | David · Jose Luis | ✅ Entrega final |
| Valor agregado | MES y ERP funcionales en la nube | Duvan · Paula | ✅ Entrega final |


---

## Proceso de aprendizaje y uso de IA generativa

El documento completo de **análisis y reflexión** (entregado en Classroom) está en [`11_aprendizaje/Reflexiones_Kuajo_APM_2026-2.pdf`](11_aprendizaje/Reflexiones_Kuajo_APM_2026-2.pdf), y la página web lo presenta en la sección [Proceso de aprendizaje](https://kuajoautomation.github.io/Kuajo-Automation---APM/#aprendizaje). Sigue las cinco partes de las indicaciones del curso:

| Aspecto | Carácter | Idea central del equipo |
|:--|:--|:--|
| **Gestión del proyecto** | Grupal | Dividir por módulos permitió avanzar en paralelo, pero al inicio faltó precisar quién entregaba cada insumo, cuándo y con qué criterio. Para otro proyecto fijaríamos las interfaces desde el inicio y haríamos pruebas parciales de integración. |
| **Trabajo colaborativo** | Grupal | El equipo reunió modelado, control, producción, programación y planeación. Explicar a los demás cómo se resolvía un problema ayudó a avanzar; coordinar seis ritmos de trabajo exigió más seguimiento del previsto. |
| **Proceso de aprendizaje** | Individual | Cada integrante describe qué aprendió en su módulo (ISA-88/95 y Tecnomatix, celda robotizada, PLC, SCADA, gemelo digital, MES/ERP) y qué dificultades enfrentó. |
| **Recomendaciones para futuros proyectos** | Individual | Definir responsables, fechas y datos de cada interfaz desde el inicio; acordar el mapa de señales antes de diseñar pantallas; probar por bloques; revisar la carga de trabajo. |
| **Uso de IA generativa** | Grupal e individual | Ver la tabla siguiente. |

**Uso de IA generativa por aspecto** (indicaciones, sección 3.1):

| Aspecto | Síntesis | Ejemplo o evidencia |
|:--|:--|:--|
| **Herramientas utilizadas** | Claude (principalmente Claude Opus 5.5, con razonamiento medio y alto) y ChatGPT (incluido GPT Sol, con razonamiento medio). | Cada integrante eligió la herramienta según la tarea; Juan Ángel trabajó el SCADA con ChatGPT y Duván el MES/ERP sobre todo con Claude. |
| **Ámbitos de aplicación** | Gemelo digital en NX MCD, SCADA en Node-RED, integración con MES/ERP, simulación en Tecnomatix y RobotStudio, control PLC, gestión del proyecto y documentación técnica (informes, diagramas y gráficos). | También se usó para el aprendizaje autónomo de herramientas que el equipo no dominaba. |
| **Propósitos y formas de utilización** | Aprender software, explorar alternativas, generar y depurar código, revisar configuraciones y compatibilidad, formular pruebas y entender errores de integración. La forma más útil fue pedir ayuda sobre un problema acotado y pedir explicaciones a medida que se avanzaba. | En Tecnomatix se pidió orientación concreta sobre la operación que había que realizar en el software. |
| **Alcance de sus aportes** | La IA orientó qué revisar, propuso código, pantallas y composiciones visuales, y agilizó la búsqueda. Las decisiones de diseño, el contrato de señales y tags, las pruebas en los simuladores y la aceptación de cada cambio fueron del equipo. | En NX, la IA orientó la revisión de la caja que debía desaparecer de la banda al confirmar el pick; Ian reprodujo el problema, probó el cambio en el simulador y comprobó el efecto. |
| **Verificación y validación** | Cada sugerencia se contrastó con una prueba o con los datos del proyecto antes de incorporarla: ensayos en los simuladores (NX y RobotStudio), comparación con los tags acordados y con lo observado en los otros portátiles, y revisión de cifras, escalas y relaciones en figuras y gráficos. | En el MES, la lógica de los indicadores se contrastó con conteos, tiempos de ciclo y el tablero para distinguir el rendimiento medido del ajuste académico del demostrador. |
| **Fortalezas y limitaciones** | Fortalezas: rapidez para formular preguntas, probar alternativas, aprender lenguajes nuevos y conectar aplicaciones por API. Limitaciones: propuestas incompatibles con el proceso, inconsistencias con los datos del caso y respuestas con errores que necesitaban ajustes. | En el SCADA, algunas pantallas funcionaban técnicamente pero comunicaban estados que las señales disponibles no permitían confirmar; se reorganizaron y se retiraron indicadores sin evidencia. |
| **Impacto en el aprendizaje** | Pasar de la duda a una prueba concreta y entender por qué funcionaba una solución. El criterio de ingeniería fue necesario para decidir qué aceptar, modificar o descartar, y para justificar cada cambio ante el equipo. | La IA permitió avanzar más rápido y hacer mejores preguntas; el aprendizaje principal fue poder argumentar y comprobar cada cambio. |

Ejemplos de instrucciones usadas con IA están en [`11_aprendizaje/prompts`](11_aprendizaje/prompts).


---

## Conclusiones

1. Estimamos que la línea de yogures puede producir **20 % más sin comprar equipos de proceso**, subiendo el OEE de 55 % a cerca de 78 %.
2. En Tecnomatix, la propuesta escalonada de 20 t produce **50.995 kg/día** a demanda base, con 97,3 % de cobertura; la fermentación pasa a ser la restricción y hay que escalonar las pausas y secuenciar con el MES.
3. Un solo procedimiento ISA-88 produce las tres recetas, y el MES integrado con el ERP bajaría la trazabilidad de 6 h a menos de 30 min.
4. El demostrador integró los cinco niveles de ISA-95 en tres portátiles y la nube: gemelo NX, PLC en Logix Emulate, celda ABB, SCADA en Node-RED, MES y ERP, con una orden real de punta a punta.
5. Con cálculos preliminares, el proyecto valdría para Pomar unos **$15.000 M** en valor presente (inversión ≈ $9.600 M); para Kuajo es un buen contrato (≈ 11 % neto) que deja la planta lista para seguir con UHT y quesos.

**Próximos pasos:** medir la línea base en planta, validar los escenarios de capacidad con datos operativos, confirmar las cotizaciones y preparar la Fase 2.


---

## Entregables y enlaces

| Entregable | Archivo | Descripción |
|:--|:--|:--|
| **Video de la sustentación final** | [YouTube](https://youtu.be/vqcMuYr6W1k) | 41 min, 6 integrantes, demostración integrada |
| **Video de la entrega intermedia** | [YouTube](https://www.youtube.com/watch?v=E6pVgTWkzJ8) | Sustentación del 12 de octubre |
| **Página web** | [kuajoautomation.github.io/Kuajo-Automation---APM](https://kuajoautomation.github.io/Kuajo-Automation---APM/) | Todo el proyecto, con evidencias y descargas |
| **MES y ERP** | [MES](https://kuajo-apm.alwaysdata.net/mes/) · [ERP](https://kuajo-apm.alwaysdata.net/erp/) | Aplicaciones Kuajo en la nube (código en [`mes/`](mes) y [`erp/`](erp)) |
| **Informe final** | [Word](13_informes/Informe_Kuajo_APM_2026-2_Linea1_Yogures_Final.docx) | Versión del 8 de diciembre de 2026 |
| **Informe de avance** | [PDF](13_informes/Informe_Kuajo_APM_2026-2_Linea1_Yogures.pdf) · [Word](13_informes/Informe_Kuajo_APM_2026-2_Linea1_Yogures.docx) | 112 páginas · versión B (11/10/2026) |
| **Análisis y reflexión del aprendizaje** | [PDF](11_aprendizaje/Reflexiones_Kuajo_APM_2026-2.pdf) | Reflexión grupal, individuales y uso de IA |
| **Anexo A · Planeación PM4R** | [Final](05_pm4r/Planeacion_PM4R_Kuajo_Pomar_Final.xlsx) · [intermedia](05_pm4r/Planeacion_PM4R_Kuajo_Pomar.xlsx) | Oferta, EDT, cronograma, presupuesto y evaluación financiera |
| **Resumen de estimaciones** | [Excel](05_pm4r/Resumen_Estimaciones_Kuajo.xlsx) | Cifras clave con su hoja y celda de origen |
| **Selección de robots** | [Excel](05_pm4r/Seleccion_Robots_Kuajo.xlsx) | Alternativas, cargas, alcance y fichas |
| **Simulación en Tecnomatix** | [Informe técnico](12_tecnomatix/Informe_Tecnico_Simulacion_Kuajo_Tecnomatix.pdf) · [modelos](12_tecnomatix) | 65 corridas, escenarios y sensibilidad |
| **Anexo B · Figuras en A3** | [PDF](13_informes/Anexo_B_Figuras_A3.pdf) | 12 figuras técnicas vectoriales |
| **Anexo C · Líneas 2 y 3** | [Word](13_informes/Anexo_C_Lineas_2_y_3.docx) | Quesos y UHT |
| **Anexo D · Simulador en Python** | [`sim.py`](04_produccion/simulacion/sim.py) | Antecedente de la simulación |
| **Presentación final** | [HTML](14_presentacion/Sustentacion_Final_Kuajo_APM_2026-2.html) · [Guion (PDF)](14_presentacion/Guion_Sustentacion_Kuajo_APM_2026-2.pdf) | 59 diapositivas con medios (descarga la carpeta `14_presentacion/` y abre el HTML) |
| **Presentación intermedia** | [HTML](14_presentacion/Sustentacion_Kuajo_APM_2026-2.html) | Entrega del 12 de octubre |
| **Guías técnicas** | [Arranque NX–PLC](GUIA_ARRANQUE_NX_PLC.md) · [`15_guias/`](15_guias) | Implementación V3, línea digital y NX paso a paso |
| **Contrato de señales y tópicos** | [PDF](mes/integrations/Contrato_Senales_Topicos_Kuajo_L1.pdf) | Intercambio de datos del demostrador |
| **Enlaces de la entrega** | [`Enlaces_Kuajo_APM_2026-2.txt`](Enlaces_Kuajo_APM_2026-2.txt) | Videos, página, repositorio, MES y ERP |
| **Marca Kuajo** | [Manual (PDF)](Marca_Kuajo/00_Manual_de_marca_Kuajo.pdf) · [`Marca_Kuajo/`](Marca_Kuajo) | Logos, colores, tipografías, patrón, íconos y aplicaciones |
| **Curso** | [Proyecto integrador](00_curso/3.%20APM%20Proyecto%20Integrador%202026-2.pdf) · [Programa](00_curso/1.APM%20Programa%202026-2.pdf) · [Guía PM4R](00_curso/Gu%C3%ADa%20Metodolog%C3%ADa%20PM4R.pdf) · [Rúbrica final](00_curso/Rubrica_APM_2026-2_Sustentacion_Final.pdf) | |


---

## Organización del repositorio

Una carpeta por módulo; cada una tiene su propio `README.md` con el contenido y cómo abrirlo.

```text
Kuajo-Automation---APM/
├── 00_curso/          Programa, enunciado, guía PM4R y rúbrica de la sustentación final
├── 01_proceso/        Bloques, PFD, distribución, rutas de recetas y P&ID (SVG · PDF · PNG)
├── 02_isa88/          Modelos físico y procedimental
├── 03_isa95/          Arquitectura ISA-95 y red OT/IT
├── 04_produccion/     VSM actual y futuro · simulacion/sim.py (antecedente)
├── 05_pm4r/           Planeación PM4R final e intermedia, estimaciones y selección de robots
├── 06_gemelo_nx/      Gemelo digital NX MCD (Portátil 1): ensamble, piezas, STEP y journals
├── 07_plc/            Programa V3 de Logix Emulate (ACD, L5X y Ladder en texto)
├── 08_nodered/        Flujos de Node-RED de PC1 (PLC) y PC2 (celda ABB)
├── 09_video_gemelo/   Grabación del gemelo digital en operación
├── 10_robotstudio/    Celda ABB (Pack and Go) y programas RAPID
├── 11_aprendizaje/    Análisis y reflexión del aprendizaje, uso de IA y prompts
├── 12_tecnomatix/     Modelos de Plant Simulation, informe técnico y análisis de corridas
├── 13_informes/       Informe final, informe de avance y anexos B y C
├── 14_presentacion/   Presentación final e intermedia, guion, intro, outro y media/
├── 15_guias/          Guías de implementación, línea digital y NX paso a paso
├── 16_gestion/        Auditoría interna y fotos del equipo
│
├── mes/               Aplicación MES Kuajo (Node.js) e integraciones: flujo SCADA PC3 y contrato de señales
├── erp/               Aplicación ERP Kuajo (Node.js)
├── deploy/            Despliegue de MES y ERP en la nube
├── web/               Página web del proyecto (Astro)
├── Marca_Kuajo/       Manual de marca, logos, colores, tipografías, patrón e íconos
│
├── GUIA_ARRANQUE_NX_PLC.md        Arranque rápido del gemelo con el PLC
├── Enlaces_Kuajo_APM_2026-2.txt   Enlaces de la entrega
└── README.md                      Este documento
```

Las carpetas numeradas (00 a 16) son los documentos y modelos de cada módulo. Las carpetas de aplicaciones (`mes/`, `erp/`, `deploy/`, `web/` y `Marca_Kuajo/`) conservan su nombre porque el despliegue en la nube, la publicación de la página y los servidores del MES y del ERP las usan con esas rutas.

| Carpeta | Responsable |
|:--|:--|
| [`01_proceso/`](01_proceso) | R3 David · R5 Jose Luis |
| [`02_isa88/`](02_isa88) · [`03_isa95/`](03_isa95) | R2 Paula · R6 Ian |
| [`04_produccion/`](04_produccion) | R4 Juan · R3 David |
| [`05_pm4r/`](05_pm4r) | R1 Duvan |
| [`06_gemelo_nx/`](06_gemelo_nx) · [`09_video_gemelo/`](09_video_gemelo) | R6 Ian · R4 Juan |
| [`07_plc/`](07_plc) | R5 Jose Luis · R6 Ian |
| [`08_nodered/`](08_nodered) | R4 Juan · R6 Ian (SCADA y PC1) · R3 David (PC2) |
| [`10_robotstudio/`](10_robotstudio) | R3 David · R5 Jose Luis |
| [`11_aprendizaje/`](11_aprendizaje) · [`13_informes/`](13_informes) | Todos |
| [`12_tecnomatix/`](12_tecnomatix) | R2 Paula · R4 Juan |
| [`14_presentacion/`](14_presentacion) · [`Marca_Kuajo/`](Marca_Kuajo) | R1 Duvan · R6 Ian |
| [`15_guias/`](15_guias) · [`16_gestion/`](16_gestion) | R1 Duvan · R6 Ian |
| [`mes/`](mes) · [`erp/`](erp) · [`deploy/`](deploy) | R1 Duvan |
| [`web/`](web) | R6 Ian · R1 Duvan |

Las versiones de prueba antiguas (respaldos del gemelo y del PLC, archivos de depuración de NX) se retiraron para dejar solo las versiones finales; siguen disponibles en el historial de Git.


---

## Página web: publicación y desarrollo

La página vive en [`web/`](web) y **no tiene copias propias** del informe, el Excel ni las figuras: al compilar, las toma de las carpetas de módulos. Así, basta con actualizar un archivo en su carpeta para que la página lo publique.

**Publicación.** Cada `push` a `main` ejecuta el flujo [«Publicar la página en GitHub Pages»](.github/workflows/deploy-pagina.yml), que compila y publica la página en 2 a 3 minutos:

```bash
git add .
git commit -m "Actualiza el Excel de planeación"
git push
```

Las cifras escritas en la página se muestran redondeadas como estimaciones preliminares; `npm run check` sigue comparando los valores exactos de `site.ts` con el Excel. Antes de publicar, el flujo verifica que coincidan. Si cambia una cifra que la página muestra escrita (precio, VPN, TIR…), la publicación se detiene y el error indica qué valor hay que actualizar en `web/src/data/site.ts`.

**Clonar con SSH.** Cada integrante registra su llave pública en GitHub (**Settings → SSH and GPG keys**) y luego clona el repositorio:

```bash
git clone git@github.com:kuajoautomation/Kuajo-Automation---APM.git
```

**Desarrollo local.** Requiere Node.js 22.6 o superior:

```bash
cd web
npm install
npm run dev
```

---

<div align="center">
<sub><b>Kuajo Automation S.A.S.</b> · Conectamos cada lote con cada decisión<br>
Universidad Nacional de Colombia · Automatización de Procesos de Manufactura 2026-2</sub>
</div>
