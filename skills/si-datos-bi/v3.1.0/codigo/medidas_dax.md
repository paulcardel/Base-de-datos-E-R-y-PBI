# DAX — medidas de referencia
Usar nombres de tablas y columnas del DICCIONARIO. Crear cada medida por separado en Modelado > Nueva medida; las definiciones de tabla/columna se crean en su opción propia. Fórmulas con coma; adaptar separador de argumentos según configuración regional sin cambiar nombres. Nunca afirmar ejecución de DAX sin motor. Resultados se comprueban con controles.json y SQL.

## Base (ambos casos)
```dax
Ventas = SUMX(FactVenta, FactVenta[cantidad] * FactVenta[precioventa])
```
```dax
Unidades = SUM(FactVenta[cantidad])
```
```dax
Pedidos = DISTINCTCOUNT(FactVenta[idpedido])
```
```dax
Lineas = COUNTROWS(FactVenta)
```
```dax
Ventas visibles = COALESCE([Ventas], 0)
```
```dax
Ticket medio = DIVIDE([Ventas], [Pedidos])
```
Canónico: 674, 13, 4, 7, 674, 168.50. Delta BLANK para Ventas, 0 para Ventas visibles. Pedidos cuenta pedidos con líneas, no todas las cabeceras. Ticket medio no es promedio de líneas.

## Filtros y contextos
```dax
Ventas Cuenca = CALCULATE([Ventas], DimCliente[ciudad] = "Cuenca")
```
Canónico 508 sin otros filtros. CALCULATE reemplaza filtro existente en ciudad; usar KEEPFILTERS para intersección. Ejemplo:
```dax
Ventas Cuenca interseccion = CALCULATE([Ventas], KEEPFILTERS(DimCliente[ciudad] = "Cuenca"))
```
```dax
Cuota cliente = DIVIDE([Ventas], CALCULATE([Ventas], REMOVEFILTERS(DimCliente)))
```
Denominador quita filtros de DimCliente, conserva fecha y producto. Bajo un filtro de ciudad puede sumar menos de 100% para los clientes mostrados; si se quiere conservar ciudad usar otra definición. Ranking dinámico:
```dax
Ranking cliente = IF(ISINSCOPE(DimCliente[nombre]) && NOT ISBLANK([Ventas]), RANKX(FILTER(ALL(DimCliente[nombre]), NOT ISBLANK([Ventas])), [Ventas], , DESC, DENSE))
```
Ejemplo para matriz por nombre (nombres únicos en este caso), sin otro filtro de cliente; si nombres no son únicos usar clave y diseñar universo explícito. El total queda BLANK. Sin filtro de ciudad, Cima 1, Alba 2, Brisa 3; Delta BLANK. El total de matriz se recalcula en su contexto; no sumar porcentajes o tickets de filas. ALL y REMOVEFILTERS son modificadores con matices; no confundir con ALLSELECTED. Para usar una medida en predicado iterado, FILTER sobre una tabla de dimensiones (no escanear fact sin necesidad).

## Tiempo (preferir extendido)
Marcar DimFecha como tabla de fechas, columna fecha única, sin blancos, años completos, relación activa. Crear medidas:
```dax
Ventas YTD = CALCULATE([Ventas], DATESYTD(DimFecha[fecha]))
```
```dax
Ventas AA = CALCULATE([Ventas], SAMEPERIODLASTYEAR(DimFecha[fecha]))
```
```dax
Variacion AA = VAR Anterior = [Ventas AA] RETURN IF(NOT ISBLANK(Anterior), DIVIDE([Ventas] - Anterior, Anterior))
```
```dax
Ventas 3 meses = CALCULATE([Ventas], DATESINPERIOD(DimFecha[fecha], MAX(DimFecha[fecha]), -3, MONTH))
```
Esta última usa intervalo móvil y fecha máxima del contexto, no necesariamente tres meses naturales completos. Mostrar en eje mes y contrastar con SQL. No rellenar año anterior inexistente con 0 para calcular crecimiento. Para comparar fechas de entrega, relación inactiva requerida:
```dax
Ventas por entrega = CALCULATE([Ventas], USERELATIONSHIP(DimFecha[fecha], FactVenta[fechaentrega]))
```
Solo extendido. Restricciones con RLS: verificar documentación; usar dimensión de rol separada si se necesita filtro independiente.

## Rentabilidad (solo extendido)
```dax
Costo = SUMX(FactVenta, FactVenta[cantidad] * FactVenta[costounitario])
```
```dax
Margen = [Ventas] - [Costo]
```
```dax
Margen % = DIVIDE([Margen], [Ventas])
```
Margen bruto de ejemplo, no beneficio neto. No inventar costo en caso canónico. Para hipótesis crear tabla desconectada con parámetro numérico; medida usa SELECTEDVALUE, p.ej. `Ventas escenario = [Ventas] * (1 + SELECTEDVALUE(Hipotesis[Hipotesis],0))` si esa tabla/columna existe. No sumar el parámetro a hechos.

## Calendario alternativo en DAX (Nueva tabla, solo si no se importó DimFecha)
```dax
DimFecha = ADDCOLUMNS(CALENDAR(DATE(2025,1,1), DATE(2026,12,31)), "anio", YEAR([Date]), "mes_num", MONTH([Date]), "mes", FORMAT([Date], "MMMM", "es-EC"), "anio_mes", FORMAT([Date], "yyyy-MM"))
```
Renombrar Date a fecha antes de relaciones; para canónico cambiar inicio a 2026. Si calendario importado no crear otro con mismo nombre. Medidas, columnas calculadas y tablas calculadas tienen distintos lugares y momentos de evaluación.
