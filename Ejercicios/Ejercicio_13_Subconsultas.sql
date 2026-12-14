USE jardineria;

/*
Ejercicio 13. Subconsultas
Usando la Base de Datos jardineria:
Subconsultas con operadores básicos de comparación
*/

-- 1. Devuelve el nombre del cliente con mayor límite de crédito.
SELECT nombre_cliente, limite_credito
FROM cliente
WHERE limite_credito = (
    SELECT limite_credito
    FROM cliente
    ORDER BY limite_credito DESC
    LIMIT 1
);


-- 2. Devuelve el nombre del producto que tenga el precio de venta más caro.

SELECT nombre AS 'nombre de producto', precio_venta AS 'precio más caro'
FROM producto
WHERE precio_venta = ( 
    SELECT precio_venta FROM producto
    ORDER BY precio_venta DESC
    LIMIT 1
);



/* 3. Devuelve el nombre del producto del que se han vendido más unidades. (Tenga en
cuenta que tendrá que calcular cuál es el número total de unidades que se han
vendido de cada producto a partir de los datos de la tabla detalle_pedido)
*/
SELECT p.nombre, SUM(dp.cantidad) AS total_unidades
FROM producto p
INNER JOIN detalle_pedido dp ON p.pk_producto = dp.fk_producto
GROUP BY p.pk_producto, p.nombre
HAVING SUM(dp.cantidad) = (
    SELECT MAX(total_vendido) FROM (
        SELECT SUM(dp2.cantidad) AS total_vendido
        FROM detalle_pedido dp2
        GROUP BY dp2.fk_producto
    ) AS subconsulta_interna
);




/*
4. Los clientes cuyo límite de crédito sea mayor que los pagos que haya realizado.
(Sin utilizar INNER JOIN).
*/
SELECT c.pk_cliente, c.nombre_cliente, c.limite_credito, (                               
        SELECT SUM(p.total) 
        FROM pago p 
        WHERE p.fk_cliente = c.pk_cliente           
    ) AS total_pagado  
FROM cliente c             
WHERE c.limite_credito > (  
    SELECT SUM(p.total)
    FROM pago p  
    WHERE p.fk_cliente = c.pk_cliente    
)
ORDER BY c.limite_credito DESC;  -- Ordenamos para ver primero los de mayor límite


-- 5. Devuelve el producto que más unidades tiene en stock.
SELECT nombre, cantidad_en_stock
FROM producto
WHERE cantidad_en_stock = (
    SELECT MAX(cantidad_en_stock) FROM producto
);


-- 6. Devuelve el producto que menos unidades tiene en stock.

SELECT nombre, cantidad_en_stock
FROM producto
WHERE cantidad_en_stock = (
    SELECT MIN(cantidad_en_stock) FROM producto
);

 
/* 7. Devuelve el nombre, los apellidos y el email de los empleados que están a cargo
de Alberto Soria.
Subconsultas con ALL y ANY */
-- NOTA: ANY se usa para comparar con CUALQUIER valor devuelto por la subconsulta.
-- Como solo hay un Alberto Soria, ANY actúa como un IN.
SELECT * FROM empleado;
SELECT nombre, apellido1, apellido2, email
FROM empleado
WHERE fk_jefe = ANY (
    SELECT pk_empleado 
    FROM empleado 
    WHERE nombre = 'Alberto' AND apellido1 = 'Soria'
);

-- 8. Devuelve el nombre del cliente con mayor límite de crédito.
-- (Repetido del ejercicio 1, lo resolvemos con MAX para ser más eficientes)
SELECT nombre_cliente
FROM cliente
WHERE limite_credito = (
    SELECT MAX(limite_credito) FROM cliente
);


-- 9. Devuelve el nombre del producto que tenga el precio de venta más caro.
-- (Repetido del ejercicio 2, optimizado con MAX)
SELECT nombre
FROM producto
WHERE precio_venta = (
    SELECT MAX(precio_venta) FROM producto
);



-- 10.Devuelve el producto que menos unidades tiene en stock.
--  Subconsultas con IN y NOT IN
SELECT nombre, cantidad_en_stock
FROM producto
WHERE cantidad_en_stock IN (   -- IN funciona igual que = cuando la subconsulta devuelve un solo valor
    SELECT MIN(cantidad_en_stock) FROM producto
);

-- 11. Devuelve el nombre, apellido1 y cargo de los empleados que no representen a ningún cliente.
SELECT nombre, apellido1, puesto
FROM empleado
WHERE pk_empleado NOT IN (
    SELECT fk_representante_ventas FROM cliente
);


-- 12. Devuelve un listado que muestre solamente los clientes que no han realizado ningún pago.
SELECT pk_cliente, nombre_cliente
FROM cliente
WHERE pk_cliente NOT IN (
    SELECT fk_cliente FROM pago
);


-- 13. Devuelve un listado que muestre solamente los clientes que sí han realizado algún pago.
SELECT pk_cliente, nombre_cliente
FROM cliente
WHERE pk_cliente IN (
    SELECT fk_cliente FROM pago
);


