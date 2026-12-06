# PBI14 · Analítica avanzada

**Referencia principal:** Bisbé York (2022), PDF pp. 301–371. El desarrollo y los ejemplos siguientes son originales.

## Ámbito de consulta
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

Perfil de datos: calidad válido/error/vacío, distribución distintos/únicos, perfil estadístico de columna; verificar alcance de muestra. Columnas/tabla desde ejemplos son inferencias de patrones que se revisan. Matriz de calor con formato condicional muestra valores inusuales, no certifica anomalía. Clústeres agrupan por similitud, no prueban causas; dispersión con ejes adecuados y punto por unidad de análisis; evitar conclusiones con cuatro clientes. Scripts R/Python requieren entorno, paquetes y restricciones de Service; usar datos sintéticos y código auditable, sin enviar datos a terceros sin autorización. Ejemplo Python local: pandas, groupby año-mes, sumar cantidad*precioventa, graficar; separar preparación de visual, no afirmar que motor PBI ejecutó el script. Para IA de texto/imagen, revisar servicio, capacidad, costos y privacidad; no prometer que funciones de 2022 siguen presentes.

En panel Análisis, líneas de referencia, promedio, tendencia, previsión y detección de anomalías dependen de tipo visual y serie; mostrar diferencia entre observación, estimación, intervalo y anomalía. Extendido 24 meses sirve como práctica mecánica, no como pronóstico comercial fiable. Para explicación aumento/disminución, cambios de distribución, cascada/cintas/dispersión, seleccionar punto y opción Analizar si está disponible; revisar variables candidatas y contrastar SQL; asociaciones no implican causalidad. Para influyentes clave, definir resultado, factores y tamaño muestral, evitar fuga de información; árbol de descomposición navega medidas por categorías y puede sugerir segmentos, no causalidad. Narración inteligente debe validar cifras y contexto; no delegar conclusiones sin revisión. Q&A/sinónimos/esquema lingüístico: tema histórico del libro; Microsoft anuncia retirada, comprobar fecha y alternativas oficiales vigentes antes de prometer disponibilidad (fuentes pueden cambiar). Quick insights, mapas y objetos de AppSource dependen de capacidades y permisos. No afirmar que Copilot está disponible ni habilitar servicios sin permiso.

Tutorial: con datos extendidos usar gráfico de líneas por año-mes [Ventas], tarjeta total y matriz calor mes×año; examinar tendencia o previsión si está habilitada, mostrar incertidumbre y distinguir datos simulados. Para Python/R o análisis estadístico, proporcionar código, datos, dependencias, resultado esperado y alcance. Las figuras del libro de pp.335–338 y 353–366 son guía visual histórica; citar ubicación y recuperar documentación actual para herramienta concreta.


## Recursos asociados
- datos/DICCIONARIO.md
- datos/controles.json
- codigo/analitica_python.py

## Fuentes complementarias
- https://learn.microsoft.com/es-es/power-bi/transform-model/desktop-analytics-pane
- https://learn.microsoft.com/es-es/power-bi/visuals/power-bi-visualization-q-and-a
- https://learn.microsoft.com/es-es/power-bi/visuals/power-bi-visualization-key-influencers
- https://learn.microsoft.com/es-es/power-bi/visuals/power-bi-visualization-decomposition-tree
