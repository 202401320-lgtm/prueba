--COUNT()

--Ejemplo 1
SELECT COUNT(*) AS total_ordenes
FROM ordenes;

--Ejemplo 2
SELECT 
    estado,
    COUNT(*) AS cantidad_ordenes
FROM ordenes
GROUP BY estado
ORDER BY cantidad_ordenes DESC;

--Ejemplo 3
SELECT 
    estado,
    COUNT(*) AS cantidad_ordenes
FROM ordenes
GROUP BY estado
ORDER BY cantidad_ordenes DESC;

--Ejemplo 4
SELECT COUNT(*) AS total_productos
FROM producto;

--SUM()

--Ejemplo 1
SELECT 
    SUM(monto_total) AS monto_total_ordenes
FROM ordenes;

--Ejemplo 2
SELECT 
    estado,
    SUM(monto_total) AS monto_total
FROM ordenes
GROUP BY estado
ORDER BY monto_total DESC;

--Ejemplo 3
SELECT 
    cliente_id,
    SUM(monto_total) AS gasto_total
FROM public.ordenes
GROUP BY cliente_id
ORDER BY gasto_total DESC;

--Ejemplo 4
SELECT 
    metodo_pago,
    SUM(costo_envio) AS costo_total_envio
FROM pedido
GROUP BY metodo_pago
ORDER BY costo_total_envio DESC;

--AVG()

--Ejemlo 1
SELECT 
    ROUND(AVG(monto_total), 2) AS promedio_orden
FROM ordenes;

--Ejemlo 2
SELECT 
    estado,
    ROUND(AVG(monto_total), 2) AS promedio_monto
FROM ordenes
GROUP BY estado
ORDER BY promedio_monto DESC;

--Ejemlo 3
SELECT 
    ROUND(AVG(precio_actual), 2) AS precio_promedio
FROM producto;

--Ejemlo 4
SELECT 
    r.tipo_vehiculo,
    ROUND(AVG(p.costo_envio), 2) AS promedio_envio
FROM pedido AS p
INNER JOIN repartidor AS r
    ON p.id_repartidor = r.id_repartidor
GROUP BY r.tipo_vehiculo
ORDER BY promedio_envio DESC;

--MIN() y MAX()

--Ejemplo 1
SELECT 
    MIN(monto_total) AS orden_mas_barata,
    MAX(monto_total) AS orden_mas_cara
FROM ordenes;

--Ejemplo 2
SELECT 
    MIN(precio_actual) AS producto_mas_barato,
    MAX(precio_actual) AS producto_mas_caro
FROM producto;

--Ejemplo 3
SELECT 
    MIN(costo_envio) AS envio_mas_barato,
    MAX(costo_envio) AS envio_mas_caro
FROM pedido;

--Ejemplo 4
SELECT 
    id_producto,
    MIN(precio_unitario_historico) AS precio_minimo,
    MAX(precio_unitario_historico) AS precio_maximo
FROM detalle_pedido
GROUP BY id_producto
ORDER BY id_producto;


-----------------------------------------------------------------

--Ejercicios usando HAVING

SELECT 
    c.nombre_completo,
    COUNT(o.orden_id) AS cantidad_ordenes
FROM public.ordenes AS o
INNER JOIN public.clientes AS c
    ON o.cliente_id = c.cliente_id
GROUP BY 
    c.cliente_id,
    c.nombre_completo
HAVING COUNT(o.orden_id) > 1
ORDER BY cantidad_ordenes DESC;

-- +5

SELECT 
    estado,
    COUNT(*) AS cantidad_ordenes
FROM ordenes
GROUP BY estado
HAVING COUNT(*) > 5;

-- p10
SELECT 
    dp.id_producto,
    pr.nombre,
    SUM(dp.cantidad) AS unidades_vendidas
FROM detalle_pedido AS dp
INNER JOIN producto AS pr
    ON dp.id_producto = pr.id_producto
GROUP BY dp.id_producto, pr.nombre
HAVING SUM(dp.cantidad) > 10
ORDER BY unidades_vendidas DESC;

-- +3
SELECT 
    r.nombre,
    COUNT(p.id_pedido) AS cantidad_pedidos
FROM pedido AS p
INNER JOIN repartidor AS r
    ON p.id_repartidor = r.id_repartidor
GROUP BY r.id_repartidor, r.nombre
HAVING COUNT(p.id_pedido) > 3
ORDER BY cantidad_pedidos DESC;

--Consulta completa para el informe
SELECT 
    estado,
    COUNT(*) AS cantidad_ordenes,
    SUM(monto_total) AS total_recaudado,
    ROUND(AVG(monto_total), 2) AS promedio_orden,
    MIN(monto_total) AS orden_minima,
    MAX(monto_total) AS orden_maxima
FROM ordenes
GROUP BY estado
ORDER BY total_recaudado DESC;
