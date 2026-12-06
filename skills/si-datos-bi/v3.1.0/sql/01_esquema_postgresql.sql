-- Ejecutar en una base nueva de prácticas: horizonte_lab. No ejecutar en producción.
-- Esquemas nuevos; si ya existen, detenerse y usar otra base. No hay DROP automático.
BEGIN;
CREATE SCHEMA horizonte;
CREATE TABLE horizonte.clientes (idcliente integer PRIMARY KEY, nombre varchar(60) NOT NULL CHECK (btrim(nombre) <> ''), ciudad varchar(60) NOT NULL CHECK (btrim(ciudad) <> ''));
CREATE TABLE horizonte.productos (idproducto integer PRIMARY KEY, producto varchar(80) NOT NULL, preciolista numeric(12,2) NOT NULL CHECK (preciolista >= 0));
CREATE TABLE horizonte.pedidos (idpedido integer PRIMARY KEY, idcliente integer NOT NULL REFERENCES horizonte.clientes(idcliente), fechapedido date NOT NULL);
CREATE TABLE horizonte.detallepedido (iddetalle integer PRIMARY KEY, idpedido integer NOT NULL REFERENCES horizonte.pedidos(idpedido), idproducto integer NOT NULL REFERENCES horizonte.productos(idproducto), cantidad integer NOT NULL CHECK (cantidad > 0), precioventa numeric(12,2) NOT NULL CHECK (precioventa >= 0));
CREATE INDEX ix_pedidos_cliente ON horizonte.pedidos(idcliente);
CREATE INDEX ix_detalle_pedido ON horizonte.detallepedido(idpedido);
CREATE INDEX ix_detalle_producto ON horizonte.detallepedido(idproducto);
COMMIT;
