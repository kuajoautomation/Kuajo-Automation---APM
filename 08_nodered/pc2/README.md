# Node-RED de PC2: celda ABB

`PC2_Final.json` (pestaña "P2 · Celda ABB") conecta los robots de RobotStudio con la línea: MQTT hacia los otros equipos y OPC UA hacia ABB IoT Gateway.

## Requisitos

- Node-RED con `node-red-contrib-opcua` 0.2.355
- Broker MQTT en `127.0.0.1:1885`
- ABB IoT Gateway en `opc.tcp://PC-DAVID:61510/ABB.IoTGateway` (Basic256Sha256, SignAndEncrypt, con usuario)

## Uso

1. En Node-RED: **Menú → Import**, cargar `PC2_Final.json`.
2. Cambiar el nombre del equipo en el endpoint OPC UA y escribir el usuario y la contraseña (no se incluyen en el archivo).
3. **Deploy**.

La simulación está en [`10_robotstudio`](../../10_robotstudio).
