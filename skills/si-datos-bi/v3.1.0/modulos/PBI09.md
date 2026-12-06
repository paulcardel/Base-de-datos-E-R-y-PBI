# PBI09 · Contextos, CALCULATE y filtros

**Referencia principal:** Bisbé York (2022), PDF pp. 144–175. El desarrollo y los ejemplos siguientes son originales.

## Ámbito de consulta
- contexto de filtro visual y DAX (145–147)
- contexto de fila e iteradores (147)
- CALCULATE y transición de contexto (147–149)
- comparaciones y totales (149–155)
- FILTER y panel de filtro (155–159)
- IN, AND, OR, ranking (159–162)
- ALL, REMOVEFILTERS, KEEPFILTERS (162–164)
- integridad y fila BLANK (164–168)
- orden y filtros (168–169)
- relaciones de fecha (169–171)
- USERELATIONSHIP (171–172)
- orden de argumentos y dimensiones de roles (172–175)

Contexto de filtro = subconjunto de valores impuesto por visual, segmentadores, relaciones y expresiones; contexto de fila = fila actual en columna calculada o iterador. Un contexto de fila no filtra automáticamente otras filas como un contexto de filtro. CALCULATE evalúa una expresión en contexto modificado; también realiza transición de contexto cuando existe contexto de fila. Un filtro booleano sobre una columna reemplaza filtro de la misma columna salvo KEEPFILTERS; FILTER devuelve tabla iterando condición. ALL/REMOVEFILTERS quitan filtros según ámbito, ALLSELECTED conserva determinados filtros externos; aclarar denominador. IN para pertenencia; &&/|| y paréntesis para condiciones. No presuponer evaluación secuencial de argumentos de filtro: expresiones anidadas y variables cambian contexto y deben explicarse.

Demostración: matriz cliente x mes, [Ventas] por Alba =188, [Ventas Cuenca]=508 sin otros filtros; seleccionar ciudad Loja, comparar medida con KEEPFILTERS que da BLANK. Mostrar relación de filtro desde dimensión y filas que quedan, no solo fórmula. Total de matriz se evalúa de nuevo, no suma de ratios: ticket total 674/4, no promedio simple de clientes. Ranking con RANKX especificar universo y empates; excluir BLANK si no es candidato. Si faltan claves en hechos, investigar fila desconocida/BLANK y relaciones; no corregir con ALL. Orden de meses y filtros: una columna ordenadora puede participar en contexto; revisar ambas cuando se quita filtro. Fecha de entrega inactiva: USERELATIONSHIP dentro de CALCULATE, solo extendido, considerar RLS y dimensiones de rol. Comparar con SQL equivalente bajo filtros, no llamar a CALCULATE «GROUP BY». Libro: ejemplo de iterador p.147, relaciones inactivas pp.171–172.


## Recursos asociados
- codigo/medidas_dax.md
- datos/controles.json
- modulos/PBI05.md

## Fuentes complementarias
- https://learn.microsoft.com/es-es/dax/calculate-function-dax
- https://learn.microsoft.com/es-es/dax/filter-function-dax
- https://learn.microsoft.com/es-es/dax/userelationship-function-dax
- https://learn.microsoft.com/es-es/dax/rankx-function-dax
