BEGIN;
CREATE SCHEMA bi;
CREATE VIEW bi.dim_cliente AS SELECT idcliente,nombre,ciudad FROM horizonte.clientes;
CREATE VIEW bi.dim_producto AS SELECT idproducto,producto,preciolista FROM horizonte.productos;
CREATE VIEW bi.dim_fecha AS SELECT g::date AS fecha FROM generate_series(timestamp '2026-01-01', timestamp '2026-12-31', interval '1 day') AS g;
CREATE VIEW bi.fact_venta AS SELECT d.iddetalle,d.idpedido,p.idcliente,d.idproducto,p.fechapedido AS fecha,d.cantidad,d.precioventa FROM horizonte.detallepedido d JOIN horizonte.pedidos p ON d.idpedido=p.idpedido;
COMMIT;
-- No unir una tabla de metas mensuales a esta fact de líneas: cambiaría la granularidad.
