BEGIN;
INSERT INTO horizonte.clientes (idcliente, nombre, ciudad) VALUES
(1, 'Alba', 'Cuenca'),
(2, 'Brisa', 'Loja'),
(3, 'Cima', 'Cuenca'),
(4, 'Delta', 'Azogues');
INSERT INTO horizonte.productos (idproducto, producto, preciolista) VALUES
(101, 'Teclado', 25),
(102, 'Monitor', 160),
(103, 'Mouse', 15),
(104, 'Base', 35),
(105, 'Cable', 8);
INSERT INTO horizonte.pedidos (idpedido, idcliente, fechapedido) VALUES
(1001, 1, '2026-11-01'),
(1002, 2, '2026-11-02'),
(1003, 1, '2026-11-05'),
(1004, 3, '2026-11-06');
INSERT INTO horizonte.detallepedido (iddetalle, idpedido, idproducto, cantidad, precioventa) VALUES
(1, 1001, 101, 2, 24),
(2, 1001, 103, 3, 15),
(3, 1002, 102, 1, 150),
(4, 1002, 105, 2, 8),
(5, 1003, 104, 2, 35),
(6, 1003, 101, 1, 25),
(7, 1004, 102, 2, 160);
COMMIT;
