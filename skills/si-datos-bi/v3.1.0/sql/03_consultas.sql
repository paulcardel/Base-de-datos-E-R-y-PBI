-- PostgreSQL: ejecutar cada SELECT por separado para observar su resultado.
SELECT nombre, ciudad FROM horizonte.clientes WHERE ciudad = 'Cuenca' ORDER BY nombre;
SELECT idproducto, producto, preciolista FROM horizonte.productos WHERE preciolista BETWEEN 15 AND 160 ORDER BY preciolista DESC, idproducto;
SELECT p.idpedido,c.nombre,p.fechapedido FROM horizonte.pedidos p JOIN horizonte.clientes c ON c.idcliente=p.idcliente ORDER BY p.idpedido;
SELECT c.idcliente,c.nombre,COUNT(p.idpedido) AS numpedidos FROM horizonte.clientes c LEFT JOIN horizonte.pedidos p ON c.idcliente=p.idcliente GROUP BY c.idcliente,c.nombre ORDER BY c.idcliente;
SELECT d.iddetalle,p.idpedido,p.idcliente,p.fechapedido,x.idproducto,x.producto,d.cantidad,d.precioventa,d.cantidad*d.precioventa AS importe FROM horizonte.detallepedido d JOIN horizonte.pedidos p ON p.idpedido=d.idpedido JOIN horizonte.productos x ON x.idproducto=d.idproducto ORDER BY d.iddetalle;
SELECT idpedido,SUM(cantidad*precioventa) AS total FROM horizonte.detallepedido GROUP BY idpedido ORDER BY idpedido;
SELECT c.idcliente,c.nombre,SUM(d.cantidad*d.precioventa) AS ventas FROM horizonte.clientes c JOIN horizonte.pedidos p ON c.idcliente=p.idcliente JOIN horizonte.detallepedido d ON p.idpedido=d.idpedido GROUP BY c.idcliente,c.nombre ORDER BY ventas DESC;
SELECT c.idcliente,c.nombre,COALESCE(SUM(d.cantidad*d.precioventa),0) AS ventas FROM horizonte.clientes c LEFT JOIN horizonte.pedidos p ON c.idcliente=p.idcliente LEFT JOIN horizonte.detallepedido d ON p.idpedido=d.idpedido GROUP BY c.idcliente,c.nombre ORDER BY c.idcliente;
SELECT p.idcliente,SUM(d.cantidad*d.precioventa) AS ventas FROM horizonte.pedidos p JOIN horizonte.detallepedido d ON p.idpedido=d.idpedido GROUP BY p.idcliente HAVING SUM(d.cantidad*d.precioventa)>=180 ORDER BY ventas DESC;
SELECT SUM(d.cantidad*d.precioventa) AS ventas FROM horizonte.pedidos p JOIN horizonte.detallepedido d ON d.idpedido=p.idpedido WHERE p.fechapedido >= DATE '2026-11-01' AND p.fechapedido < DATE '2026-11-06';
-- CTE y ventana: conservar cada línea mientras se obtiene el total de su pedido.
WITH l AS (SELECT iddetalle,idpedido,cantidad*precioventa AS importe FROM horizonte.detallepedido) SELECT *,SUM(importe) OVER(PARTITION BY idpedido) AS total_pedido FROM l ORDER BY iddetalle;
-- UNION elimina duplicados; UNION ALL los conserva. Ejemplo de dos conjuntos compatibles.
SELECT ciudad FROM horizonte.clientes WHERE idcliente IN (1,2) UNION SELECT ciudad FROM horizonte.clientes WHERE idcliente IN (3,4) ORDER BY ciudad;
-- Transacción reversible para practicar UPDATE. Seleccionar todo este bloque en una copia.
BEGIN;
SELECT * FROM horizonte.productos WHERE idproducto=101;
UPDATE horizonte.productos SET preciolista=26 WHERE idproducto=101;
SELECT * FROM horizonte.productos WHERE idproducto=101;
ROLLBACK;
