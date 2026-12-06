# PBI10 · Inteligencia de tiempos

**Referencia principal:** Bisbé York (2022), PDF pp. 176–197. El desarrollo y los ejemplos siguientes son originales.

## Ámbito de consulta
- calendario con Power Query y DAX (177–181)
- YTD y YTD año anterior (182–185)
- acumulados, medias móviles (185–187)
- rangos de fecha (187–188)
- mismo período y períodos anteriores (188–190)
- crecimiento y niveles de jerarquía (190–194)
- parámetros de hipótesis (194–197)

Usar caso extendido con dos años completos y calendario diario continuo. Configurar fecha como Date, relación activa, marcar tabla; crear columnas año, mes, orden. CALENDAR permite rango explícito, CALENDARAUTO toma fechas de otras columnas y puede ampliar rango sin intención. Alternativa M en recetas. Elegir fecha de corte y nivel (día, mes, año); comparar mismo período, no año parcial con año completo. DATESYTD acumula dentro del año; SAMEPERIODLASTYEAR desplaza período; DATESINPERIOD crea ventana móvil anclada a fecha máxima. Diferenciar promedio de ventas por día, promedio de totales por mes y media de hechos; incluir meses sin ventas según pregunta. DATESBETWEEN para intervalo con límites incluidos, verificar rangos.

Tutorial: matriz año/mes y medidas Ventas, Ventas YTD, Ventas AA, Variacion AA; crear cada medida y aplicar formato. Filtrar año 2026, comparar 2025: totales 5869 vs 6704 USD, variación (5869−6704)/6704 ≈ −12.46%. Para meses con filtros, contrastar JSON por mes. Si el año previo no existe, BLANK, no cero; división por cero controlada. Ventana móvil de tres meses: comprobar límites con fechas concretas; para promedio de 3 meses completos definir esos meses y promedio de sus totales. Para distintos niveles usar ISINSCOPE solo si la definición lo requiere. Parámetro de hipótesis desconectado (Modelado > Nuevo parámetro numérico, si disponible) y medida SELECTEDVALUE para simular escenario; no alterar datos. No llamar proyección estadística a un incremento hipotético.


## Recursos asociados
- codigo/medidas_dax.md
- codigo/power_query_recetas.md
- datos/controles.json

## Fuentes complementarias
- https://learn.microsoft.com/es-es/dax/datesytd-function-dax
- https://learn.microsoft.com/es-es/dax/sameperiodlastyear-function-dax
- https://learn.microsoft.com/es-es/dax/datesinperiod-function-dax
- https://learn.microsoft.com/es-es/power-bi/transform-model/desktop-date-tables
