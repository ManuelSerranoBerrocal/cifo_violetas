
USE jardineria;
/*
Ejercicio 12. Operaciones de Conjunto
Usando la Base de Datos jardineria:
1. Crea la siguiente consulta de UNION con la tabla de cliente, empleado y oficina.
La consulta deberá tener los siguientes campos: inicial, id, contacto, tipo, teléfono.
 El campo inicial será la inicial del apellido
 El campo id será el pk del cliente/empleado. Usa la función LPAD() para rellenar con
ceros a la izquierda
 El campo contacto será la concatenación del nombre + el (los) apellidos
 El campo tipo será un valor literal que indique el tipo de contacto
“cliente” o “empleado”.
 El campo teléfono viene de la tabla cliente u oficina según el origen de datos.
La consulta deberá ordenarse por el apellido.
Ejemplo de salida:
inicial id contacto tipo telefono
B 030 Julian Bellinelli empleado +61 2 9264 2451
B 007 Jose Bermejo cliente 654987321
B 018 Michael Bolton empleado +1 650 219 4782
C 009 Lucio Campoamor Martín empleado +34 91 7514487
C 018 Victoria Cruz cliente 612343529
Guarda la consulta como una vista, con el nombre vista_contactos.
*/

CREATE OR REPLACE VIEW vista_contactos AS
-- DATOS DE LOS CLIENTES
SELECT LEFT(c.apellido_contacto, 1) AS inicial,
		LPAD(CAST(c.pk_cliente AS CHAR), 3, '0') AS id,
		CONCAT_WS(' ', c.nombre_contacto, c.apellido_contacto) AS contacto,
		'cliente' AS tipo,
		c.telefono
FROM cliente c

UNION
-- DATOS DE LOS EMPLEADOS
SELECT LEFT(e.apellido1, 1) AS inicial,
		LPAD(CAST(e.pk_empleado AS CHAR), 3, '0') AS id,
		CONCAT_WS(' ', e.nombre, e.apellido1, e.apellido2) AS contacto,
		'empleado' AS tipo,
		o.telefono
FROM empleado e
INNER JOIN oficina o ON e.fk_oficina = o.pk_oficina

ORDER BY inicial ASC;


-- cargamos la vista vista_contactos
SELECT * FROM vista_contactos;


/*
2. Usando el campo fk_cliente y una de las consultas de operaciones de conjunto (UNION,
INTERCEPT, EXCEPT), genera una lista de códigos de clientes que hayan hecho pedidos que
estén entregados y no tengan pagos. Guarda esta consulta como una vista con el
nombre clientes_morosos.
*/
-- Lista de códigos de clientes morosos (Entregados - Pagados)

CREATE OR REPLACE VIEW clientes_morosos AS
SELECT 
    c.pk_cliente
FROM cliente c
INNER JOIN pedido pe ON c.pk_cliente = pe.fk_cliente
WHERE pe.fecha_entrega IS NOT NULL

EXCEPT   -- Devuelve las filas del primer conjunto que no aparecen en el segundo

SELECT 
    pa.fk_cliente
FROM pago pa;

-- VISUALIZACIÓN DE LA VISTA clientes_morosos
SELECT * FROM clientes_morosos;


/*
3. Usa la vista clientes_morosos junto con un INNER JOIN para mostrar los datos de los
clientes sin pagos.
*/
SELECT cm.pk_cliente,CONCAT_WS(' ', c.nombre_contacto, c.apellido_contacto) AS contacto,
    c.ciudad,  c.telefono, c.limite_credito
FROM clientes_morosos cm          --  NOMBRE DE LA VISTA
INNER JOIN cliente c ON cm.pk_cliente = c.pk_cliente;


/*
4. Repite los puntos 2 y 3 para tener la lista de clientes con pagos. Al generar la lista de
clientes que hayan pagado (equivalente al punto 3) indica la fecha del pago y el importe.
*/

CREATE OR REPLACE VIEW clientes_con_pagos AS
SELECT 
    c.pk_cliente
FROM cliente c
INNER JOIN pedido pe ON c.pk_cliente = pe.fk_cliente
WHERE pe.fecha_entrega IS NOT NULL

INTERSECT   

SELECT 
    pa.fk_cliente
FROM pago pa;

-- Llamamos a la lista; clientes_con_pagos
SELECT * FROM clientes_con_pagos;
