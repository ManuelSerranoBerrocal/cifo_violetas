
USE nomina;

/*
Rita de la Torre 1 de 3
Ejercicio 9. Consultas Multitabla
Utilizando la Base de Datos Nómina:
Composición interna (INNER JOIN)
*/

SELECT * FROM cargo;
SELECT * FROM departamento;
SELECT * FROM empleado;

/*
1. Lista el nombre y apellido de los empleados, su sueldo y el nombre del
departamento donde trabaja.
*/
SELECT CONCAT_WS(' ',nombre, apellido) as nombre_completo, sueldo, d.departamento
FROM empleado e
JOIN departamento d ON e.fk_departamento = d.pk_departamento;


/*
2. Lista el nombre y apellido de los empleados, su fecha de contrato y el nombre del
cargo.
*/
SELECT CONCAT_WS(' ', nombre, apellido) AS nombre_completo, fecha_contrato, c.cargo
FROM empleado e
JOIN cargo c ON e.fk_cargo = c.pk_cargo;


-- 3. Ordena el resultado por la fecha de contrato.
SELECT CONCAT_WS(' ', nombre, apellido) AS nombre_completo, fecha_contrato, c.cargo
FROM empleado e
JOIN cargo c ON e.fk_cargo = c.pk_cargo
ORDER BY fecha_contrato;

/*
4. Lista el código del empleado, su nombre y apellido, el código del departameto y el
nombre del departamento de los empleados que ganen más de 2000€.
*/
SELECT pk_empleado, CONCAT_WS(' ', nombre, apellido) AS nombre_completo, pk_departamento AS 'Codigo_departamento' , departamento
FROM empleado e 
JOIN departamento d ON e.fk_departamento = d.pk_departamento
WHERE (sueldo / 12) > 2000 ;


-- 5. Indica el nombre, apellido y nombre del cargo del empleado más joven.
SELECT CONCAT_WS(' ', nombre, apellido) AS nombre_completo,  c.cargo, fecha_nacimiento
FROM empleado e
JOIN cargo c ON e.fk_cargo = c.pk_cargo
ORDER BY fecha_nacimiento DESC
LIMIT 1;



/*
6. Indica el nombre, apellido y nombre del departamento de los empleados que
tengan hijos.
*/
SELECT 
    CONCAT_WS(' ', e.nombre, e.apellido) AS nombre_completo,
    d.departamento
FROM empleado e
JOIN departamento d ON e.fk_departamento = d.pk_departamento
WHERE e.hijos > 0; 



-- 7. Lista todos los datos de los empleados de Contabilidad.
SELECT e.* 
FROM empleado e
JOIN departamento d ON e.fk_departamento = d.pk_departamento
WHERE d.departamento = 'Contabilidad'; 


/*8. Lista el nombre y apellido del empleado, el nombre del cargo y el del
departamento de los empleados solteros sin hijos
*/
SELECT 
    CONCAT_WS(' ', e.nombre, e.apellido) AS nombre_completo,
    c.cargo,
    d.departamento
FROM empleado e
JOIN cargo c ON e.fk_cargo = c.pk_cargo 
JOIN departamento d ON e.fk_departamento = d.pk_departamento 
WHERE e.estado_civil = 'Soltero' AND e.hijos = 0;


/*
9. Lista los empleados de los departamentos de Compras y Ventas sin utilizar el
operador IN.
*/
SELECT * FROM cargo;
SELECT * FROM departamento;
SELECT * FROM empleado;

SELECT 
    CONCAT_WS(' ', e.nombre, e.apellido) AS nombre_completo,
    d.departamento
FROM empleado e
JOIN departamento d ON e.fk_departamento = d.pk_departamento
WHERE d.departamento = 'Compras' OR d.departamento = 'Ventas'; -- Usamos OR para evaluar ambas condiciones


/*
10. Lista los empleados de los departamentos de Compras y Ventas utilizando el
operador IN.
*/
SELECT 
    CONCAT_WS(' ', e.nombre, e.apellido) AS nombre_completo,
    d.departamento
FROM empleado e
JOIN departamento d ON e.fk_departamento = d.pk_departamento
WHERE d.departamento IN ('Compras', 'Ventas'); 


