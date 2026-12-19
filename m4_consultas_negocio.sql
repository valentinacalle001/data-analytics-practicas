-- Consutla 1: Resumen Ejecutivo Mensual

SELECT 
SUM (cantidad * precio_unitario) AS 'Total Facturado',
COUNT (id_venta) AS 'Cantidad de Pedidos',
AVG (cantidad * precio_unitario) AS 'Ticket Promedio', 
MONTH (fecha_venta) as 'Mes'
FROM VENTAS
GROUP BY MONTH (fecha_venta);

-- Consulta 2: Ranking de Productos
SELECT TOP 5
id_producto,
SUM(cantidad) AS 'Unidades Vendidas',
SUM (cantidad * precio_unitario) AS 'Total Facturado'
FROM Ventas
GROUP BY id_producto
ORDER BY 'Total Facturado' desc;

--Consulta 3: Clientes recurrentes:
SELECT
id_cliente,
COUNT (*) AS 'Cantidad de Pedidos' ,
SUM (cantidad * precio_unitario) AS 'total gastado'
FROM Ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1;

-- Consulta 4: Productos por encima/por debajo del promedio

WITH facturacion_por_producto AS (
    SELECT
        id_producto,
        SUM(cantidad * precio_unitario) AS total_facturado
    FROM Ventas
    GROUP BY id_producto)

SELECT
    id_producto,
    total_facturado,
    CASE
        WHEN total_facturado > (
            SELECT AVG(total_facturado)
            FROM facturacion_por_producto
        )
        THEN 'Por encima'
        ELSE 'Por debajo'
    END AS 'Comparacion con el promedio'

FROM facturacion_por_producto;


-- HALLAZGOS:

-- 1. El producto 1 concentra el mayor total facturado.
-- Sin embargo, el producto 2 lidera el ranking en cantidad de unidades vendidas,
-- lo que evidencia una diferencia entre volumen de ventas y facturación.

-- 2. Los clientes recurrentes registrados realizaron únicamente 2 pedidos.
-- Esto representa una oportunidad para implementar estrategias de fidelización
-- que incentiven nuevas compras y aumenten la frecuencia de consumo.

-- 3. Solo dos productos se encuentran por encima del promedio de facturación,
-- mientras que cuatro se encuentran por debajo, lo que evidencia una
-- concentración de los ingresos en una parte del catálogo.