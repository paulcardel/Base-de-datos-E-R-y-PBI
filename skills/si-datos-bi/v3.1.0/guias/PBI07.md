# PBI07 · Guía de profundización y demostración

Referencia: Bisbé York, 2022, pp. 127–134. Ejercicio original adaptado a Horizonte; no reproduce ejemplo del libro.

## Consultas cubiertas
sintaxis DAX, comentarios, operadores, funciones, VAR/RETURN; columnas/medidas/tablas calculadas.

## Demostración verificable
Comparar ImporteLinea = FactVenta[cantidad] * FactVenta[precioventa] como columna con medida Ventas = SUMX(...). La primera materializa valor por fila en Import; la segunda evalúa según filtros. Crear por separado; comprobar fila 1: 48, total 674. Explicar contexto y tipos; no convertir todas las medidas en columnas.

Para cualquier subtema, recuperar el módulo PBI07, el contrato de datos y el recurso pertinente. Desarrollar a petición definición, supuestos, ejemplo, procedimiento numerado y evidencia visual. No afirmar ejecución ni estado de licencia; verificar UI oficial.
