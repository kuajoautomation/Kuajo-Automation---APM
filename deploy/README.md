# Kuajo en alwaysdata

Un sitio Node.js sirve MES y ERP con prefijos separados y conserva SQLite en un directorio privado de la cuenta. La configuración inicial usa datos de demostración en el ERP y deja el MES listo para recibir observaciones. El bridge ERP–MES funciona dentro del mismo proceso. P3 se conecta al MES por HTTPS.

## Preparar la cuenta

Desde tu sesión SSH en alwaysdata, clona la versión publicada que incluya este directorio. Una copia dispersa evita descargar los modelos y videos.

```bash
git clone --depth 1 --filter=blob:none --sparse https://github.com/kuajoautomation/Kuajo-Automation---APM.git "$HOME/kuajo"
cd "$HOME/kuajo"
git sparse-checkout set deploy mes erp Marca_Kuajo
NODEJS_VERSION=26 node deploy/init-env.mjs https://TU-CUENTA.alwaysdata.net
```

El inicializador crea `$HOME/.kuajo/alwaysdata.env` con permisos privados y claves aleatorias. Si el archivo existe, conserva sus claves. Las bases se crean en `$HOME/.kuajo/data`. Para un ERP sin registros de ensayo, omite `ERP_SEED=demo` antes del primer arranque.

En **Web → Sites**, configura el sitio del subdominio de la cuenta como **Node.js**, con el directorio de trabajo `$HOME/kuajo`. En el comando sustituye `TU-CUENTA` por el nombre real.

```bash
NODEJS_VERSION=26 node --env-file=/home/TU-CUENTA/.kuajo/alwaysdata.env deploy/alwaysdata.mjs
```

Verifica `/mes/api/v1/health`, `/erp/api/v1/health` y el inicio de sesión en `/mes/` y `/erp/`. El proxy de alwaysdata termina TLS y establece la cabecera de protocolo. El proceso Node está destinado al servidor de sitios administrado por alwaysdata.

Para P3 configura `MES_BRIDGE_URL=https://TU-CUENTA.alwaysdata.net/mes/api/v1/integrations/node-red/events` y el `MES_BRIDGE_TOKEN` generado en el servidor. Comparte el token solo con P3. El token ERP–MES se conserva en el servidor y su API de integración queda interna.

## Despacho al SCADA P3

Importa [Kuajo_P3_Deltas_Enlace_MES.json](../mes/integrations/Kuajo_P3_Deltas_Enlace_MES.json) en Node-RED de P3 con Node.js 24, Dashboard 2.0 de FlowFuse y módulos externos habilitados para los nodos Function. Activa una sola copia del flujo. El broker configurado es 127.0.0.1:1884, que debe recibir la telemetría del banco y retransmitir sus mandos. Conserva MES_BRIDGE_URL y MES_BRIDGE_TOKEN en el entorno de P3. El flujo consulta las órdenes y los indicadores del turno cada 15 segundos por HTTPS.

El flujo publicado abre en modo Lectura. En las variables de la pestaña, configura ROL como Operador y asigna OPERADOR para habilitar mandos en el banco. DB_FILE apunta por defecto a Kuajo_P3.sqlite en el directorio de arranque de Node-RED. Para conservar el histórico existente, indica la ruta absoluta de esa base antes de desplegar.

En **Operación → Solicitudes del MES**, confirma la referencia del ERP y selecciona la receta de la primera orden de esa receta y unidad. Comprueba que el objetivo coincida con un lote del PLC (Y1/Y3: 12, Y2: 8). La carga y el arranque se solicitan desde los mandos existentes del SCADA. El MES atribuye el evento de inicio a la primera orden compatible que esté liberada. El estado de la cola queda visible en P3 si la consulta falla.


P3 puede consultar los mismos indicadores del turno que muestra el tablero MES mediante `GET /mes/api/v1/integrations/node-red/metrics` con `Authorization: Bearer <MES_BRIDGE_TOKEN>`. La respuesta contiene únicamente `metrics`, `shift` y `now`. Las marcas y duraciones están en milisegundos y las proporciones pueden ser nulas cuando no hay datos.
