# Recetas M — Editor avanzado, cada consulta por separado
Para ejemplos aislados se usa #table: no requiere rutas. Para datos reales, sustituir Origen por el paso anterior. No confundir código de columna personalizada (solo expresión de fila) con consulta completa `let ... in`.

## Tipos, cultura, calidad y duplicados
```powerquery
let
    Origen = #table(type table [cliente=text, fecha_texto=text, importe_texto=text], {{" Alba ","01/31/2026","24.50"},{" Alba ","01/31/2026","24.50"},{"Brisa","02/15/2026","15.00"}}),
    Limpio = Table.TransformColumns(Origen, {{"cliente", Text.Trim, type text}}),
    Tipos = Table.TransformColumnTypes(Limpio, {{"fecha_texto", type date},{"importe_texto", Currency.Type}}, "en-US"),
    Unicos = Table.Distinct(Tipos)
in Unicos
```
2 filas, 24.50 y 15.00. No usar Table.Distinct como solución universal a hechos duplicados. Para datos inválidos crear consulta de referencia y usar Table.SelectRowsWithErrors; conservar evidencias. Para separar errores del conjunto válido usar Table.RemoveRowsWithErrors tras justificar.

## Unpivot (presupuesto ancho, no fact canónica)
```powerquery
let
    Origen = #table(type table [cliente=text, enero=number, febrero=number], {{"Alba",40,50},{"Brisa",10,20}}),
    Largo = Table.UnpivotOtherColumns(Origen,{"cliente"},"mes","meta")
in Largo
```
4 filas y suma 120. Pivot inverso con Table.Pivot y agregación explícita si hay más de un valor por par cliente/mes. Para transponer usar Table.Transpose y luego Table.PromoteHeaders si corresponde.

## Merge, append y group
- Merge: Table.NestedJoin(Hechos,{"idcliente"},Clientes,{"idcliente"},"Cliente",JoinKind.LeftOuter); expandir nombre con Table.ExpandTableColumn. Asegurar unicidad en Clientes antes de expandir: 7 filas siguen siendo 7.
- Anti join: Table.NestedJoin(Hechos,{"idcliente"},Clientes,{"idcliente"},"SinCliente",JoinKind.LeftAnti); en canónico 0 filas.
- Append: Table.Combine({Enero,Febrero}); mismo significado por nombre de columna; alinear tipos y controlar suma de filas.
- Group: Table.Group(Origen,{"cliente"},{{"Total", each List.Sum([importe]), type number}}); requiere columna importe numérica. No confundir quitar duplicados con agregar.
- Columna condicional: Table.AddColumn(Origen,"nivel",each if [cantidad]>=3 then "Alta" else "Normal", type text). Texto: Text.BeforeDelimiter, Text.Trim, Text.Split. Rangos: Number.RoundDown([cantidad]/5)*5; especificar extremos. Fechas: Date.Year, Date.Month; no redondear edad como si fuera años cumplidos.
- Referencia: nueva consulta `= NombreConsulta`; duplicar copia pasos iniciales y no sigue cambios posteriores de la original. Deshabilitar carga de staging cuando no haga falta en modelo; no deshabilitar actualización a ciegas.

## Enriquecer DimFecha (consulta importada o CSV ya tipada)
```powerquery
let
    Origen = #table(type table [fecha=date], List.Transform(List.Dates(#date(2025,1,1),730,#duration(1,0,0,0)), each {_})),
    Anio = Table.AddColumn(Origen,"anio",each Date.Year([fecha]),Int64.Type),
    Mes = Table.AddColumn(Anio,"mes_num",each Date.Month([fecha]),Int64.Type),
    Nombre = Table.AddColumn(Mes,"mes",each Date.MonthName([fecha],"es-EC"),type text),
    AnioMes = Table.AddColumn(Nombre,"anio_mes",each Date.ToText([fecha],"yyyy-MM"),type text)
in AnioMes
```
Usar 365 desde 2026-01-01 en canónico. O tomar la consulta de calendario ya cargada como Origen (sin autorreferencia). Ordenar mes por mes_num en el modelo.

## Merge autónomo: consulta en blanco > Editor avanzado
```powerquery
let
    Clientes = #table(type table [idcliente=Int64.Type,nombre=text], {{1,"Alba"},{2,"Brisa"},{3,"Cima"}}),
    Lineas = #table(type table [idcliente=Int64.Type,importe=number], {{1,48},{1,45},{2,166},{99,12}}),
    Union = Table.NestedJoin(Lineas,{"idcliente"},Clientes,{"idcliente"},"Cliente",JoinKind.LeftOuter),
    Expandido = Table.ExpandTableColumn(Union,"Cliente",{"nombre"},{"nombre"})
in Expandido
```
Ejemplo aislado con huérfano intencional: 4 filas, cliente 99 con nombre null, suma 271. No pertenece al caso canónico. Para anti join cambiar JoinKind.LeftOuter a JoinKind.LeftAnti y devolver Union sin expandir; 1 fila, id 99.

## Append y agrupación autónomos
```powerquery
let
    Enero = #table(type table [cliente=text,importe=number], {{"Alba",40},{"Brisa",10}}),
    Febrero = #table(type table [cliente=text,importe=number], {{"Alba",50},{"Brisa",20}}),
    Apilado = Table.Combine({Enero,Febrero}),
    Totales = Table.Group(Apilado,{"cliente"},{{"Total",each List.Sum([importe]),type number}})
in Totales
```
4 filas apiladas, 2 grupos: Alba 90, Brisa 30. Total 120. No afirmar ejecución de M en este entorno.