/*
11. Lista el nombre y apellido del empleado, el nombre del cargo y del departamento
de aquellas personas que tienen más de 20 años en la empresa. Ordena el
resultado en primer lugar por el departamento (en orden ascendente) y en
segundo lugar por el tiempo trabajado (en orden descendente)
*/
SELECT 
    CONCAT_WS(' ', e.nombre, e.apellido) AS nombre_completo,
    c.cargo,
    d.departamento,
    e.fecha_contrato -- Lo incluyo para poder ordenar por él
FROM empleado e
JOIN cargo c ON e.fk_cargo = c.pk_cargo
JOIN departamento d ON e.fk_departamento = d.pk_departamento
WHERE TIMESTAMPDIFF(YEAR, e.fecha_contrato, CURDATE()) > 20 
ORDER BY d.departamento ASC, e.fecha_contrato ASC; 


USE nomina;

/*
12. Lista nombre y apellido, edad, nombre del cargo, nombre del departamento de los
empleados Solteros, Divorciados o Viudos que tengan más de un hijo.
Composición externa ( LEFT JOIN, RIGHT JOIN )
*/

SELECT 
    CONCAT_WS(' ', e.nombre, e.apellido) AS nombre_completo,
    TIMESTAMPDIFF(YEAR, e.fecha_nacimiento, CURDATE()) AS edad, -- edad real en años
    c.cargo,
    d.departamento
FROM empleado e
JOIN cargo c ON e.fk_cargo = c.pk_cargo
JOIN departamento d ON e.fk_departamento = d.pk_departamento
WHERE e.estado_civil IN ('Soltero', 'Divorciado', 'Viudo') 
  AND e.hijos > 1;


/*
13. Lista todos departamentos registrados que existen en la base de datos, junto con
el código, nombre y apellido del empleado que tiene cada uno de ellos. El listado
deberá mostrar también aquellos departamentos que no tienen empleados
asociados.
*/
-- LEFT JOIN desde Departamento hacia Empleado para asegurar que TODOS los departamentos salgan.
SELECT 
    d.pk_departamento,
    d.departamento,
    CONCAT_WS(' ', e.nombre, e.apellido) AS nombre_completo
FROM departamento d
LEFT JOIN empleado e ON d.pk_departamento = e.fk_departamento;



/*
14. Lista todos cargos registrados que existen en la base de datos, junto con el
nombre y apellido del empleado, la edad y estado civil que tiene cada empleado.
El listado deberá mostrar también aquellos cargos que no tienen empleados
asociados.
*/

SELECT 
    c.pk_cargo,
    c.cargo,
    CONCAT_WS(' ', e.nombre, e.apellido) AS nombre_completo,
    TIMESTAMPDIFF(YEAR, e.fecha_nacimiento, CURDATE()) AS edad,
    e.estado_civil
FROM cargo c
LEFT JOIN empleado e ON c.pk_cargo = e.fk_cargo; 
-- LEFT JOIN garantiza que salgan todos los cargos, tengan o no empleados.


-- 15. Lista los departamentos sin empleados asociados.
SELECT 
    d.pk_departamento,
    d.departamento
FROM departamento d
LEFT JOIN empleado e ON d.pk_departamento = e.fk_departamento
WHERE e.pk_empleado IS NULL; 



/*
16. ¿Se puede asignar a un empleado un cargo que no esté registrado en la tabla de
cargos? Justifica tu respuesta.
*/
-- NO. 
-- Por la Integridad Referencial. 
--   CONSTRAINT cargos_empleados FOREIGN KEY (fk_cargo) REFERENCES cargo(pk_cargo)
--                               ON UPDATE CASCADE ON DELETE RESTRICT
-- La columna 'fk_cargo' es una Clave Foránea que apunta a 'pk_cargo'. 

SELECT * FROM empleado;
SELECT * FROM cargo;


-- BASE DE DATOS JARDINERIA

/*
Utilizando la Base de Datos Jardinería:
Composición interna (INNER JOIN)
*/
USE jardineria;
/*
1. Obtén un listado con el nombre de cada cliente y el nombre y apellido de su
representante de ventas.
*/
SELECT * FROM cliente;
SELECT * FROM pago;
SELECT * FROM empleado;

SELECT nombre_cliente, CONCAT_WS(' ', nombre, apellido1, apellido2) AS 'representante de ventas'
FROM cliente c 
JOIN empleado e ON c.fk_representante_ventas = e.pk_empleado;