-- 14.Devuelve un listado de los productos que nunca han aparecido en un pedido.

SELECT pk_producto, nombre, cantidad_en_stock, precio_venta, precio_proveedor , (precio_venta - precio_proveedor) AS 'DIF_PRECIO'
FROM producto
WHERE pk_producto NOT IN (
    SELECT fk_producto FROM detalle_pedido
)
ORDER BY cantidad_en_stock DESC;


-- 15. Devuelve el nombre, apellidos, puesto y teléfono de la oficina de aquellos
-- empleados que no sean representante de ventas de ningún cliente.
SELECT e.nombre, e.apellido1, e.apellido2, e.puesto, o.telefono
FROM empleado e
INNER JOIN oficina o ON e.fk_oficina = o.pk_oficina  -- Necesario para sacar el teléfono
WHERE e.pk_empleado NOT IN (
    SELECT fk_representante_ventas FROM cliente
);


/*
16. Devuelve las oficinas donde no trabajan ninguno de los empleados que hayan
sido los representantes de ventas de algún cliente que haya realizado la compra
de algún producto de la gama Frutales. */

SELECT pk_oficina, ciudad, pais
FROM oficina
WHERE pk_oficina NOT IN (
    SELECT DISTINCT e.fk_oficina
    FROM empleado e
    INNER JOIN cliente c ON e.pk_empleado = c.fk_representante_ventas
    INNER JOIN pedido p ON c.pk_cliente = p.fk_cliente
    INNER JOIN detalle_pedido dp ON p.pk_pedido = dp.fk_pedido
    INNER JOIN producto pr ON dp.fk_producto = pr.pk_producto
    INNER JOIN gama_producto g ON pr.fk_gama = g.pk_gama
    WHERE g.gama = 'Frutales'
);


/*
17. Devuelve un listado con los clientes que han realizado algún pedido pero no han
realizado ningún pago.
Subconsultas con EXISTS y NOT EXISTS */
SELECT pk_cliente, nombre_cliente
FROM cliente c
WHERE EXISTS (
    SELECT 1 FROM pedido p WHERE p.fk_cliente = c.pk_cliente   -- Sí tiene pedidos
)
AND NOT EXISTS (
    SELECT 1 FROM pago pa WHERE pa.fk_cliente = c.pk_cliente   -- No tiene pagos
);


-- 18.Devuelve un listado que muestre solamente los clientes que no han realizado ningún pago.
-- Usamos NOT EXISTS (alternativa al NOT IN del ejercicio 12).
SELECT pk_cliente, nombre_cliente
FROM cliente c
WHERE NOT EXISTS (
    SELECT 1 FROM pago p WHERE p.fk_cliente = c.pk_cliente
);



-- 19. Devuelve un listado que muestre solamente los clientes que sí han realizado algún pago.
-- Usamos EXISTS (alternativa al IN del ejercicio 13).
SELECT pk_cliente, nombre_cliente
FROM cliente c
WHERE EXISTS (
    SELECT 1 FROM pago p WHERE p.fk_cliente = c.pk_cliente
);



-- 20.Devuelve un listado de los productos que nunca han aparecido en un pedido.
-- Usamos NOT EXISTS (alternativa al NOT IN del ejercicio 14).
SELECT pk_producto, nombre
FROM producto pr
WHERE NOT EXISTS (
    SELECT 1 FROM detalle_pedido dp WHERE dp.fk_producto = pr.pk_producto
);


-- 21. Devuelve un listado de los productos que han aparecido en un pedido alguna vez.
-- Common Table Expressions (WITH)
-- Requisito: Usar CTE (WITH).
WITH productos_en_pedidos AS (
    SELECT DISTINCT fk_producto 
    FROM detalle_pedido
)
-- Usamos esa tabla virtual para hacer el JOIN con la tabla producto
SELECT pr.pk_producto, pr.nombre
FROM producto pr
INNER JOIN productos_en_pedidos pep ON pr.pk_producto = pep.fk_producto
ORDER BY pr.nombre;





-- 22.Elige dos subconsultas que se encuentren en la cláusula FROM y reescribelas
-- utilizando la sintaxis moderna (con una CTE).

WITH total_ventas_por_producto AS (
    SELECT fk_producto, SUM(cantidad) AS total_vendido
    FROM detalle_pedido
    GROUP BY fk_producto
)
SELECT p.nombre, tv.total_vendido
FROM producto p
INNER JOIN total_ventas_por_producto tv 
    ON p.pk_producto = tv.fk_producto
ORDER BY tv.total_vendido DESC;



-- Forma moderna (CTE):
WITH media_pagos_cliente AS (
    SELECT fk_cliente, AVG(total) AS media_pagos
    FROM pago
    GROUP BY fk_cliente
)
SELECT c.nombre_cliente, mpc.media_pagos
FROM cliente c
INNER JOIN media_pagos_cliente mpc 
    ON c.pk_cliente = mpc.fk_cliente
ORDER BY mpc.media_pagos DESC;



