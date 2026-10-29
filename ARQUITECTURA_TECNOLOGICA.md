# 🏗️ Arquitectura Tecnológica: NeivaCore | Smart City & SCADA

Este documento describe la propuesta tecnológica, lenguajes recomendados, despliegue universal con **Docker**, automatización de flujos con **n8n** y soluciones de monitoreo tipo **SCADA / IoT** para garantizar que la plataforma funcione en cualquier computadora sin errores de configuración.

---

## 1. 💻 Lenguajes y Stack Tecnológico Recomendado

Para una plataforma Smart City robusta, modular y escalable como **NeivaCore**, la combinación de lenguajes óptima es:

| Capa | Lenguaje / Tecnología | Propósito en NeivaCore | ¿Por qué elegirlo? |
| :--- | :--- | :--- | :--- |
| **Frontend** | **HTML5 + JavaScript (ES6+) / TypeScript** *(Tailwind CSS + Leaflet.js)* | Interfaz del Centro de Mando C4, mapas interactivos de Neiva, tableros modulares. | Máxima compatibilidad, carga instantánea, sin dependencias pesadas de compilación. |
| **Backend & IA** | **Python (FastAPI)** | Microservicios de cálculo de riesgo del Río Magdalena, análisis geoespacial y predicción de inundaciones. | Posee las mejores librerías científicas (`GeoPandas`, `NumPy`, `Scikit-learn`) y FastAPI es el framework asíncrono más rápido en Python. |
| **Ingesta de Sensores** | **Node.js (Express / Fastify)** o **Go (Golang)** | API Gateway para recibir lecturas de miles de sensores urbanos (tráfico, niveles de agua, botones de CAI). | Manejo masivo de conexiones concurrentes I/O no bloqueantes y WebSockets en tiempo real. |
| **Base de Datos Espacial** | **PostgreSQL + PostGIS** | Almacenamiento de coordenadas, cuadrantes de policía, vías urbanas y polígonos de inundación de Neiva. | Estándar de oro mundial para Sistemas de Información Geográfica (GIS). |
| **Base de Datos IoT / Telemetría** | **TimescaleDB** o **InfluxDB** | Histórico de series de tiempo de sensores de nivel de río y flujo vehicular. | Optimizado para millones de registros por segundo y consultas temporales rápidas. |

---

## 2. 🐳 Dockerización: "Cero excusas de *'En mi PC no funciona'*"

Con Docker garantizamos que **cualquier miembro del equipo, jurado o evaluador** ejecute exactamente el mismo entorno en Windows, Linux o macOS sin necesidad de instalar XAMPP, PHP ni configurar manualmente puertos.

### Servicios incluidos en el archivo [`docker-compose.yml`](docker-compose.yml):

1. **`neivacore-web` (Puerto `8080`):** Servidor Nginx ultra-ligero que sirve la plataforma y los frames de Figma.
2. **`n8n` (Puerto `5678`):** Motor de automatización y orquestación de flujos.
3. **`mqtt-broker` (Puertos `1883` y `9001`):** Broker Eclipse Mosquitto para mensajería IoT de sensores.
4. **`scada-nodered` (Puerto `1880`):** Sistema visual de monitoreo industrial y control tipo SCADA.

### 🚀 Cómo iniciarlo en 1 solo paso:
```bash
docker compose up -d
```

