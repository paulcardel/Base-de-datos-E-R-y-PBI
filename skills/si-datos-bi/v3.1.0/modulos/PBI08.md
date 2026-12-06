# PBI08 · Medidas base y reutilización

**Referencia principal:** Bisbé York (2022), PDF pp. 135–143. El desarrollo y los ejemplos siguientes son originales.

## Ámbito de consulta
- agregaciones implícitas vs medidas explícitas (136–137)
- agregados una columna (138)
- iteración varias columnas (139)
- varias tablas y RELATED (140)
- reutilizar medidas (141–142)
- DIVIDE y ausencia de datos (143)

Las medidas explícitas garantizan definición reutilizable y control de formato; no sumar identificadores. SUM(cantidad) agrega columna; SUMX multiplica cantidad por precio fila a fila y suma. `SUM(cantidad)*SUM(precioventa)` no calcula ventas. Si hay un atributo en otra dimensión, RELATED en contexto de fila y relación adecuada puede recuperar valor; no usar precio actual de catálogo en vez de precio histórico. Si se pide ejemplo multi-tabla, crear medida de valor a precio de lista con SUMX y RELATED y etiquetar distinta de venta real. DIVIDE protege denominador cero o blanco; elegir BLANK o 0 según significado.

Caso: 7 líneas, 13 unidades, 4 pedidos con líneas, 674 USD, ticket medio 168.50. En tarjeta y tabla por cliente, cambiar filtro Cuenca → 508; no almacenar resultados en una columna por cliente. Delta no tiene filas; diferenciar [Ventas] de [Ventas visibles]. Extendido: costo y margen, comprobar contra controles.json; no calcular margen en caso sin costo. Mostrar visual antes/después del filtro y expresión. Para agregados en modelo, considerar cálculo de SQL vs M vs DAX según uso; no duplicar innecesariamente. 


## Recursos asociados
- codigo/medidas_dax.md
- datos/controles.json

## Fuentes complementarias
- https://learn.microsoft.com/es-es/dax/sumx-function-dax
- https://learn.microsoft.com/es-es/dax/divide-function-dax
- https://learn.microsoft.com/es-es/dax/related-function-dax
