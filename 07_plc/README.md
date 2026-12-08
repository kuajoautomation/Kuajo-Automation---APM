# 07 · PLC en Studio 5000 / Logix Emulate (Portátil 1)

Controlador `KUAJO_L1` (Logix Emulate v32, ranura 2). Versión de la sustentación final: **V3**.

| Archivo | Contenido |
|:--|:--|
| `KUAJO_L1_V3.ACD` | Proyecto de Studio 5000 para descargar al emulador |
| `KUAJO_L1_V3.L5X` | Exportación en texto del mismo proyecto |
| `Kuajo_Rungs_V3.txt` | Lógica Ladder en texto, rutina por rutina, para revisarla sin Studio 5000 |
| `fuente/gen_v3.py` | Script que generó el programa V3 a partir de la versión V2 |

**Estructura del programa:** `MainRoutine` llama a `R05_Seleccion_Linea`, `R10_G3_Marcha_Fallas`, `R20_G1_Transiciones`, `R21_G1_Acciones`, `R22_Salidas_Linea`, `R30_G2_Nivel`, `R40_Recetas_Lote_Simulacion`, `R60_Robot` y `R70_Paletizado`.

- **G3:** marcha, paro y fallas (GRAFCET de conducción).
- **G1:** secuencia de producción. Las transiciones y las acciones se implementan en rutinas separadas, como en el GRAFCET.
- **G2:** control de nivel del pulmón.
- **Recetas:** Y1, Y2 y Y3 en el mismo programa.

La conversión de GRAFCET a Ladder se explica en la presentación (diapositivas de GRAFCET en tres niveles y traducción) y en la [página web](https://kuajoautomation.github.io/Kuajo-Automation---APM/#gemelo-nx). Validación PLC–NX: cuatro lotes de prueba (dos de Y1 y dos de Y3), video en `14_presentacion/media/ensayo_plc_nx.mp4`.

Responsables: R5 Jose Luis · R6 Ian. Las versiones anteriores (V2 y FINAL de la primera integración) se retiraron y están en el historial de Git.
