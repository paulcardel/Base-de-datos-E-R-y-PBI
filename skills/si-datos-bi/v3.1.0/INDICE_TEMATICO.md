# Índice temático de navegación

Elegir módulo por tema o página; no exigir orden de estudio. Los números entre paréntesis son páginas del libro, salvo módulos BD que son extensiones.

## BD01 — Diseño conceptual y modelo relacional (—)
Archivo: `modulos/BD01.md`
- Entidad e instancia
- atributo y dominio
- relación E-R y relación matemática
- Chen y pata de cuervo
- cardinalidad y participación
- atributo multivaluado, derivado y compuesto
- entidad débil
- generalización y especialización
- claves candidatas, primaria y foránea
- transformación E-R a tablas
- dependencias funcionales
- 1FN, 2FN, 3FN
- anomalías y descomposición

## BD02 — Álgebra relacional y SQL (—)
Archivo: `modulos/BD02.md`
- selección, proyección
- producto cartesiano
- unión, intersección, diferencia
- renombramiento
- JOIN interno y externo
- SQL SELECT, FROM, WHERE
- DISTINCT, ORDER BY
- AND, OR, NOT, LIKE, IN, BETWEEN
- NULL y lógica ternaria
- GROUP BY, HAVING, COUNT, SUM, AVG
- subconsultas, EXISTS
- CTE, ventanas
- DDL, DML, DCL, transacciones
- dialectos Access y PostgreSQL

## BD03 — PostgreSQL y pgAdmin (—)
Archivo: `modulos/BD03.md`
- instalar PostgreSQL y pgAdmin
- servidor, puerto, host, database, esquema
- registro de servidor y autenticación
- Query Tool, Object Explorer, Data Output
- CREATE DATABASE y CREATE SCHEMA
- tipos, constraints, PK/FK
- carga INSERT y CSV
- vistas, índices, EXPLAIN
- roles de lectura
- backup restore
- transacciones
- diagnóstico conexión

## BD04 — De OLTP a BI y modelo dimensional (—)
Archivo: `modulos/BD04.md`
- Business Intelligence
- OLTP vs OLAP
- ETL y ELT
- data warehouse y data mart
- hechos, dimensiones, granularidad
- KPI y trazabilidad
- PostgreSQL a Power BI
- seguridad, refresh y controles

## PBI01 — Introducción a Power BI (18–23)
Archivo: `modulos/PBI01.md`
- antecedentes Excel, Power Pivot y SQL Server BI (19)
- Desktop, Service, Mobile (19–22)
- flujo de trabajo (21)
- roles de diseño, administración y consumo (22–23)

## PBI02 — Power BI Desktop y su entorno (24–34)
Archivo: `modulos/PBI02.md`
- descarga e inicio (25–27)
- vistas Informe, Datos/Tabla y Modelo (29–31)
- cinta, paneles, Transformar datos (31–33)
- versión, configuración y sesión (33–34)

## PBI03 — Orígenes y conexiones (35–62)
Archivo: `modulos/PBI03.md`
- panel Consultas, vista previa y pasos (36–40)
- CSV, TXT, Excel, carpetas, múltiples archivos (41–47)
- web y tablas por ejemplo (47–49)
- modelos semánticos, flujos, Azure (49–52)
- bases relacionales y expansión (52–54)
- Importar, DirectQuery, conexión dinámica, compuesto (54–55)
- plegado, diagnóstico, errores (55–57)
- orígenes, parámetros y privacidad (57–61)
- aplicar cambios (61–62)
- conector PostgreSQL (extensión)

## PBI04 — Transformación y lenguaje M (63–97)
Archivo: `modulos/PBI04.md`
- limpieza, espacios, nulos, columnas innecesarias (64–66)
- extraer texto y columna desde ejemplos (67–70)
- duplicados y agrupar (70–71)
- tipos y cultura, fechas y encabezados (71–77)
- columnas condicionales, fechas, rangos (77–81)
- unpivot, pivot, transponer, dividir, combinar columnas (81–87)
- merge, anti join y append, Excel múltiple (87–94)
- referencia vs duplicar (94–95)
- Editor avanzado, consulta en blanco, carga y carpetas (95–97)

## PBI05 — Modelo tabular (98–108)
Archivo: `modulos/PBI05.md`
- tablas, columnas, granularidad y cardinalidad de columnas (99–101)
- relaciones, cardinalidad y filtro (101–105)
- propiedades del modelo (105–108)

## PBI06 — Optimización del modelo (109–126)
Archivo: `modulos/PBI06.md`
- tabla única, copo de nieve, estrella (110–113)
- diagnóstico de rendimiento (113–114)
- transformar tabla única/copo a estrella (114–116)
- relación 1:1 (116–118)
- dimensiones de roles (118–119)
- jerarquía padre-hijo (119–120)
- filtro bidireccional (120)
- calendario, fecha automática y marcado (120–124)
- principios de diseño (124–126)

