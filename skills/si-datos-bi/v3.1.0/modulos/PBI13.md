# PBI13 · Filtros e interacción

**Referencia principal:** Bisbé York (2022), PDF pp. 271–300. El desarrollo y los ejemplos siguientes son originales.

## Ámbito de consulta
- filtrar vs resaltar (272–276)
- editar interacciones (276–277)
- segmentadores texto, numérico, fecha, relativo y selección (277–282)
- sincronizar (282–284)
- panel filtro visual/página/informe (284–288)
- incluir/excluir (288–291)
- drill down (291–294)
- drillthrough (294–297)
- tooltip y página especial (297–300)

El filtro reduce el contexto; resaltado conserva parte del total visible y destaca contribución según visual. Distinguir ámbito de filtro visual, página o todo informe; segmentador es visual que modifica filtros de otros objetos. Selección única/múltiple, listas/rangos/relativo; fecha relativa depende de momento y zona del servicio, usar período fijo para prácticas reproducibles. Sincronización controla estado entre páginas, visibilidad es independiente. Filtros Incluir/Excluir se añaden según selección; revisar filtros acumulados y borrar solo el deseado.

Tutorial: en informe agregar segmentador ciudad; elegir Cuenca y comprobar 508. Seleccionar gráfico de barras → Editar interacciones (ruta según versión) y observar iconos filtro/resaltado/ninguno en otros visuales. Configurar una tarjeta que ignore solo interacción de ese visual si objetivo lo requiere; no confundir con quitar todos los filtros DAX. Crear página detalle con campo idcliente de drillthrough, tabla de pedidos y botón Atrás. Drill-down recorre niveles de jerarquía en visual; drillthrough navega a página filtrada. Tooltip de página muestra detalle contextual, configurar tamaño y asociación; no confundir con navegación. Sincronizar segmentador entre resumen/detalle, probar reset. Fig.13.6 p.276 muestra interacción, pp.294–300 detalle y tooltip. Pedir captura si cambia UI.


## Recursos asociados
- codigo/medidas_dax.md
- datos/controles.json

## Fuentes complementarias
- https://learn.microsoft.com/es-es/power-bi/create-reports/service-reports-visual-interactions
- https://learn.microsoft.com/es-es/power-bi/visuals/power-bi-visualization-slicers
- https://learn.microsoft.com/es-es/power-bi/create-reports/desktop-drillthrough
