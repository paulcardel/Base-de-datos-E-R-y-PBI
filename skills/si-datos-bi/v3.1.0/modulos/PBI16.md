# PBI16 · Service, publicación, seguridad y móvil

**Referencia principal:** Bisbé York (2022), PDF pp. 406–430. El desarrollo y los ejemplos siguientes son originales.

## Ámbito de consulta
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

Desktop guarda PBIX; Service publica informe y modelo semántico (antes conjunto de datos). Un informe puede tener varias páginas y objetos interactivos; un dashboard del Service es lienzo de mosaicos. Workspace contiene elementos y roles; linaje muestra dependencias. Flujos preparan datos reutilizables, modelo semántico define relaciones/medidas. Licencias/capacidad y permisos condicionan publicar, compartir, exportar, aplicaciones y características: consultar documentación actual y cuenta institucional; no prometer acceso gratuito general ni confundir Mi área de trabajo con colaboración.

Tutorial: guardar y revisar archivo (solo datos sintéticos). Iniciar sesión si habilitado, Publicar → elegir área permitida, verificar informe y modelo; abrir informe, confirmar 674 o totales extendidos según caso. Para Importar desde servidor local configurar puerta de enlace autorizada en máquina con acceso a PostgreSQL, origen con mismos host/base y credenciales de lectura; probar conexión, refresh manual y programado; revisar historial. No exponer servidor para evitar gateway. Si no hay cuenta/gateway, laboratorio termina en Desktop y explica proceso con ilustración. DirectQuery también requiere conectividad al origen y puede usar gateway.

RLS: Desktop Modelado > Administrar roles, ejemplo rol Cuenca con expresión `DimCliente[ciudad] = "Cuenca"`; Ver como y comprobar 508 en canónico. Publicar; en modelo semántico Service asignar usuarios al rol con permiso; probar usuario y rol reales, revisar que RLS no restringe roles de workspace con permisos de edición como Admin/Member/Contributor. RLS no es ocultar columna ni filtrar visual, no reemplaza seguridad de PostgreSQL. No compartir usando Publicar en web cuando hay datos privados. Para dashboard fijar visuales en panel, revisar disponibilidad de alertas y tipo compatible; no afirmar que todo visual soporta alertas. Exportación/Analyze in Excel y acceso móvil requieren permisos y capacidades; probar diseño móvil, filtros y navegación. Distinguir captura de tutorial de evidencia real de publicación. Libro 16.6 p.418 muestra puerta de enlace, pp.418–421 seguridad; interfaz y licencias actuales priman para pasos.


## Recursos asociados
- datos/DICCIONARIO.md
- modulos/PBI03.md
- codigo/medidas_dax.md

## Fuentes complementarias
- https://learn.microsoft.com/es-es/power-bi/connect-data/service-gateway-onprem
- https://learn.microsoft.com/es-es/power-bi/collaborate-share/service-new-workspaces
- https://learn.microsoft.com/es-es/fabric/security/service-admin-row-level-security
- https://learn.microsoft.com/es-es/power-bi/fundamentals/service-features-license-type
