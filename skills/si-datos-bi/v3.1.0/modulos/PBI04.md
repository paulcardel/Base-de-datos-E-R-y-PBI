# PBI04 · Transformación y lenguaje M

**Referencia principal:** Bisbé York (2022), PDF pp. 63–97. El desarrollo y los ejemplos siguientes son originales.

## Ámbito de consulta
- limpieza, espacios, nulos, columnas innecesarias (64–66)
- extraer texto y columna desde ejemplos (67–70)
- duplicados y agrupar (70–71)
- tipos y cultura, fechas y encabezados (71–77)
- columnas condicionales, fechas, rangos (77–81)
- unpivot, pivot, transponer, dividir, combinar columnas (81–87)
- merge, anti join y append, Excel múltiple (87–94)
- referencia vs duplicar (94–95)
- Editor avanzado, consulta en blanco, carga y carpetas (95–97)

Cada transformación crea un paso reutilizable. Primero inspeccionar calidad, tipo y grano; seleccionar solo columnas necesarias y filtrar registros con justificación; decidir el tratamiento de faltantes y errores. No deduplicar hechos solo por igualdad de valor. Perfil/calidad/distribución puede estar limitado a una muestra; elegir conjunto completo si se necesita certificar. Ajustar tipos y cultura antes de cálculos. Identificador entero no se suma; texto con ceros iniciales puede requerir texto.

Tutorial sobre `practica_power_query.csv`: importar sin convertir de forma prematura; Recortar cliente, revisar duplicados exactos con regla explícita; cambiar tipo de fecha e importe usando configuración regional en-US (MM/dd/yyyy y punto). Cima contiene errores intencionales, conservar consulta de errores y revisar. Duplicar o referenciar según necesidad; crear consulta de datos válidos sin perder trazabilidad. Para columna condicional: Agregar columna > Columna condicional, definir orden de condiciones, revisar tipo. Para extraer fecha usar año/mes y calcular edades cumplidas con lógica adecuada si se pide; para rangos definir límites, no confundir con redondeo. Para texto por ejemplo comprobar M generado y casos nuevos.

Transformaciones de estructura: unpivot conserva atributos como filas; ejemplo dos meses por cliente → cuatro filas; pivot requiere función de agregación si hay varios valores por celda; transponer rota ejes y puede requerir promover encabezados; dividir por delimitador en columnas o filas según grano; combinar texto sin perder claves. Merge: combinar por columnas compatibles; validar unicidad en lado uno antes de expandir. Anti join identifica huérfanos; append apila filas por nombre de columna (tipos compatibles), no une por ID. Mostrar entradas y salidas reales de cada paso. Usar editor avanzado para consulta let/in; parámetros y staging con carga deshabilitada cuando corresponda. Ver recetas M ejecutables de ejemplo aislado. Figuras 4.14–4.16 (pp.74–75) muestran cultura; 4.23–4.24 (p.82) antes/después de unpivot.


## Recursos asociados
- codigo/power_query_recetas.md
- datos/practica_power_query.csv
- datos/DICCIONARIO.md

## Fuentes complementarias
- https://learn.microsoft.com/es-es/power-query/power-query-what-is-power-query
- https://learn.microsoft.com/es-es/power-query/unpivot-column
- https://learn.microsoft.com/es-es/power-query/merge-queries-overview
- https://learn.microsoft.com/es-es/power-query/append-queries