## PBI07 — Fundamentos de DAX (127–134)
Archivo: `modulos/PBI07.md`
- expresiones, referencias (128–130)
- formato, comentarios, operadores, funciones (130–132)
- variables VAR RETURN (131–132)
- columna calculada, medida y tabla calculada (132–134)

## PBI08 — Medidas base y reutilización (135–143)
Archivo: `modulos/PBI08.md`
- agregaciones implícitas vs medidas explícitas (136–137)
- agregados una columna (138)
- iteración varias columnas (139)
- varias tablas y RELATED (140)
- reutilizar medidas (141–142)
- DIVIDE y ausencia de datos (143)

## PBI09 — Contextos, CALCULATE y filtros (144–175)
Archivo: `modulos/PBI09.md`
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

## PBI10 — Inteligencia de tiempos (176–197)
Archivo: `modulos/PBI10.md`
- calendario con Power Query y DAX (177–181)
- YTD y YTD año anterior (182–185)
- acumulados, medias móviles (185–187)
- rangos de fecha (187–188)
- mismo período y períodos anteriores (188–190)
- crecimiento y niveles de jerarquía (190–194)
- parámetros de hipótesis (194–197)

## PBI11 — Modelo, visualizaciones y DAX (198–221)
Archivo: `modulos/PBI11.md`
- relación ausente, columna errónea, coincidencia casual y tipo incompatible (200–208)
- orden funcional (208–209)
- categoría ubicación e imagen (209–212)
- no resumir identificadores y agregados (212–214)
- tipo y formato (214–215)
- ocultar objetos (215–218)
- jerarquías visuales y del modelo (218–221)

## PBI12 — Visualizaciones y sus propiedades (222–270)
Archivo: `modulos/PBI12.md`
- páginas y objetos (223–225)
- elección de gráfico (225–228)
- crear, campos, formato, analytics, unidades (228–236)
- tarjeta y tarjetas múltiples (237)
- medidor y KPI (238–239)
- barras, columnas, líneas, áreas y combinados (240–244)
- circular, anillo, treemap (245–247)
- embudo (248)
- tabla, matriz y minigráficos (249–252)
- cascada, cintas, dispersión (253–258)
- mapas (259–264)
- modo enfoque, opciones, colores y formato condicional (265–270)

## PBI13 — Filtros e interacción (271–300)
Archivo: `modulos/PBI13.md`
- filtrar vs resaltar (272–276)
- editar interacciones (276–277)
- segmentadores texto, numérico, fecha, relativo y selección (277–282)
- sincronizar (282–284)
- panel filtro visual/página/informe (284–288)
- incluir/excluir (288–291)
- drill down (291–294)
- drillthrough (294–297)
- tooltip y página especial (297–300)

## PBI14 — Analítica avanzada (301–371)
Archivo: `modulos/PBI14.md`
- perfil calidad, distribución y columna (302–306)
- columna y tabla por ejemplos (306–309)
- scripts Python/R (309–312)
- IA de imágenes y texto Azure (312–315)
- clústeres, dispersión y matriz de calor (315–320)
- conclusiones rápidas y de página (320–323)
- visuales R/Python (323–325)
- Analizar aumento/disminución y distribuciones (325–332)
- panel Análisis, estadística y tendencia (333–335)
- previsión y anomalías (335–340)
- simetría y control de calidad (340–343)
- Q&A, sinónimos, esquema lingüístico (343–352)
- influenciadores clave, segmentos (353–358)
- árbol de descomposición y AI (359–362)
- narración inteligente (363–368)
- visuales adicionales (369–371)

## PBI15 — Comunicación visual e historias de datos (372–405)
Archivo: `modulos/PBI15.md`
- storytelling y accesibilidad (373–377)
- configuración, ocultar páginas (377–379)
- diseño, alineación y móvil (379–384)
- botones, estados, acciones (384–388)
- navegador de páginas (388–389)
- elementos estáticos (389–391)
- marcadores, estado, grupos, recorrido, acciones, navegador (391–398)
- panel Selección (398–400)
- temas y personalización (400–405)

## PBI16 — Service, publicación, seguridad y móvil (406–430)
Archivo: `modulos/PBI16.md`
- Service, panel vs informe (407–408)
- cuenta, licencias y publicar (408–410)
- inicio, panel lateral, Mi área de trabajo y linaje (410–414)
- modelos semánticos, flujos, Excel (414–417)
- gateway, credenciales y actualización (417–418)
- RLS roles y usuarios (418–421)
- crear/explorar/editar/exportar informes (421–423)
- paneles, mosaicos, alertas (423–426)
- colaboración y áreas (426–427)
- Mobile paneles e informes (427–430)
