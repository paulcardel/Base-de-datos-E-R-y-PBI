# PBI03 · Orígenes y conexiones

**Referencia principal:** Bisbé York (2022), PDF pp. 35–62. El desarrollo y los ejemplos siguientes son originales.

## Ámbito de consulta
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

Power Query registra pasos M y muestra vista previa: no es una copia necesariamente completa. El modelo contiene datos importados o consulta origen en DirectQuery. Cerrar y aplicar materializa cambios según modo; las transformaciones normales no editan tablas fuente. Importar copia datos y necesita refresco; DirectQuery consulta origen, puede usar cachés y tiene restricciones; conexión dinámica a modelo publicado y compuesto dependen de características actuales. No equiparar DirectQuery a tiempo real garantizado.

### Conectar PostgreSQL (extensión verificada en Microsoft Learn)
1. Ejecutar scripts BD03 y controlar. Desktop > Inicio > Obtener datos > Más > Base de datos PostgreSQL; seleccionar conector (no pgAdmin). Servidor `localhost:5432`, base `horizonte_lab` si coinciden con laboratorio. Elegir Importar como inicio. Elegir autenticación admitida, usuario de lectura y contraseña en diálogo; validar conexión y cifrado de acuerdo con entorno.
2. Navegador: seleccionar dim_cliente, dim_producto, dim_fecha, fact_venta del esquema bi (o bi_ext). Pulsar Transformar datos. Renombrar tablas según contrato y tipos. Aplicar. En versiones antiguas comprobar Npgsql; documentación indica integrado en Desktop desde diciembre 2019 y gateway desde junio 2025; verificar versión concreta. No instalar drivers innecesarios.
3. Alternativa offline: Inicio > Obtener datos > Texto/CSV; seleccionar cada archivo del mismo caso; UTF-8, delimitador coma, verificar encabezados y cultura del archivo; no mezclar con PostgreSQL. Excel: seleccionar tabla/rango, promover encabezados si hace falta. Carpeta: filtrar extensión y nombres, combinar usando archivo muestra con estructura común, revisar función auxiliar. Web: comprobar permisos y estructura antes de extraer; no compartir secretos.
4. Parámetros: Administrar parámetros para servidor/base/ruta (no contraseñas); configuración de origen para editar permisos y privacidad. En errores, distinguir fila y paso; identificar causa antes de eliminar. Plegado: filtros/proyección tempranos y vistas; ver consulta nativa cuando esté disponible, diagnosticar con herramientas de plegado: opción deshabilitada no prueba por sí sola que no haya plegado. No afirmar que todas las transformaciones pliegan. Comparar tiempo y volumen, no usar SELECT * como regla de producción.
5. En Service, gateway cuando el origen local no es accesible desde nube; verificar credenciales, red, modalidad y programación. No tratar un PBIX con localhost como acceso remoto automático. Figuras 3.1 (p.37), 3.5 (p.39), 3.23–3.26 (pp.53–56) y 3.29 (p.60) enseñan editor, conexión SQL Server (no PostgreSQL), plegado y parámetros. Para tutorial PostgreSQL usar capturas oficiales del conector, no adaptar una captura SQL Server como real.


## Recursos asociados
- modulos/BD03.md
- codigo/conexion_postgresql.m
- datos/DICCIONARIO.md
- visuales/power_query.svg

## Fuentes complementarias
- https://learn.microsoft.com/es-es/power-query/connectors/postgresql
- https://learn.microsoft.com/es-es/power-query/power-query-folding
- https://learn.microsoft.com/es-es/power-bi/connect-data/desktop-use-directquery
- https://learn.microsoft.com/es-es/power-query/privacy-levels