/*
2. Muestra el nombre de los clientes que hayan realizado pagos junto con el nombre
de sus representantes de ventas.
*/
SELECT DISTINCT c.nombre_cliente, CONCAT_WS(' ', nombre, apellido1, apellido2) AS 'representante de ventas'
FROM cliente c
INNER JOIN empleado e ON c.fk_representante_ventas = e.pk_empleado
INNER JOIN pago p ON c.pk_cliente = p.fk_cliente;


/*
3. Muestra el nombre de los clientes que no hayan realizado pagos junto 
   con el nombre de sus representantes de ventas.
*/

SELECT * FROM cliente;
SELECT * FROM pago;
SELECT * FROM empleado;

SELECT DISTINCT c.pk_cliente, c.nombre_cliente, CONCAT_WS(' ', nombre, apellido1, apellido2) AS 'representante de ventas'
FROM cliente c
INNER JOIN empleado e ON c.fk_representante_ventas = e.pk_empleado
LEFT JOIN pago p ON c.pk_cliente = p.fk_cliente
WHERE p.fk_cliente IS NULL;

-- con subconsulta con NOT EXISTS

SELECT c.nombre_cliente, CONCAT_WS(' ', e.nombre, e.apellido1, e.apellido2) AS representante_ventas
FROM cliente c
INNER JOIN empleado e ON c.fk_representante_ventas = e.pk_empleado
WHERE NOT EXISTS (
    SELECT 1 
    FROM pago p 
    WHERE p.fk_cliente = c.pk_cliente
);

-- CON LEFT JOIN + IS NULL (el JOIN trae todos los clientes; los sin pago salen en NULL)
SELECT
    c.nombre_cliente,
    CONCAT_WS(' ', e.nombre, e.apellido1, e.apellido2) AS representante_ventas
FROM cliente c
INNER JOIN empleado e
    ON c.fk_representante_ventas = e.pk_empleado
LEFT JOIN pago p
    ON c.pk_cliente = p.fk_cliente
WHERE p.fk_cliente IS NULL;             -- campo NOT NULL de pago → si es NULL, no hubo pago



/*
4. Devuelve el nombre de los clientes que han hecho pagos y el nombre de 
   sus representantes junto con la ciudad de la oficina a la que pertenece 
   el representante.
*/

SELECT DISTINCT c.nombre_cliente, CONCAT_WS(' ', nombre, apellido1, apellido2) AS 'representante de ventas', o.ciudad
FROM cliente c
INNER JOIN empleado e ON c.fk_representante_ventas = e.pk_empleado
INNER JOIN oficina o ON e.fk_oficina = o.pk_oficina
INNER JOIN pago p ON c.pk_cliente = p.fk_cliente;


/*
5. Devuelve el nombre de los clientes que no hayan hecho pagos y el nombre 
   de sus representantes junto con la ciudad de la oficina a la que pertenece 
   el representante.
*/
SELECT DISTINCT c.nombre_cliente, CONCAT_WS(' ', nombre, apellido1, apellido2) AS 'representante de ventas', o.ciudad
FROM cliente c
INNER JOIN empleado e ON c.fk_representante_ventas = e.pk_empleado
INNER JOIN oficina o ON e.fk_oficina = o.pk_oficina
LEFT JOIN pago p ON c.pk_cliente = p.fk_cliente
WHERE p.fk_cliente IS NULL;


/*
6. Lista la dirección de las oficinas que tengan clientes en Fuenlabrada.
*/
SELECT * FROM cliente;

SELECT DISTINCT o.linea_direccion1, o.linea_direccion2, o.ciudad, o.pais, o.codigo_postal
FROM oficina o
INNER JOIN empleado e ON o.pk_oficina = e.fk_oficina
INNER JOIN cliente c ON e.pk_empleado = c.fk_representante_ventas
WHERE c.ciudad = 'Fuenlabrada';


/*
7. Devuelve el nombre de los clientes y el nombre de sus representantes 
   junto con la ciudad de la oficina a la que pertenece el representante.
*/
-- SELECT DISTINCT c.nombre_cliente, CONCAT_WS(' ', nombre, apellido1, apellido2) AS 'representante de ventas', o.ciudad

SELECT DISTINCT c.nombre_cliente, CONCAT_WS(' ', e.nombre, e.apellido1, e.apellido2) AS 'representante de ventas', o.ciudad
FROM cliente c
INNER JOIN empleado e ON c.fk_representante_ventas = e.pk_empleado
INNER JOIN oficina o ON e.fk_oficina = o.pk_oficina;