### 🌐 Accesos directos locales:
- **NeivaCore Web & C4:** [http://localhost:8080](http://localhost:8080)
- **Automatización n8n:** [http://localhost:5678](http://localhost:5678)
- **Monitoreo SCADA (Node-RED):** [http://localhost:1880](http://localhost:1880)
- **Broker MQTT:** `localhost:1883` (o `localhost:9001` vía WebSocket)

---

## 3. ⚡ Integración de n8n (Automatización de Procesos Urbanos)

**n8n** es una plataforma de orquestación de flujos de trabajo (*Workflow Automation*) que permite conectar la plataforma NeivaCore con servicios externos sin escribir código complejo:

### Casos de Uso Clave para NeivaCore:
1. **Atención de Emergencias CAI:**
   - Un ciudadano presiona "Alerta CAI" en la plataforma.
   - n8n recibe el Webhook, localiza el cuadrante y envía de inmediato una notificación a un grupo de Telegram o mensaje SMS/WhatsApp a la patrulla más cercana.
2. **Sistema de Alerta Temprana (Río Magdalena):**
   - El sensor de nivel envía una medición crítica.
   - n8n evalúa la regla: si el nivel supera los 4.5 metros, dispara correo de alerta a Gestión del Riesgo y actualiza la alerta en el mapa de NeivaCore.
3. **Reportes de Malla Vial (VíasSeguras):**
   - El ciudadano sube foto y ubicación de un bache.
   - n8n registra el incidente en la base de datos, lo asigna a Secretaría de Vías y responde un radicado al ciudadano.

---

## 4. 🎛️ Sistemas de Monitoreo Tipo SCADA / IoT para NeivaCore

Un sistema **SCADA** (*Supervisory Control and Data Acquisition*) permite supervisar y controlar remotamente variables físicas en tiempo real. Para NeivaCore recomendamos dos enfoques:

### A. Opción Integrada: Node-RED + Mosquitto (Incluida en el Docker Compose)
- **¿Qué es?** Sistema de programación visual por flujos con soporte nativo de protocolos industriales (MQTT, Modbus, OPC-UA, HTTP).
- **Ventaja:** Permite crear dashboards de telemetría (manómetros, gráficas de nivel de río, luces de semáforo) en minutos sin backend adicional.
- **Uso en Neiva:** Simular y monitorear sensores de nivel hidrológico de la cuenca del Magdalena y estado de semáforos de la Carrera 5ta.

### B. Opción Empresarial: ThingsBoard (Community Edition)
- **¿Qué es?** La plataforma de IoT / SCADA open source más completa para Smart Cities a nivel mundial.
- **Características:**
  - Gestión de activos y dispositivos urbanos (sensores, postes de luz, semáforos).
  - Mapas integrados con capas de telemetría en vivo.
  - Motor de reglas avanzado (Rule Engine) para disparar alarmas por sobrecalentamiento, falla de semáforo o riesgo de inundación.

### C. Opción Analítica: Grafana + InfluxDB
- **¿Qué es?** Plataforma de observabilidad y métricas de alto rendimiento.
- **Ventaja:** Dashboards tipo C4 de alta definición para proyectar en pantallas gigantes de centros de control policial o de gestión de desastres.

---

## 5. 🗺️ Diagrama de Flujo de la Arquitectura

```mermaid
flowchart TD
    subgraph Sensores_IoT_Neiva["Sensores Urbanos (IoT / Campo)"]
        S1["Sensor Nivel Río Magdalena"]
        S2["Sensor Tráfico Carrera 5ta"]
        S3["Botón de Pánico CAI"]
    end

    subgraph Comunicaciones["Capa de Transporte (SCADA/MQTT)"]
        MQTT["Broker Mosquitto (MQTT:1883)"]
    end

    subgraph Procesamiento["Capa de Orquestación & SCADA"]
        NR["Node-RED / SCADA Dashboard (:1880)"]
        N8N["n8n Workflow Engine (:5678)"]
    end

    subgraph Core_Plataforma["Plataforma NeivaCore"]
        WEB["NeivaCore Web & C4 Dashboard (:8080)"]
        DB[("PostgreSQL + PostGIS")]
    end

    subgraph Notificaciones_Accion["Canales de Respuesta"]
        TG["Alertas Telegram / WhatsApp Policía"]
        BOMB["Notificación Bomberos / Gestión Riesgo"]
    end

    Sensores_IoT_Neiva -->|Telemetría| MQTT
    MQTT --> NR
    MQTT --> N8N
    N8N -->|Webhooks / Eventos| WEB
    N8N -->|Alertas Inmediatas| Notificaciones_Accion
    NR -->|Monitoreo Visual| WEB
    WEB --> DB
```
