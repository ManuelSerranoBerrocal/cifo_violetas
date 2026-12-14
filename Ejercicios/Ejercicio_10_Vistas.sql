
USE jardineria;

/*
Rita de la Torre 1 de 1
Ejercicio 10. Vistas, creación de tablas y variables de sesión
o Create New Table From Existing Table
Usando la Base de Datos jardineria:
*/
/*
1. Crea una vista llamada pedidos_no_entregados que muestre para cada uno de
los pedidos de la Base de Datos de jardinería, el código del pedido, la fecha del
pedido, el nombre completo del cliente que lo realizó y su estado para aquellos
pedidos que no hayan sido entregados. Ordenala por estado.
*/
CREATE OR REPLACE VIEW pedidos_no_entregados AS
SELECT p.pk_pedido AS codigo_pedido, p.fecha_pedido, CONCAT_WS(' ', c.nombre_contacto, c.apellido_contacto) AS nombre_completo_cliente, p.estado
FROM pedido p
INNER JOIN cliente c ON p.fk_cliente = c.pk_cliente
WHERE p.estado != 'Entregado'   -- 'Pendiente' o 'Rechazado'
ORDER BY p.estado;

-- Comprobación
SELECT * FROM pedidos_no_entregados;
/*
2. Crea una vista que se llame listado_pagos_clientes que muestre un listado
donde aparezcan todos los clientes y los pagos que ha realizado cada uno de
ellos. La vista deberá tener las siguientes columnas: nombre y apellidos del cliente
concatenados, teléfono, ciudad, pais, fecha_pago, total del pago e id de la
transacción.
*/
-- aCÁ UTILIZO LEFT JOIN para que aparezcan TODOS los clientes, 
-- incluso los que no han hecho ningún pago (sus columnas de pago saldrán NULL).

CREATE OR REPLACE VIEW listado_pagos_clientes AS
SELECT CONCAT_WS(' ', c.nombre_cliente, c.nombre_contacto, c.apellido_contacto) AS nombre_completo,
    c.telefono, c.ciudad, c.pais, p.fecha_pago, p.total, p.id_transaccion
FROM cliente c
LEFT JOIN pago p ON c.pk_cliente = p.fk_cliente
ORDER BY c.pk_cliente, p.fecha_pago;

-- Comprobación
SELECT * FROM listado_pagos_clientes;


/*
3. Crea una vista que se llame listado_pedidos_clientes que muestre un listado
donde aparezcan todos los clientes y los pedidos que ha realizado cada uno de
ellos. La vista deberá tener las siguientes columnas: código del cliente, nombre y
apellidos del cliente concatendados, teléfono, ciudad, pais, código del pedido,
fecha del pedido, fecha esperada y fecha de entrega.
*/

CREATE OR REPLACE VIEW listado_pedidos_clientes AS
SELECT c.pk_cliente AS codigo_cliente, 
       CONCAT_WS(' ', c.nombre_cliente, c.nombre_contacto, c.apellido_contacto) AS nombre_completo, 
       c.telefono, c.ciudad, c.pais, p.pk_pedido AS codigo_pedido, p.fecha_pedido, p.fecha_esperada, p.fecha_entrega
FROM cliente c
LEFT JOIN pedido p ON c.pk_cliente = p.fk_cliente
ORDER BY c.pk_cliente, p.pk_pedido;

-- Comprobación
SELECT * FROM listado_pedidos_clientes;

/*
4. Crea una variable de sesión denominada @ciudad. Utiliza la vista que ha creado
en el punto 2, para crear una consulta que muestre el listado de los clientes de la
ciudad de Madrid que han realizado pagos.
*/
-- Creamos la variable de sesión y le asignamos el valor 'Madrid'
SET @ciudad = 'Madrid';

-- Consultamos la vista filtrando por la variable
-- Ojo: como la vista usa LEFT JOIN, aparecen clientes sin pago (con NULL en fecha_pago).
-- Para mostrar SOLO los que han pagado, añadimos la condición fecha_pago IS NOT NULL.

SELECT *
FROM listado_pagos_clientes
WHERE ciudad = @ciudad 
  AND fecha_pago IS NOT NULL    -- Solo los que SÍ han pagado
ORDER BY nombre_completo;



-- 5. Cambia el valor de la variable @ciudad a Miami y repite la operación anterior.
-- Actualizamos el valor de la variable
SET @ciudad = 'Miami';

-- Repetimos la consulta (no hace falta reescribirla, solo cambia el valor de @ciudad)
SELECT *
FROM listado_pagos_clientes
WHERE ciudad = @ciudad 
  AND fecha_pago IS NOT NULL
ORDER BY nombre_completo;

