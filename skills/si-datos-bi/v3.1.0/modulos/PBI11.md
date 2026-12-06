# PBI11 · Modelo, visualizaciones y DAX

**Referencia principal:** Bisbé York (2022), PDF pp. 198–221. El desarrollo y los ejemplos siguientes son originales.

## Ámbito de consulta
- relación ausente, columna errónea, coincidencia casual y tipo incompatible (200–208)
- orden funcional (208–209)
- categoría ubicación e imagen (209–212)
- no resumir identificadores y agregados (212–214)
- tipo y formato (214–215)
- ocultar objetos (215–218)
- jerarquías visuales y del modelo (218–221)

La visualización puede ser formalmente válida pero semánticamente errónea si la relación no filtra. Comparar matriz cliente sin relación (puede repetir total), con clave errónea (BLANK o coincidencias accidentales) y clave correcta. Revisar valores y tipos, no solo nombres de columnas; contrastar 188,166,320,0. Si hay duplicados en dimensión, resolver regla de identidad, no forzar muchos-a-muchos. Configurar ordenar mes por mes_num (cada etiqueta mapea a un único número); año-mes cronológico. ID y códigos: no resumir; categoría ciudad/país facilita mapas, revisar ambigüedad, y URL de imagen solo con acceso y privacidad apropiados. Distinguir formato monetario de conversión de moneda y tipo numérico. Ocultar claves de experiencia de autor (no seguridad). Jerarquía año→mes (o trimestre/mes si se crea) permite drill; jerarquía de visual se arma en campos, jerarquía de modelo reutiliza estructura. Mostrar cómo se propaga el filtro; diagnóstico basado en datos y controles, no inferir del aspecto del gráfico.


## Recursos asociados
- datos/DICCIONARIO.md
- codigo/medidas_dax.md
- visuales/estrella.svg

## Fuentes complementarias
- https://learn.microsoft.com/es-es/power-bi/transform-model/desktop-create-and-manage-relationships
- https://learn.microsoft.com/es-es/power-bi/create-reports/desktop-sort-by-column