/*
8. Devuelve un listado con el nombre de los empleados junto con el nombre 
   de sus jefes.
   
   NOTA: Este ejercicio requiere un SELF JOIN (unir la tabla empleado consigo 
   misma). Es obligatorio usar alias de tabla (e y j) para que el sistema 
   distinga entre las dos instancias virtuales de la misma tabla.
*/

-- UTILIZO INNER JOIN, SIN CONSIDERAR AL JEFE, YA QUE EL JEFE NO TIENE JEFE EN LA BASE DE DATOS

SELECT
    CONCAT_WS(' ', e.nombre, e.apellido1, e.apellido2) AS empleado, e.puesto,
    CONCAT_WS(' ', j.nombre, j.apellido1, j.apellido2) AS jefe
FROM empleado e
INNER JOIN empleado j ON e.fk_jefe = j.pk_empleado;

-- CONSIDERANDO AL JEFE, PERO NO ES LO QUE NOS PIDEN
SELECT
    CONCAT_WS(' ', e.nombre, e.apellido1, e.apellido2) AS empleado,
    e.puesto,
    CONCAT_WS(' ', j.nombre, j.apellido1, j.apellido2) AS jefe
FROM empleado e
LEFT JOIN empleado j ON e.fk_jefe = j.pk_empleado        
ORDER BY e.pk_empleado;



/*
9. Devuelve el nombre de los clientes a los que no se les ha entregado a 
   tiempo un pedido.
*/
SELECT DISTINCT c.nombre_cliente, p.pk_pedido, p.fecha_esperada, p.fecha_entrega
FROM cliente c
INNER JOIN pedido p ON c.pk_cliente = p.fk_cliente
WHERE p.fecha_entrega IS NOT NULL AND p.fecha_entrega > p.fecha_esperada;


/*
10. Devuelve un listado de las diferentes gamas de producto que ha comprado 
    cada cliente.
*/
SELECT * FROM cliente;


SELECT DISTINCT c.pk_cliente, c.nombre_cliente, g.gama
FROM cliente c
INNER JOIN pedido p ON c.pk_cliente = p.fk_cliente
INNER JOIN detalle_pedido dp ON p.pk_pedido = dp.fk_pedido
INNER JOIN producto pr ON dp.fk_producto = pr.pk_producto
INNER JOIN gama_producto g ON pr.fk_gama = g.pk_gama
ORDER BY c.nombre_cliente, g.gama;


/* 
Composición externa ( LEFT JOIN, RIGHT JOIN )
 */

/*
11. Devuelve un listado que muestre solamente los clientes que no han 
    realizado ningún pago.
*/
SELECT c.pk_cliente, c.nombre_cliente
FROM cliente c
LEFT JOIN pago p ON c.pk_cliente = p.fk_cliente
WHERE p.fk_cliente IS NULL;


/*
12. Devuelve un listado que muestre solamente los clientes que no han 
    realizado ningún pedido.
*/
SELECT c.pk_cliente, c.nombre_cliente
FROM cliente c
LEFT JOIN pedido p ON c.pk_cliente = p.fk_cliente
WHERE p.fk_cliente IS NULL;


/*
13. Devuelve un listado que muestre los clientes que no han realizado 
    ningún pago Y los que no han realizado ningún pedido.
    
    NOTA: Usamos UNION para combinar ambos resultados en una sola salida.
*/
SELECT c.pk_cliente, c.nombre_cliente, 'Sin pagos' AS motivo
FROM cliente c
LEFT JOIN pago p ON c.pk_cliente = p.fk_cliente
WHERE p.fk_cliente IS NULL

UNION

SELECT c.pk_cliente, c.nombre_cliente, 'Sin pedidos' AS motivo
FROM cliente c
LEFT JOIN pedido p ON c.pk_cliente = p.fk_cliente
WHERE p.fk_cliente IS NULL;


/*
14. Devuelve un listado que muestre solamente los empleados que no tienen 
    una oficina asociada.
    
    NOTA: Como el campo fk_oficina es NOT NULL en la tabla empleado, es 
    probable que esta consulta no devuelva resultados, pero la sintaxis 
    es la correcta para este tipo de ejercicio.
*/
SELECT e.pk_empleado, e.nombre, e.apellido1
FROM empleado e
LEFT JOIN oficina o ON e.fk_oficina = o.pk_oficina
WHERE o.pk_oficina IS NULL;