/*
6. Crea ocho vistas basadas en las consultas realizadas en el Ejercicio 9 (Consultas
Multitabla), cuatro de ellas con los ejercicios que hayas considerado más difíciles
de la Base de Datos de nómina y cuatro con los ejercicios que hayas considerado
más difíciles de la Base de Datos de jardinería.
*/
-- 6.1 CUATRO VISTAS DE JARDINERÍA (DEL Ejercicio 9)

-- Ejercicio 9.20: Oficinas sin empleados que vendieron gama Frutales
--    (subconsulta correlacionada con NOT EXISTS y cadena de 5 JOINs)
CREATE OR REPLACE VIEW v_jardin_oficinas_sin_frutales AS
SELECT o.pk_oficina, o.ciudad, o.pais
FROM oficina o
WHERE NOT EXISTS (
    SELECT 1
    FROM empleado e
    INNER JOIN cliente c        	ON e.pk_empleado  = c.fk_representante_ventas
    INNER JOIN pedido p         	ON c.pk_cliente   = p.fk_cliente
    INNER JOIN detalle_pedido dp 	ON p.pk_pedido   = dp.fk_pedido
    INNER JOIN producto pr      	ON dp.fk_producto = pr.pk_producto
    INNER JOIN gama_producto g  	ON pr.fk_gama     = g.pk_gama
    WHERE g.gama = 'Frutales'
      AND e.fk_oficina = o.pk_oficina
);

-- Comprobación
SELECT * FROM v_jardin_oficinas_sin_frutales;


-- Ejercicio 9.13: Clientes sin pago Y sin pedido (UNION)
--    (combinar dos LEFT JOINs distintos en una sola vista)
CREATE OR REPLACE VIEW v_jardin_clientes_sin_pago_ni_pedido AS
SELECT c.pk_cliente, c.nombre_cliente, 'Sin pagos' AS motivo
FROM cliente c
LEFT JOIN pago p ON c.pk_cliente = p.fk_cliente
WHERE p.fk_cliente IS NULL

UNION

SELECT c.pk_cliente, c.nombre_cliente, 'Sin pedidos' AS motivo
FROM cliente c
LEFT JOIN pedido pe ON c.pk_cliente = pe.fk_cliente
WHERE pe.fk_cliente IS NULL;

-- verificando
SELECT * FROM v_jardin_clientes_sin_pago_ni_pedido;



-- Ejercicio 9.10: Gamas de producto compradas por cada cliente
--    (Complejidad: cadena larga de 5 tablas relacionadas)
CREATE OR REPLACE VIEW v_jardin_gamas_por_cliente AS
SELECT DISTINCT c.pk_cliente, c.nombre_cliente, g.gama
FROM cliente c
INNER JOIN pedido p          ON c.pk_cliente = p.fk_cliente
INNER JOIN detalle_pedido dp ON p.pk_pedido = dp.fk_pedido
INNER JOIN producto pr       ON dp.fk_producto = pr.pk_producto
INNER JOIN gama_producto g   ON pr.fk_gama = g.pk_gama
ORDER BY c.nombre_cliente, g.gama;


-- verificando
SELECT * FROM v_jardin_gamas_por_cliente;


-- Ejercicio 9.8: SELF JOIN - Empleados con sus jefes
--    (Complejidad: unir una tabla consigo misma con alias distintos)
CREATE OR REPLACE VIEW v_jardin_empleados_con_jefes AS
SELECT 
    e.pk_empleado, CONCAT_WS(' ', e.nombre, e.apellido1, e.apellido2) AS empleado,
    e.puesto, CONCAT_WS(' ', j.nombre, j.apellido1, j.apellido2) AS jefe
FROM empleado e
LEFT JOIN empleado j ON e.fk_jefe = j.pk_empleado
ORDER BY e.pk_empleado;

-- verificando
SELECT * FROM v_jardin_empleados_con_jefes;



-- 7. Elimina la vista listado_pedidos_clientes de la Base de Datos jardineria.
DROP VIEW IF EXISTS listado_pedidos_clientes;

-- Comprobación: verificar que la vista ya no existe
SHOW FULL TABLES
WHERE Table_type = 'VIEW';


/*
8. Crea una nueva tabla con el resultado de la vista que te haya resultado más
sencilla del Ejercicio 9 (Consultas Multitabla).
*/

-- Ejercicio 8: Crear una tabla a partir de una vista
-- Utilizamos la vista v_jardin_empleados_con_jefes

CREATE TABLE empleados_con_jefes AS
SELECT *
FROM v_jardin_empleados_con_jefes;

-- Comprobación: visualizar los registros de la nueva tabla
SELECT * FROM empleados_con_jefes;

