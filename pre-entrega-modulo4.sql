-- Se realizaron las 3 consultas requeridas  

-- 1. Rentabilidad por categoría: 
-- Esta consulta nos ayuda a identificar la cantidad de productos vendidos por cada categoria 
-- y el ingreso que percibe la empresa por cada categoria de esta manera ayuda a conocer
-- que categoria tiene mayor o menor participacion en los ingresos del negocio
-- Se establecio el umbral de $761 porque el ingreso mas bajo es de HOgar, 
-- el que sigue es Deportes con $760 y el ultimo Tecnologia con $1550.

SELECT c.nombre_categoria, 
	SUM(v.cantidad) AS unidades_vendidas,
	SUM(p.precio) AS ingreso_total
FROM categorias AS c 
INNER JOIN Productos AS p
	ON c.categoria_id = p.id_categoria
INNER JOIN Ventas AS v
	ON p.producto_id = v.producto_id
GROUP BY c.nombre_categoria

HAVING SUM(p.precio) > 761;



-- 2. Clientes sin compras
-- Esta consulta permite identificar clientes que tienen un registro pero no una compra 
-- El negocio puede implementar una estrategia con estos 
-- clientes para incentivar su primera compra 


SELECT c.nombre, 
		COUNT(v.venta_id) AS compras
FROM Clientes  AS c
LEFT JOIN ventas AS v
	ON  c.cliente_id = v. cliente_id 
GROUP BY c.nombre
HAVING  COUNT(v.venta_id) < 1;


-- 3. Desarrollá la consulta "Top de compras por cliente":
-- Esta consulta permite identificar clientes que tienen un registro pero no una compra 
-- El negocio puede implementar una estrategia con estos 
-- clientes para incentivar su primera compra 
	
SELECT c.nombre,
		MAX(v.fecha) AS Fecha_Ultima_Compra,
		(
			SELECT p.nombre
			FROM ventas AS v2
			INNER JOIN productos AS p
				ON v2.producto_id = p.producto_id
			WHERE v2.cliente_id = c.cliente_id
			GROUP BY p.producto_id, p.nombre
			ORDER BY COUNT(*) DESC, p.producto_id
			LIMIT 1
		) AS Producto_mas_comprado 
		
FROM Clientes  AS c
LEFT JOIN Ventas AS v
ON c.cliente_id = v.cliente_id
GROUP BY c.cliente_id,c.nombre; 



