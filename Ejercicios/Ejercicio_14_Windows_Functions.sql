/*
EJERCICIO 14. WINDOWS FUNCTIONS
Base de Datos: JARDINERÍA

CONCEPTOS CLAVE APLICADOS:
- PARTITION BY: divide las filas en grupos sin colapsarlas (como GROUP BY, pero sin perder el detalle de cada fila).
- ORDER BY dentro de OVER(): define el orden dentro de cada partición.
-- Frame Clause: Define un subconjunto específico de filas dentro de la partición paracálculos como totales acumulativos o promedios móviles.
- ROWS: marco físico (cuenta filas por posición).
- RANGE: marco lógico (agrupa filas con el mismo valor de orden).
- DENSE_RANK(): ranking sin saltos en empates.

o RANK(): calcula el ranking con saltos en empates
o ROW_NUMBER(): crea números únicos consecutivos
o DENSE_RANK(): calcula el ranking sin saltos en empates
o PERCENT_RANK(): posición relativa en porcentaje [0, 1]: (rank - 1) / (total_filas - 1)
o CUME_DIST(): distribución acumulada: rank / total_filas
o NTILE(n): divide la partición en n grupos iguales y devuelve el número de grupo
*/

USE jardineria;
/*
Ejercicio 1: Promedio por partición sin colapsar filas (PARTITION BY)
Muestra de la tabla pago las columnas id_transaccion, fk_cliente, fecha_pago y total, junto con una columna adicional llamada promedio_cliente que calcule 
el importe medio de pago de ese mismo cliente, manteniendo todas las filas originales.
*/
SELECT p.id_transaccion, p.fk_cliente, p.fecha_pago, p.total, 
       AVG(p.total) OVER (PARTITION BY p.fk_cliente) AS promedio_cliente
FROM pago p
ORDER BY p.fk_cliente, p.fecha_pago;


/*
Ejercicio 2: Acumulado secuencial usando ROWS
Sobre la tabla pago, muestra id_transaccion, fk_cliente, fecha_pago, total y una
columna adicional denominada acumulado_rows con el total acumulado de pagos por
cliente, ordenando cada partición por fecha_pago y desempatando por id_transaccion.
Utiliza un marco físico (ROWS) desde el inicio de la partición hasta la fila actual.
*/

SELECT id_transaccion, fk_cliente, fecha_pago, total, 
SUM(total) OVER (
    PARTITION BY fk_cliente
    ORDER BY fecha_pago, id_transaccion
    ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
) AS acumulado_rows
FROM pago;


/*
Ejercicio 3: Efecto de RANGE ante empates en el orden
Calcula el mismo acumulado por cliente del ejercicio anterior (columna acumulado_range),
pero ordenando cada partición únicamente por fecha_pago y utilizando un marco lógico
(RANGE) desde el inicio de la partición hasta la fila actual.
Observa qué ocurre cuando un mismo cliente realiza dos pagos en la misma fecha y
explica por qué difiere del resultado obtenido en el Ejercicio 2.
*/

SELECT id_transaccion, fk_cliente, fecha_pago, total, 
    SUM(p.total) OVER (
        PARTITION BY p.fk_cliente
        ORDER BY p.fecha_pago RANGE BETWEEN UNBOUNDED PRECEDING 
               AND CURRENT ROW
    ) AS acumulado_range
FROM pago p
ORDER BY p.fk_cliente, p.fecha_pago, p.id_transaccion;



/*
Ejercicio 4: Promedio móvil global con ROWS
Sobre la tabla pago, muestra id_transaccion, codigo_cliente, fecha_pago, total y una
columna promedio_movil_3 que calcule el promedio móvil global del importe (total)
considerando la fila actual y las 2 filas anteriores, según el orden fecha_pago e
id_transaccion. Ordena el resultado final por esos mismos campos.
*/

SELECT 
    p.id_transaccion,
    p.fk_cliente AS codigo_cliente,
    p.fecha_pago,
    p.total,
    AVG(p.total) OVER (
        ORDER BY p.fecha_pago, p.id_transaccion ROWS BETWEEN 2 PRECEDING AND CURRENT ROW 
    ) AS promedio_movil_3
FROM pago p
ORDER BY p.fecha_pago, p.id_transaccion;



/*
Ejercicio 5: Suma deslizante por grupo (N PRECEDING)
Haz una vista, denominada view_producto_gama, que muestre todos los productos de la
tabla producto junto con el nombre de su gama desde la tabla gama.
A partir de esta vista (view_producto_gama), muestra pk_producto, nombre, gama, precio_venta
y una columna suma_3_gama con la suma del precio_venta de la fila actual y de las 2 filas
anteriores dentro de su misma gama, ordenadas de menor a mayor por precio_venta y
desempatando por el pk_producto.
*/
-- Creao la vista base
CREATE OR REPLACE VIEW view_producto_gama AS
SELECT pr.pk_producto, pr.nombre, g.gama, pr.precio_venta
FROM producto pr
INNER JOIN gama_producto g ON pr.fk_gama = g.pk_gama;

-- Aplico Window Function sobre la vista
SELECT v.pk_producto, v.nombre, v.gama, v.precio_venta,
    SUM(v.precio_venta) OVER (
        PARTITION BY v.gama                        -- Reinicia la suma por cada gama
        ORDER BY v.precio_venta ASC, v.pk_producto -- Orden ascendente + desempate por ID
        ROWS BETWEEN 2 PRECEDING                   -- 2 filas anteriores
                 AND CURRENT ROW                   -- + la actual = 3 filas
    ) AS suma_3_gama
FROM view_producto_gama v
ORDER BY v.gama, v.precio_venta, v.pk_producto;

/*
Ejercicio 6: Ranking dentro de una partición
Sobre la vista view_producto_gama, del ejercicio anterior, muestra: pk_producto, nombre,
gama, precio_venta y una columna ranking_precio_gama que asigne una posición de ranking
sin saltos en caso de empate dentro de cada gama, ordenando los productos de mayor a
menor precio_venta.
*/

SELECT v.pk_producto, v.nombre, v.gama, v.precio_venta,
    DENSE_RANK() OVER (
        PARTITION BY v.gama                        
        ORDER BY v.precio_venta DESC               
    ) AS ranking_precio_gama
FROM view_producto_gama v
ORDER BY v.gama, ranking_precio_gama, v.precio_venta DESC;

