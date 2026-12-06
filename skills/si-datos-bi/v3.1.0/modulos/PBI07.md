# PBI07 · Fundamentos de DAX

**Referencia principal:** Bisbé York (2022), PDF pp. 127–134. El desarrollo y los ejemplos siguientes son originales.

## Ámbito de consulta
- expresiones, referencias (128–130)
- formato, comentarios, operadores, funciones (130–132)
- variables VAR RETURN (131–132)
- columna calculada, medida y tabla calculada (132–134)

DAX consulta el modelo semántico. Medidas se evalúan bajo contexto de filtro de la consulta; columnas calculadas se evalúan por fila (se almacenan en Importar), tablas calculadas se crean/actualizan con el modelo; disponibilidad en DirectQuery depende de función y modo. Power Query M prepara datos, SQL consulta motor, DAX calcula sobre modelo. Diferenciar SUM de SUMX, DIVIDE de /, BLANK de NULL de origen. Usar referencias Tabla[columna], [Medida] y comillas simples en nombres con espacios. Operadores aritméticos, comparación, concatenación &, AND/OR con &&/||, paréntesis para precedencia. VAR evalúa en contexto de definición y RETURN devuelve expresión; no asumir que variable se recalcula al cambiar contexto dentro de CALCULATE.

Tutorial: Modelado > Nueva medida, pegar `Ventas = SUMX(FactVenta, FactVenta[cantidad] * FactVenta[precioventa])`; seleccionar tarjeta y comprobar 674. Nueva columna en DimFecha si no existe anio: `anio = YEAR(DimFecha[fecha])`; no crear duplicado. Nueva tabla solo si se necesita calendario alternativo. Visualizar que agregar una columna altera esquema, medida no añade una columna física de resultados. Dar código individual copiable y lugar exacto. Formatear USD y % según significado, sin usar FORMAT en medidas numéricas salvo propósito textual. Separador depende de configuración. Ver libro pp.128–134 para comparación de tipos de cálculo.


## Recursos asociados
- codigo/medidas_dax.md
- datos/controles.json

## Fuentes complementarias
- https://learn.microsoft.com/es-es/dax/dax-overview
- https://learn.microsoft.com/es-es/dax/dax-function-reference
