# NeivaCore (GeoSostenible) — Centro de Mando C4 Urbano

Plataforma cívica inteligente diseñada para **Neiva, Huila**, orientada a la toma de decisiones trazables en **seguridad ciudadana** y **gestión de infraestructura vial**, integrando visión artificial, análisis geoespacial, mensajería en tiempo real y flujos automatizados.

> **Nota de alcance:** Las cifras operativas y financieras mostradas en las vistas de simulación y demostración del prototipo corresponden a escenarios modelados para validación y planificación de pilotos, no a métricas ya consolidadas en producción.

---

## Contexto y Problemática en Neiva

Neiva enfrenta retos críticos de movilidad, seguridad vial y mantenimiento de su infraestructura urbana:
- **Infraestructura de videovigilancia:** De **198 cámaras** instaladas reportadas, **92** figuran operativas y **106** fuera de servicio *(fuente: Caracol Radio, 18/01/2024)*.
- **Siniestralidad vial:** En 2024 se registraron **72 fallecidos** en siniestros viales *(+20% frente a 2023)* y **438 siniestros**, con participación de motocicletas en el **89,2%** de los casos *(Observatorio de Seguridad Vial de Neiva / Diario del Huila, 15/01/2025; ANSV, 11/09/2024)*.
- **Malla vial y presupuesto:** De **1.150 km** de vías *(800 km urbanos y 350 km rurales)*, cerca del **40%** se reporta en buen estado, con una asignación de **$1.790 millones COP** para operación vial en 2024 *(Secretaría de Infraestructura / Diario del Huila, 26/01/2024)*.

---

## Módulos Principales

### 1. Seguridad Ciudadana Inteligente (M01)
- **Mejora visual en condiciones adversas:** Pipeline orientado a escenas nocturnas o de baja calidad mediante **Zero-DCE** y **Real-ESRGAN** acelerado con **TensorRT**, reduciendo el ancho de banda hacia la nube mediante procesamiento *edge* (proxies ligeros y clips de eventos en lugar de transmitir video crudo continuo).
- **Analítica vehicular y de movilidad:** Detección especializada de motocicletas (**YOLOv8-Moto**), reconocimiento de atributos vehiculares (**MMCR**), verificación de casco en conductor/acompañante y lectura de placas (**ALPR / PaddleOCR** con **Spatial Transformer Network**).
- **Enrutamiento táctico y trazabilidad:** Cálculo de cercanía y ruta hacia los **CAIs** de Neiva (*CAI Centro, CAI Ipanema, CAI Cándido, CAI Timanco*) sobre **PostgreSQL + PostGIS**, asistiendo al operador humano con evidencia auditable.

### 2. VíasSeguras & Cubicación Vial con APU (M02)
- **Análisis geométrico de baches:** Segmentación de daños en el pavimento (**YOLOv8-Seg**) y estimación de profundidad (**Depth Anything v2**) para calcular área ($\text{m}^2$), profundidad media ($\text{cm}$) y volumen neto ($\text{m}^3$).
- **Cubicación de materiales y presupuesto:** Estimación automática de insumos de obra civil (bultos de cemento gris de 50 kg, agregados como grava y arena, y emulsión/mezcla asfáltica) y desglose bajo **Análisis de Precios Unitarios (APU)** para comparar intervención preventiva frente a repavimentación correctiva.
- **Trazabilidad e incentivos cívicos:** Generación de órdenes de trabajo con metadatos de verificación, hash de integridad (**SHA-256**) y simulación de incentivos cívicos/tributarios sujetos a validación institucional y normativa vigente.

### 3. Impacto, Arquitectura y Sostenibilidad (M03)
- Visualización de escenarios de impacto presupuestal, eficiencia operativa y alineación con los **Objetivos de Desarrollo Sostenible (ODS)**:
  - **ODS 9:** Industria, Innovación e Infraestructura.
  - **ODS 11:** Ciudades y Comunidades Sostenibles.
  - **ODS 16:** Paz, Justicia e Instituciones Sólidas.

---

## Arquitectura y Stack Tecnológico

El repositorio contempla una arquitectura modular contenerizada para separar la captura/procesamiento local (*Edge*), la lógica de negocio y la automatización de eventos:

- **Frontend / Interfaz C4:** Aplicación web interactiva con **React**, **TypeScript**, **Tailwind CSS** y componentes UI.
- **Backend y Servicios:** **Python (FastAPI)**, **Go** (componentes de *gateway*/streaming) y **TypeScript**.
- **Datos y Geoespacial:** **PostgreSQL + PostGIS**, **TimescaleDB**, **Redis** y **MinIO**.
- **Mensajería, Telemetría y Automatización:** **MQTT** (broker **Eclipse Mosquitto** en `mosquitto/config`), **NATS**, **Node-RED** y **n8n** para flujos y notificaciones.
- **Contenedores y Utilidades:** **Docker** (`Dockerfile`), stack multi-servicio y script de arranque rápido `Abrir_NeivaCore.bat`.

---

## Estructura del Repositorio

```text
Neiva-code-/
├── figma_export/                  # Recursos y exportaciones de diseño UI
├── mosquitto/config/              # Configuración del broker MQTT Mosquitto
├── Abrir_NeivaCore.bat            # Script de inicio rápido en Windows
├── ARQUITECTURA_TECNOLOGICA.md    # Detalle técnico de arquitectura y servicios
├── Dockerfile                     # Definición de contenedor de la aplicación
├── Plan_Hackathon_Completo.md.docx# Planificación integral del proyecto
├── Resumen_Hackathon_SENA_2026.md.docx
├── Rubrica_Evaluacion_Completa.md.docx
└── README.md                      # Documentación principal del repositorio
