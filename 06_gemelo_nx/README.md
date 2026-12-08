# 06 · Gemelo digital en Siemens NX MCD (Portátil 1)

Gemelo digital de la línea 1 en NX 2412 Mechatronics Concept Designer, conectado a Logix Emulate por OPC DA (RSLinx, tópico `KUAJO3`).

| Ruta | Contenido |
|:--|:--|
| `KUAJO_L1_MCD.prt` | **Ensamble principal**: física, señales y mapeo OPC DA de 34 señales (14 sensores, 17 actuadores y 3 de simulación) |
| `*.prt` | Piezas del ensamble: bandas, llenadora, sellado, báscula, rechazo, robot, cajas, pallets, válvulas y sensores |
| `KUAJO_L1_DIGITAL.step` | Exportación neutra de la línea completa |
| `aguas_arriba/` | Fermentadores, tren térmico y empalme: STEP, vistas y scripts de generación (`fuente/`) |
| `fin_linea/` | Línea de botellas, celda y paletizado: STEP, vistas, `v3/` (guías y jaula) y scripts (`fuente/`) |
| `journals/` | Journals C# de NX usados para crear la física, las señales, los pulsos, el mapeo OPC y los ajustes de botellas y paletizado |

**Abrir:** NX → abrir `KUAJO_L1_MCD.prt` desde esta carpeta completa (el ensamble necesita las demás piezas). El arranque paso a paso con Logix Emulate está en la [guía de arranque](../GUIA_ARRANQUE_NX_PLC.md) y en la [guía paso a paso de NX](../15_guias/NX_Gemelo_Paso_a_Paso_Kuajo.pdf).

**Videos:** [`09_video_gemelo`](../09_video_gemelo) y los clips de [`14_presentacion/media`](../14_presentacion/media) (`nx_planta.mp4`, `nx_vasos.mp4`, `nx_botellas.mp4`, `ensayo_plc_nx.mp4`).

Responsables: R6 Ian · R4 Juan. Las versiones de prueba anteriores se retiraron de la carpeta y están en el historial de Git.
