-- Ejecutar después de 01,02,04,06 en una base nueva de laboratorio.
DO $$
BEGIN
 IF (SELECT count(*) FROM bi.fact_venta) <> 7 OR (SELECT sum(cantidad*precioventa) FROM bi.fact_venta) <> 674 OR (SELECT sum(cantidad) FROM bi.fact_venta) <> 13 OR (SELECT count(DISTINCT idpedido) FROM bi.fact_venta) <> 4 THEN RAISE EXCEPTION 'Caso canonico incorrecto'; END IF;
 IF (SELECT count(*) FROM bi.dim_fecha) <> 365 THEN RAISE EXCEPTION 'Calendario canonico incorrecto'; END IF;
 IF (SELECT count(*) FROM bi_ext.fact_venta) <> 96 OR (SELECT count(DISTINCT idpedido) FROM bi_ext.fact_venta) <> 48 OR (SELECT sum(cantidad*precioventa) FROM bi_ext.fact_venta) <> 12573 OR (SELECT sum(cantidad*costounitario) FROM bi_ext.fact_venta) <> 7699 THEN RAISE EXCEPTION 'Caso extendido incorrecto'; END IF;
 IF (SELECT count(*) FROM bi_ext.dim_fecha) <> 730 THEN RAISE EXCEPTION 'Calendario extendido incorrecto'; END IF;
 IF (SELECT sum(cantidad*precioventa) FROM bi_ext.fact_venta WHERE fecha >= DATE '2025-01-01' AND fecha < DATE '2026-01-01') <> 6704 THEN RAISE EXCEPTION 'Anio 2025 incorrecto'; END IF;
 IF (SELECT sum(cantidad*precioventa) FROM bi_ext.fact_venta WHERE fecha >= DATE '2026-01-01' AND fecha < DATE '2027-01-01') <> 5869 THEN RAISE EXCEPTION 'Anio 2026 incorrecto'; END IF;
END $$;
SELECT 'Controles PostgreSQL aprobados' AS resultado;
