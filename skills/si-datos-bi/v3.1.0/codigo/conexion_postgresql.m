// Consulta en blanco > Editor avanzado. Renombrar consulta FactVenta.
// Parámetros ilustrativos: sustituir servidor y base por los propios. No almacenar contraseñas en M.
let
    Origen = PostgreSQL.Database("localhost:5432", "horizonte_lab"),
    Fact = Origen{[Schema="bi", Item="fact_venta"]}[Data],
    Tipos = Table.TransformColumnTypes(Fact, {{"iddetalle", Int64.Type}, {"idpedido", Int64.Type}, {"idcliente", Int64.Type}, {"idproducto", Int64.Type}, {"fecha", type date}, {"cantidad", Int64.Type}, {"precioventa", Currency.Type}})
in
    Tipos
// Alternativa: navegador gráfico; comprobar clave de navegación generada en la versión usada. Para bi_ext seleccionar esquema bi_ext y tipar columnas adicionales.
