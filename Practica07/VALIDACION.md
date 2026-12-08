# Validación · Práctica 07

## Mapa de Archify

- `validate` y `deliver` terminaron con código 0: **9/9 showcase, 0 errores, 0 advertencias**.
- `visual-check` (Google Chrome): **pass** en contención, legibilidad y cromo del visor. Sin desbordamiento a 1440×900, 1600×1000, 1920×1080 y 2048×1320.
- Revisión visual: **passed**. Se inspeccionaron las capturas de 1440 px (claro) y 2048 px (oscuro). Etiquetas y relaciones legibles. A 2048 px queda espacio libre bajo la leyenda, propio del visor.
- La interfaz fija del visor (leyenda, botones) está en inglés: `meta.locale` se omitió porque Archify solo soporta `en` y `zh-CN`. El contenido del diagrama está en español.
- Primeras rondas: con 4 y 3 carriles el documento desbordaba la pantalla en vertical; se pasó a 2 carriles y se retiraron las tarjetas opcionales.

```text
diagram_type: workflow (schema_version 2)
output: Practica07/artifacts/despliegue.archify.html
specification_sha256: 209d71b33c84c6e9aad132c46c2650444cb299f308f37dbe75d96b1267b4ddf9
specification_bytes: 3310
artifact_sha256: 64de1390bacb7e50ff9d063bdac7bde2f4bf2b6f693f6e240eafd9ff8dea1da4
artifact_bytes: 807804
validation: 9/9 showcase, 0 errors, 0 warnings
browser_evidence: passed
visual_review: passed
```

## Página (infografía)

- `index.html` es autocontenida (HTML, CSS y JS propios) y carga el mapa desde `artifacts/despliegue.archify.html` con una ruta relativa, válida en GitHub Pages.
- Estructura: portada con recorrido y cifras clave, tres fases con nueve pasos, esquemas propios (anatomía de la versión, cadena de firma, tamaños de la ficha, canales de prueba, aprobada/rechazada, ciclo de actualización) y el mapa de Archify.
- Revisada con Chrome headless en tema claro, tema oscuro y móvil (500 px). Capturas en `artifacts/pagina.*.png`.
- Corregido en revisión: tarjetas de cifras recortadas por la portada y espacio vacío bajo el mapa.
- Accesibilidad: jerarquía de títulos, esquemas con `role="img"` y texto alternativo, botones nativos, foco visible, `aria-pressed` en el tema, `prefers-reduced-motion` y diseño para impresión.
- No se probó el botón Copiar ni la pantalla completa con clics reales.

## Contenido de la guía

Los comandos y la configuración de Gradle siguen la documentación de Flutter; el requisito de 12 testers durante 14 días sigue la ayuda de Play Console. No se publicó ninguna app real ni se probó el flujo en una cuenta de Play Console. Los requisitos de Google cambian: confirma los vigentes antes de publicar.
