-- Pre entrega 5: Consultas con JOINs para el proyecto

--Consulta 1:

SELECT v.id_producto, v.cantidad, v.precio_unitario, v.fecha_venta, (v.cantidad * v.precio_unitario) as 'total_de_venta',
c.id_cliente,
p.nombre_producto, 
cat.nombre_categoria, cat.descripcion as 'descripcion_categoria'
FROM ventas as v
INNER JOIN clientes as c 
ON v.id_cliente = c.id_cliente

INNER JOIN productos as p
ON p.id_producto = v.id_producto

INNER JOIN categorias as cat 
ON p.id_categoria = cat.id_categoria;

-- Hallazgo: todos los clientes realizaron como mínimo una compra

--Paso previo consultas 2 y 3: agregar productos y clientes sin ventas

INSERT INTO clientes (id_cliente, nombre, email, ciudad, fecha_registro) 
VALUES
  (6, 'Julián Ortiz', 'julian@mail.com', 'Salta',   '2024-03-20'),
  (7, 'Sofía Paz',    'sofia@mail.com',  'Neuquén', '2024-03-22');

INSERT INTO productos (id_producto, nombre_producto, id_categoria, precio, stock, activo) 
VALUES
  (7, 'Webcam HD', 2, 65.00, 25, 1);

--Consulta 2: Clientes sin ventas (LEFT JOIN)

SELECT c.nombre, c.email, c.fecha_registro,
v.id_venta
FROM clientes as c
LEFT JOIN ventas as v
ON c.id_cliente = v.id_cliente
where v.id_venta IS NULL;

--Hallazgo: tenemos dos clientes registrados que aún no han realizado compras

--Consulta 3 : Productos sin ventas (LEFT JOIN) 

SELECT
p.nombre_producto, p.id_categoria, p.precio,
v.id_venta
FROM productos as p
LEFT JOIN ventas as v
ON p.id_producto = v.id_producto
where v.id_venta IS NULL;

--Hallazgo: El producto 'webcam HD' aún no ha sido vendido

--Consulta 4 — Consolidado por canal (UNION ALL)
SELECT
    canal,
    SUM(total) AS total_canal
FROM (
    SELECT
        fecha_venta,
        cantidad * precio_unitario AS total,
        'Primer semestre' AS canal
    FROM ventas
    WHERE MONTH(fecha_venta) BETWEEN 1 AND 6

    UNION ALL

    SELECT
        fecha_venta,
        cantidad * precio_unitario AS total,
        'Segundo semestre' AS canal
    FROM ventas
    WHERE MONTH(fecha_venta) BETWEEN 7 AND 12

) AS consolidado

GROUP BY canal;

--Hallazgo: todas las ventas registradas corresponden al primer semestre