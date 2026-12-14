/*
Rita de la Torre 1 de 2
Ejercicio 8. Realización de consultas simples SQL
Utilizando la Base de Datos Jardinería (en la sección Bases de Datos de la UF04):
*/

USE jardineria;

SELECT * FROM oficina;
-- 1. Devuelve un listado con el código de oficina y la ciudad donde hay oficinas.
SELECT pk_oficina, ciudad FROM oficina;

-- 2. Devuelve un listado con la ciudad y el teléfono de las oficinas de España.
SELECT ciudad, telefono
FROM oficina
WHERE pais = 'España';

-- 3. Devuelve un listado con el nombre, apellidos y email de los empleados cuyo jefe
-- tiene un código de jefe igual a 7.
SELECT * FROM empleado;

SELECT CONCAT_WS(' ',nombre, apellido1, apellido2) as nombre_completo, email, fk_jefe, puesto
FROM empleado
WHERE fk_jefe = '7';

-- 4. Devuelve el nombre del puesto, nombre, apellidos y email del jefe de la empresa.
SELECT CONCAT_WS(' ',nombre, apellido1, apellido2) as nombre_completo, email, fk_jefe, puesto
FROM empleado
WHERE fk_jefe IS NULL;


-- 5. Devuelve un listado con el nombre, apellidos y puesto de aquellos empleados que
-- no sean representantes de ventas.
SELECT CONCAT_WS(' ',nombre, apellido1, apellido2) as nombre_completo, puesto
FROM empleado
WHERE puesto != 'Representante Ventas';



-- 6. Devuelve un listado con el nombre de los todos los clientes españoles.
SELECT * FROM cliente;

SELECT nombre_cliente, pais
FROM cliente
WHERE PAIS = 'Spain';

-- 7. Devuelve un listado con los distintos estados por los que puede pasar un pedido.
SELECT * FROM pedido;

SELECT DISTINCT estado FROM pedido;

/*
8. Devuelve un listado con el código de cliente de aquellos clientes que realizaron
algún pago en 2008. Ten en cuenta que no deberás mostrar aquellos códigos de
cliente que aparezcan repetidos. Resuelve la consulta:
o Utilizando la función YEAR de MySQL.
o Utilizando la función DATE_FORMAT de MySQL.
o Sin utilizar ninguna de las funciones anteriores.
*/
SELECT * FROM pago;
-- 1) UNA MANERA DE RESOLVER
SELECT DISTINCT p.fk_cliente, c.nombre_cliente
FROM pago p
JOIN cliente c ON p.fk_cliente = c.pk_cliente
WHERE p.fecha_pago >= '2008-01-01' AND p.fecha_pago <  '2009-01-01';

-- 2) CON YEAR
SELECT DISTINCT fk_cliente, nombre_cliente
FROM pago p
JOIN cliente c ON p.fk_cliente = c.pk_cliente
WHERE YEAR(fecha_pago) = 2008;

-- 3) CON DATE_FORMAT()
SELECT DISTINCT fk_cliente, nombre_cliente
FROM pago p
JOIN cliente c ON p.fk_cliente = c.pk_cliente
WHERE DATE_FORMAT(fecha_pago, '%Y') = '2008';


/*
9. Devuelve un listado con el código de pedido, código de cliente, fecha esperada y
fecha de entrega de los pedidos que no han sido entregados a tiempo.
*/
SELECT * FROM pedido;

SELECT pk_pedido, fk_cliente, c.nombre_cliente, fecha_esperada, fecha_entrega
FROM pedido p
JOIN cliente c ON p.fk_cliente = c.pk_cliente
WHERE fecha_entrega IS NOT NULL AND fecha_entrega > fecha_esperada
ORDER BY pk_pedido;



/*
10. Devuelve un listado con el código de pedido, código de cliente, fecha esperada y
fecha de entrega de los pedidos cuya fecha de entrega ha sido al menos dos días
antes de la fecha esperada.
o Utilizando la función ADDDATE de MySQL.
o Utilizando la función DATEDIFF de MySQL.
o ¿Sería posible resolver esta consulta utilizando el operador de suma + o resta -?
*/
SELECT * FROM pedido;

-- 10a) Con ADDDATE(): restamos 2 días a la fecha_esperada y comparamos.
SELECT pk_pedido, fk_cliente, fecha_esperada, fecha_entrega
FROM pedido
WHERE fecha_entrega IS NOT NULL AND
fecha_entrega <= ADDDATE(fecha_esperada, INTERVAL -2 DAY);



-- 10b) Con DATEDIFF(): la diferencia (esperada - entregada) debe ser >= 2.
SELECT pk_pedido, fk_cliente, fecha_esperada, fecha_entrega
FROM pedido
WHERE fecha_entrega IS NOT NULL AND 
      DATEDIFF(fecha_esperada, fecha_entrega) >= 2;


-- 10c) ¿Con + o -? SÍ, en MySQL se puede restar un INTERVAL directamente:
SELECT pk_pedido, fk_cliente, fecha_esperada, fecha_entrega
FROM pedido
WHERE fecha_entrega IS NOT NULL AND 
      fecha_entrega <= (fecha_esperada - INTERVAL 2 DAY);



/*
11. Devuelve un listado de todos los pedidos que fueron rechazados en 2009.
*/
SELECT *
FROM pedido
WHERE estado = 'Rechazado' AND YEAR(fecha_pedido) = 2009;

/*
12. Devuelve un listado de todos los pedidos que han sido entregados en el mes de
enero de cualquier año.
*/
SELECT * FROM pedido;


SELECT *
FROM pedido
WHERE fecha_entrega IS NOT NULL AND MONTH(fecha_entrega) = 1;

/*
13. Devuelve un listado con todos los pagos que se realizaron en el año 2008
mediante Paypal. Ordena el resultado de mayor a menor.
*/
SELECT *
FROM pago
WHERE YEAR(fecha_pago) = 2008 AND forma_pago = 'PayPal'
ORDER BY total DESC;


/*
14. Devuelve un listado con todas las formas de pago que aparecen en la tabla
pago. Tenga en cuenta que no deben aparecer formas de pago repetidas.
*/
SELECT DISTINCT forma_pago
FROM pago;

/*
15. Devuelve un listado con todos los productos que pertenecen a la gama
Ornamentales y que tienen más de 100 unidades en stock. El listado deberá estar
ordenado por su precio de venta, mostrando en primer lugar los de mayor precio.
*/
SELECT p.*
FROM producto p
INNER JOIN gama_producto g ON p.fk_gama = g.pk_gama
WHERE g.gama = 'Ornamentales' AND p.cantidad_en_stock > 100
ORDER BY p.precio_venta DESC;

/*
16. Devuelve un listado con todos los clientes que sean de la ciudad de Madrid y
cuyo representante de ventas tenga el código de empleado 11 o 30.
*/
SELECT *
FROM cliente
WHERE ciudad = 'Madrid' AND fk_representante_ventas IN (11, 30);