/*
15. Devuelve un listado que muestre solamente los empleados que no tienen 
    un cliente asociado.
*/
SELECT e.pk_empleado, e.nombre, e.apellido1, e.puesto
FROM empleado e
LEFT JOIN cliente c ON e.pk_empleado = c.fk_representante_ventas
WHERE c.fk_representante_ventas IS NULL;


/*
16. Devuelve un listado que muestre solamente los empleados que no tienen 
    un cliente asociado junto con los datos de la oficina donde trabajan.
*/
SELECT e.pk_empleado, e.nombre, e.apellido1, e.puesto, o.ciudad AS ciudad_oficina,
o.pais AS pais_oficina, o.telefono AS telefono_oficina
FROM empleado e
INNER JOIN oficina o ON e.fk_oficina = o.pk_oficina
LEFT JOIN cliente c ON e.pk_empleado = c.fk_representante_ventas
WHERE c.fk_representante_ventas IS NULL;


/*
17. Devuelve un listado que muestre los empleados que no tienen una oficina 
    asociada Y los que no tienen un cliente asociado.
*/
SELECT e.pk_empleado, e.nombre, e.apellido1
FROM empleado e
LEFT JOIN oficina o ON e.fk_oficina = o.pk_oficina
WHERE o.pk_oficina IS NULL

UNION

SELECT e.pk_empleado, e.nombre, e.apellido1
FROM empleado e
LEFT JOIN cliente c ON e.pk_empleado = c.fk_representante_ventas
WHERE c.fk_representante_ventas IS NULL;


/*
18. Devuelve un listado de los productos que nunca han aparecido en un pedido.
*/
SELECT pr.pk_producto, pr.nombre, pr.precio_venta
FROM producto pr
LEFT JOIN detalle_pedido dp ON pr.pk_producto = dp.fk_producto
WHERE dp.fk_producto IS NULL;


/*
19. Devuelve un listado de los productos que nunca han aparecido en un pedido.
    El resultado debe mostrar el nombre, la descripción y la imagen del producto.
    
    NOTA IMPORTANTE: En el esquema actual de la tabla "producto" NO existe 
    un campo llamado "imagen". Por eso muestro nombre y descripción únicamente.
    Si en futuras versiones se añade el campo imagen, bastaría con incluirlo 
    en el SELECT.
*/
SELECT pr.nombre, pr.descripcion
FROM producto pr
LEFT JOIN detalle_pedido dp ON pr.pk_producto = dp.fk_producto
WHERE dp.fk_producto IS NULL;


/*
20. Devuelve las oficinas donde no trabajan ninguno de los empleados que 
    hayan sido los representantes de ventas de algún cliente que haya 
    realizado la compra de algún producto de la gama Frutales.
    
    NOTA: Se usa una subconsulta con NOT IN para filtrar las oficinas que 
    SÍ cumplen la condición y nos quedamos con las que NO la cumplen.
*/
SELECT o.pk_oficina, o.ciudad, o.pais
FROM oficina o
WHERE o.pk_oficina NOT IN (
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
21. Devuelve un listado con los clientes que han realizado algún pedido 
    pero no han realizado ningún pago.
*/
SELECT DISTINCT c.pk_cliente, c.nombre_cliente
FROM cliente c
INNER JOIN pedido p ON c.pk_cliente = p.fk_cliente
LEFT JOIN pago pg ON c.pk_cliente = pg.fk_cliente
WHERE pg.fk_cliente IS NULL;


/*
22. Devuelve un listado con los datos de los empleados que no tienen 
    clientes asociados y el nombre de su jefe asociado.
    
    NOTA: Combinamos LEFT JOIN para clientes (para filtrar los que no tienen)
    y otro LEFT JOIN para el jefe (por si el empleado no tiene jefe asignado).
*/
SELECT e.pk_empleado, e.nombre, e.apellido1, e.puesto, j.nombre AS nombre_jefe, j.apellido1 AS apellido1_jefe
FROM empleado e
LEFT JOIN cliente c ON e.pk_empleado = c.fk_representante_ventas
LEFT JOIN empleado j ON e.fk_jefe = j.pk_empleado
WHERE c.fk_representante_ventas IS NULL;





