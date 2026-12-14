
/*
EJERCICIO 11: CONSULTAS DE DATOS AGRUPADOS
BASE DE DATOS: NOMINA
Referencias:
o SQL COUNT(), AVG() y SUM()
o SQL MIN() y MAX()
o SQL GROUP BY
o SQL ORDER BY
o SQL HAVING
*/


USE nomina;

-- 1. ¿Cuántos empleados hay en total?
SELECT
    COUNT(*) AS total_empleados
FROM
    empleado;


-- 2. ¿Cuántos departamentos hay en total?
SELECT
    COUNT(*) AS total_departamentos
FROM
    departamento;


-- 3. ¿Cuál es el sueldo promedio de los empleados?
SELECT
    AVG(sueldo) AS sueldo_promedio
FROM
    empleado;


-- 4. ¿Cuál es la fecha de nacimiento del empleado más joven?
SELECT
    MAX(fecha_nacimiento) AS fecha_nacimiento_mas_joven
FROM
    empleado;


-- 5. ¿Cuál es la fecha de nacimiento del empleado más viejo?
SELECT
    MIN(fecha_nacimiento) AS fecha_nacimiento_mas_viejo
FROM
    empleado;


-- 6. ¿Cuántos empleados hay agrupados por estado civil?
SELECT
    estado_civil,
    COUNT(*) AS total_empleados
FROM
    empleado
GROUP BY
    estado_civil;


-- 7. ¿Cuántos empleados fueron contratados en cada año?
SELECT
    YEAR(fecha_contrato) AS anio_contratacion,
    COUNT(*) AS total_empleados
FROM
    empleado
GROUP BY
    YEAR(fecha_contrato)
ORDER BY
    anio_contratacion;


-- 8. OMITIDA: consulta sobre productos de jardineria.
-- No se puede resolver utilizando exclusivamente nomina.


-- 9. ¿Cuál es la suma de los sueldos de los empleados por departamento?
SELECT
    d.departamento,
    SUM(e.sueldo) AS suma_sueldos
FROM
    empleado e
INNER JOIN
    departamento d
ON
    e.fk_departamento = d.pk_departamento
GROUP BY
    d.departamento;


-- 10. ¿Cuál es la suma de los sueldos de los empleados por sexo?
SELECT
    sexo,
    SUM(sueldo) AS suma_sueldos
FROM
    empleado
GROUP BY
    sexo;


-- 11. ¿Cuántos empleados tienen el cargo de Asistente?
SELECT
    c.cargo,
    COUNT(*) AS total_empleados
FROM
    empleado e
INNER JOIN
    cargo c
ON
    e.fk_cargo = c.pk_cargo
WHERE
    c.cargo = 'Asistente'
GROUP BY
    c.cargo;


-- 12. ¿Cuál es el promedio de hijos agrupado por sexo y estado civil?
SELECT
    sexo,
    estado_civil,
    AVG(hijos) AS promedio_hijos
FROM
    empleado
GROUP BY
    sexo,
    estado_civil;


-- 13. ¿Cuál es el sueldo mínimo de los empleados que tienen
-- el cargo de Analista?
SELECT
    MIN(e.sueldo) AS sueldo_minimo
FROM
    empleado e
INNER JOIN
    cargo c
ON
    e.fk_cargo = c.pk_cargo
WHERE
    c.cargo = 'Analista';


-- 14. ¿Cuál es el sueldo máximo de los empleados que tienen
-- el cargo de Analista?
SELECT
    MAX(e.sueldo) AS sueldo_maximo
FROM
    empleado e
INNER JOIN
    cargo c
ON
    e.fk_cargo = c.pk_cargo
WHERE
    c.cargo = 'Analista';


-- 15. Mostrar el sueldo máximo, mínimo, promedio y el número
-- de empleados agrupados por cargo.
SELECT
    c.cargo,
    MAX(e.sueldo) AS sueldo_maximo,
    MIN(e.sueldo) AS sueldo_minimo,
    AVG(e.sueldo) AS sueldo_promedio,
    COUNT(e.fk_cargo) AS total_empleados
FROM
    empleado e
INNER JOIN
    cargo c
ON
    e.fk_cargo = c.pk_cargo
GROUP BY
    c.cargo;


