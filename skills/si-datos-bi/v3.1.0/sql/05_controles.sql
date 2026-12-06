-- Resultados esperados: 4,5,4,7,674,13,4 respectivamente.
SELECT (SELECT COUNT(*) FROM horizonte.clientes) AS clientes,
 (SELECT COUNT(*) FROM horizonte.productos) AS productos,
 (SELECT COUNT(*) FROM horizonte.pedidos) AS pedidos,
 COUNT(*) AS lineas, SUM(cantidad*precioventa) AS ventas, SUM(cantidad) AS unidades,
 COUNT(DISTINCT idpedido) AS pedidos_con_lineas FROM bi.fact_venta;
-- Debe devolver cero filas: detección de huérfanos en el modelo analítico.
SELECT f.* FROM bi.fact_venta f LEFT JOIN bi.dim_cliente c ON f.idcliente=c.idcliente LEFT JOIN bi.dim_producto p ON f.idproducto=p.idproducto LEFT JOIN bi.dim_fecha t ON f.fecha=t.fecha WHERE c.idcliente IS NULL OR p.idproducto IS NULL OR t.fecha IS NULL;
-- 188,166,320,0, total 674.
SELECT c.nombre,COALESCE(SUM(f.cantidad*f.precioventa),0) AS ventas FROM bi.dim_cliente c LEFT JOIN bi.fact_venta f ON c.idcliente=f.idcliente GROUP BY c.idcliente,c.nombre ORDER BY c.idcliente;
