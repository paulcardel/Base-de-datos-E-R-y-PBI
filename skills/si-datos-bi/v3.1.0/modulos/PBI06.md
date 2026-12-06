# PBI06 · Optimización del modelo

**Referencia principal:** Bisbé York (2022), PDF pp. 109–126. El desarrollo y los ejemplos siguientes son originales.

## Ámbito de consulta
- tabla única, copo de nieve, estrella (110–113)
- diagnóstico de rendimiento (113–114)
- transformar tabla única/copo a estrella (114–116)
- relación 1:1 (116–118)
- dimensiones de roles (118–119)
- jerarquía padre-hijo (119–120)
- filtro bidireccional (120)
- calendario, fecha automática y marcado (120–124)
- principios de diseño (124–126)

Comenzar por grano y preguntas de negocio; estrella con dimensiones que filtran una fact. Comparar tabla única (atributos repetidos), copo (varios niveles de dimensión) y estrella; no imponer desnormalización al OLTP. Para 1:1 estudiar si fusionar tiene sentido; no unir automáticamente entidades con ciclos de vida diferentes. Para roles de fecha pedido/entrega, usar una relación activa y medida USERELATIONSHIP o dimensiones de rol distintas si ambos filtros deben ser simultáneos. Jerarquía padre-hijo puede aplanarse en niveles consistentes, tratar profundidad y huérfanos; PATH requiere requisitos de ID/padre, no usarlo a ciegas. Filtro bidireccional puede generar ambigüedad: partir de único, justificar excepciones.

Calendario: un día por fila, rango completo que cubra todos los hechos, sin nulos ni duplicados; marcar como tabla de fechas para inteligencia clásica, desactivar fecha/hora automática cuando no se use. Crear año, mes número, etiqueta, ordenar por número; usar año-mes en series interanuales. Diagnóstico: Analizador de rendimiento (localizar en interfaz actual), medir visual, consulta DAX, otros tiempos; revisar tamaño, cardinalidad, columnas innecesarias, relaciones y plegado. No recomendar todas las columnas calculadas ni eliminarlas indiscriminadamente; decidir SQL/M/DAX según semántica y coste. Ilustración del libro 6.4 (p.113) muestra estrella; diseñar esquema propio de Horizonte.


## Recursos asociados
- modulos/BD04.md
- visuales/estrella.svg
- codigo/power_query_recetas.md
- codigo/medidas_dax.md

## Fuentes complementarias
- https://learn.microsoft.com/es-es/power-bi/guidance/star-schema
- https://learn.microsoft.com/es-es/power-bi/guidance/relationships-bidirectional-filtering
- https://learn.microsoft.com/es-es/power-bi/transform-model/desktop-date-tables