-- 16. Mostrar las estadísticas de sueldos por departamento,
-- ordenadas por sueldo promedio de mayor a menor.
SELECT
    d.departamento,
    MAX(e.sueldo) AS sueldo_maximo,
    MIN(e.sueldo) AS sueldo_minimo,
    AVG(e.sueldo) AS sueldo_promedio,
    COUNT(e.pk_empleado) AS total_empleados
FROM
    empleado e
INNER JOIN
    departamento d
ON
    e.fk_departamento = d.pk_departamento
GROUP BY
    d.departamento
ORDER BY
    sueldo_promedio DESC;


-- 17. Mostrar la edad máxima, mínima y promedio de los empleados,
-- así como el número de empleados por departamento,
-- únicamente cuando la edad promedio sea superior a 45 años.
SELECT
    d.departamento,
    MAX(TIMESTAMPDIFF(YEAR, e.fecha_nacimiento, CURDATE())) AS edad_maxima,
    MIN(TIMESTAMPDIFF(YEAR, e.fecha_nacimiento, CURDATE())) AS edad_minima,
    AVG(TIMESTAMPDIFF(YEAR, e.fecha_nacimiento, CURDATE())) AS edad_promedio,
    COUNT(e.pk_empleado) AS total_empleados
FROM
    empleado e
INNER JOIN
    departamento d
ON
    e.fk_departamento = d.pk_departamento
GROUP BY
    d.departamento
HAVING
    AVG(TIMESTAMPDIFF(YEAR, e.fecha_nacimiento, CURDATE())) > 45;


-- 18. ¿Cuántos empleados tienen un sueldo igual o superior a 1800?
SELECT
    COUNT(*) AS total_empleados
FROM
    empleado
WHERE
    sueldo >= 1800;


-- 19. ¿Cuántos empleados tienen una edad igual o inferior a 28 años?
SELECT
    COUNT(*) AS total_empleados
FROM
    empleado
WHERE
    TIMESTAMPDIFF(YEAR, fecha_nacimiento, CURDATE()) <= 28;


-- 20. Mostrar los nombres de los departamentos cuya edad promedio
-- de sus empleados sea igual o superior a 35 años.
SELECT
    d.departamento,
    AVG(TIMESTAMPDIFF(YEAR, e.fecha_nacimiento, CURDATE())) AS edad_promedio
FROM
    empleado e
INNER JOIN
    departamento d
ON
    e.fk_departamento = d.pk_departamento
GROUP BY
    d.departamento
HAVING
    AVG(TIMESTAMPDIFF(YEAR, e.fecha_nacimiento, CURDATE())) >= 35;


-- 21. Mostrar los nombres de los cargos que tienen cinco
-- o más empleados.
SELECT
    c.cargo,
    COUNT(e.pk_empleado) AS total_empleados
FROM
    empleado e
INNER JOIN
    cargo c
ON
    e.fk_cargo = c.pk_cargo
GROUP BY
    c.cargo
HAVING
    COUNT(e.pk_empleado) >= 5;


-- 22. Mostrar los nombres de los departamentos cuya edad promedio
-- de sus empleados sea superior a 40 años.
SELECT
    d.departamento,
    AVG(TIMESTAMPDIFF(YEAR, e.fecha_nacimiento, CURDATE())) AS edad_promedio
FROM
    empleado e
INNER JOIN
    departamento d
ON
    e.fk_departamento = d.pk_departamento
GROUP BY
    d.departamento
HAVING
    AVG(TIMESTAMPDIFF(YEAR, e.fecha_nacimiento, CURDATE())) > 40;


-- 23. Mostrar todos los departamentos y el número de empleados
-- de cada uno, incluyendo los departamentos sin empleados.
SELECT
    d.departamento,
    COUNT(e.pk_empleado) AS total_empleados
FROM
    departamento d
LEFT JOIN
    empleado e
ON
    d.pk_departamento = e.fk_departamento
GROUP BY
    d.pk_departamento,
    d.departamento
ORDER BY
    total_empleados DESC;


-- 24. Explicar la diferencia entre WHERE y HAVING.
--
-- WHERE filtra registros antes de realizar la agrupación.
-- HAVING filtra los resultados después de realizar GROUP BY.
--
-- EJEMPLO DE WHERE:
SELECT
    *
FROM
    empleado
WHERE
    sueldo >= 1800;
--
-- EJEMPLO DE HAVING:
SELECT
    fk_departamento,
    AVG(sueldo) AS sueldo_promedio
FROM
    empleado
GROUP BY
    fk_departamento
HAVING
    AVG(sueldo) >= 1800;
