# PBI05 · Modelo tabular

**Referencia principal:** Bisbé York (2022), PDF pp. 98–108. El desarrollo y los ejemplos siguientes son originales.

## Ámbito de consulta
- tablas, columnas, granularidad y cardinalidad de columnas (99–101)
- relaciones, cardinalidad y filtro (101–105)
- propiedades del modelo (105–108)

Modelo tabular almacena/consulta tablas relacionadas; granularidad describe nivel de detalle de hechos; cardinalidad de columna (cantidad de valores distintos) afecta compresión y es distinta de cardinalidad de relación. Dimensión clave única, fact con repetición; las relaciones de Power BI propagan filtros y no son constraints de PostgreSQL.

Tutorial: vista Modelo, Administrar relaciones > Nueva; DimCliente[idcliente] 1 → * FactVenta[idcliente], DimProducto[idproducto] y DimFecha[fecha] igual. Activar filtro único desde dimensiones. Verificar tipos, unicidad y huérfanos antes; no crear relaciones automáticas por similitud de nombres sin comprobar. Inspeccionar línea continua (activa) y dirección; en extendido agregar inactiva fechaentrega opcional. Dimensiones sin relación no filtran hechos; modelos con muchos a muchos requieren análisis de grano y puente. Configurar nombre/descripción/formato de columnas y medidas; ocultar técnicas sin eliminarlas. Tabla visual por cliente y medida Ventas; Delta puede quedar en blanco y ser omitido, usar Ventas visibles y mostrar elementos sin datos si corresponde. Figuras y explicación del modelo tabular en pp.99–105; ver documentación actual para controles exactos.


## Recursos asociados
- datos/DICCIONARIO.md
- visuales/estrella.svg
- codigo/medidas_dax.md

## Fuentes complementarias
- https://learn.microsoft.com/es-es/power-bi/transform-model/desktop-relationships-understand
- https://learn.microsoft.com/es-es/power-bi/transform-model/desktop-create-and-manage-relationships
