# Celda robotizada ABB (RobotStudio)

Simulación de la celda de fin de línea: deltas de encajonado (U-242) y paletizador IRB 460 (U-241).

## Contenido

| Ruta | Qué es |
|:--|:--|
| `Kuajo_Celda_ABB.rspag` | Pack and Go de la estación con sus controladores virtuales |
| `rapid/U242_Delta1/` | RAPID y señales del delta de vasos (recetas Y1 y Y2) |
| `rapid/U242_Delta2/` | RAPID y señales del delta de botellas (receta Y3) |
| `rapid/IRB460/` | RAPID y señales del paletizador |

Los archivos de `rapid/` son copias extraídas del `.rspag`, para leerlos sin abrir RobotStudio.

## Cómo abrirla

En RobotStudio: **File → Open**, seleccionar el `.rspag` y seguir el asistente de Unpack and Work.

La comunicación con el resto de la línea está en [`08_nodered/pc2`](../08_nodered/pc2).
