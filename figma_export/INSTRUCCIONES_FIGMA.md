# GUÍA COMPLETA PARA IMPORTAR NEIVACORE A TU PROYECTO DE FIGMA
**Enlace de Figma del Proyecto:** [Carpeta Figma de NeivaCore](https://www.figma.com/files/team/1618405371242596537/folder/577428681?fuid=1618405369687418168)

Todas las pantallas del sistema están ahora **100% completas y exportadas como Frames independientes de 1440x900px** para que se importen en Figma sin que falte ningún módulo.

---

## Métodos de Importación

### Método A: Importar TODAS las Pantallas en 1 Clic (Recomendado)
1. Entra a tu carpeta en Figma: `https://www.figma.com/files/team/1618405371242596537/folder/577428681?fuid=1618405369687418168`
2. Abre tu archivo de diseño o crea uno nuevo llamado **"NeivaCore Mockup Completo"**.
3. Haz clic derecho en el lienzo de Figma $\rightarrow$ **Plugins** $\rightarrow$ Busca: **`html.to.design`** (o "HTML to Figma").
4. En el plugin, pega esta URL:
   ```
   http://localhost/neivacode/figma_export/all_screens_figma.html
   ```
   *(O selecciona el archivo `all_screens_figma.html` en la pestaña "Upload File")*.
5. Presiona **Import**: El plugin colocará automáticamente en tu lienzo de Figma las 7 pantallas completas como Frames vectoriales editables.

---

### Método B: Importar Pantalla por Pantalla
Si deseas importar las pantallas individualmente a páginas o secciones distintas de Figma, puedes usar sus URLs directas o arrastrar los archivos:

| Frame en Figma | Nombre de Pantalla | URL Local / Archivo |
| :--- | :--- | :--- |
| **Frame 01** | **Login GeoSostenible** | `http://localhost/neivacode/figma_export/1_login.html` |
| **Frame 02** | **Centro de Mando C4 Neiva** | `http://localhost/neivacode/figma_export/2_c4_dashboard.html` |
| **Frame 03** | **Módulo 1: Movilidad Adaptativa** | `http://localhost/neivacode/figma_export/3_movilidad_adaptativa.html` |
| **Frame 04** | **Módulo 2: VíasSeguras (Malla Vial)** | `http://localhost/neivacode/figma_export/4_vias_seguras.html` |
| **Frame 05** | **Módulo 3: Alerta CAI (Seguridad)** | `http://localhost/neivacode/figma_export/5_alerta_cai.html` |
| **Frame 06** | **Módulo 4: Riesgo Río Magdalena** | `http://localhost/neivacode/figma_export/6_riesgo_ambiental.html` |
| **Frame 07** | **Sustentación: Lean Canvas & 100 Pts** | `http://localhost/neivacode/figma_export/7_lean_canvas.html` |

---

## Para Ver la Galería Visual en tu Navegador
Puedes abrir en tu navegador:
```
http://localhost/neivacode/figma_export/
```
Allí podrás ver la vista previa de cada pantalla y tienes botones de un solo clic para **"Copiar URL"** y pegarla directamente en el plugin de Figma.
