# Neiva-code- (NeivaCore | GeoSostenible)

**NeivaCore** es una plataforma inteligente urbana diseñada para la gestión territorial integral, movilidad adaptativa, seguridad ciudadana y monitoreo de riesgos ambientales en Neiva, Huila.

---

## 🚀 Características Principales

- **Centro de Mando C4 Neiva:** Dashboard unificado con métricas en tiempo real e interoperabilidad de servicios.
- **Módulo 1 - Movilidad Adaptativa:** Optimización semafórica y gestión del flujo vehicular mediante sensores y algoritmos de optimización.
- **Módulo 2 - VíasSeguras:** Mapeo y reporte geoespacial del estado de la malla vial urbana y rural.
- **Módulo 3 - Alerta CAI:** Enlace y geolocalización para respuesta inmediata de seguridad ciudadana.
- **Módulo 4 - Riesgo Ambiental:** Monitoreo y alertas tempranas en la cuenca del Río Magdalena y afluentes.
- **Sustentación & Lean Canvas:** Modelo de valor e impacto socioeconómico y ambiental estructurado.

---

## 📁 Estructura del Proyecto

```text
neivacode/
├── assets/                  # Estilos (CSS) y scripts (JS) complementarios
├── figma_export/            # Pantallas completas diseñadas para importación en Figma
│   ├── 1_login.html
│   ├── 2_c4_dashboard.html
│   ├── 3_movilidad_adaptativa.html
│   ├── 4_vias_seguras.html
│   ├── 5_alerta_cai.html
│   ├── 6_riesgo_ambiental.html
│   ├── 7_lean_canvas.html
│   ├── all_screens_figma.html
│   └── INSTRUCCIONES_FIGMA.md
├── index.html               # Aplicación web interactiva principal
├── Abrir_NeivaCore.bat      # Script de ejecución rápida local
└── hero_banner.jpg          # Recursos gráficos
```

---

## 🐳 Ejecución Universal con Docker (Recomendado)

Para correr la plataforma y todo el ecosistema (Web + n8n + SCADA + Broker MQTT) en cualquier computador sin problemas de dependencias:

```bash
docker compose up -d
```

- **Plataforma NeivaCore:** [http://localhost:8080](http://localhost:8080)
- **Automatización n8n:** [http://localhost:5678](http://localhost:5678)
- **Monitoreo SCADA / Node-RED:** [http://localhost:1880](http://localhost:1880)

Para ver todos los detalles sobre el stack de lenguajes (Python, FastAPI, Node.js, PostGIS) y arquitectura SCADA/IoT, consulta el documento:
📖 [`ARQUITECTURA_TECNOLOGICA.md`](ARQUITECTURA_TECNOLOGICA.md)

---

## 💻 Ejecución Tradicional con XAMPP

1. Ubica la carpeta en `htdocs/neivacode`.
2. Inicia Apache en XAMPP y accede desde tu navegador a:
   ```
   http://localhost/neivacode/
   ```
   O simplemente haz doble clic en `Abrir_NeivaCore.bat` o abre `index.html` en tu navegador preferido.

---

## 🎨 Diseños e Importación en Figma
Para consultar e importar los frames de diseño a Figma, revisa las instrucciones detalladas en [`figma_export/INSTRUCCIONES_FIGMA.md`](figma_export/INSTRUCCIONES_FIGMA.md).

