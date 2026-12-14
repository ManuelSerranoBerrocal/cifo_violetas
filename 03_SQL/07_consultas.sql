USE eduvioleta;

-- 1. Selección simple: alumnos activos.
SELECT u.id_usuario, CONCAT(u.nombre,' ',u.apellidos) AS alumno, u.email
FROM usuario u JOIN alumno a ON a.id_usuario=u.id_usuario
WHERE u.estado='Activo' ORDER BY u.apellidos;

-- 2. INNER JOIN múltiple: matrícula, convocatoria, curso y alumno.
SELECT m.id_matricula, CONCAT(u.nombre,' ',u.apellidos) AS alumno,
       co.codigo_convocatoria, cu.nombre AS curso, m.estado
FROM matricula m
JOIN alumno a ON a.id_usuario=m.fk_alumno
JOIN usuario u ON u.id_usuario=a.id_usuario
JOIN convocatoria co ON co.id_convocatoria=m.fk_convocatoria
JOIN curso cu ON cu.id_curso=co.fk_curso;

-- 3. LEFT JOIN: alumnos sin entregas.
SELECT u.id_usuario, CONCAT(u.nombre,' ',u.apellidos) AS alumno
FROM alumno a JOIN usuario u ON u.id_usuario=a.id_usuario
LEFT JOIN entrega e ON e.fk_alumno=a.id_usuario
WHERE e.id_entrega IS NULL;

-- 4. Subconsulta no correlacionada: matrículas con nota superior a la media.
SELECT m.* FROM matricula m
WHERE m.calificacion_final > (SELECT AVG(calificacion_final) FROM matricula WHERE calificacion_final IS NOT NULL);

-- 5. CTE: resumen de asistencia válida (entrada y salida) y ausencias.
WITH sesiones_previstas AS (
 SELECT s.fk_convocatoria, m.fk_alumno, COUNT(*) AS total_sesiones,
        SUM(CASE WHEN fe.id_firma_entrada IS NOT NULL AND fs.id_firma_salida IS NOT NULL THEN 1 ELSE 0 END) AS asistencias_validas
 FROM sesion s
 JOIN matricula m ON m.fk_convocatoria=s.fk_convocatoria
 LEFT JOIN firma_entrada fe ON fe.fk_sesion=s.id_sesion AND fe.fk_alumno=m.fk_alumno
 LEFT JOIN firma_salida fs ON fs.fk_sesion=s.id_sesion AND fs.fk_alumno=m.fk_alumno
 WHERE s.estado_sesion='Cerrada'
 GROUP BY s.fk_convocatoria,m.fk_alumno
)
SELECT fk_convocatoria,fk_alumno,total_sesiones,asistencias_validas,
       total_sesiones-asistencias_validas AS ausencias
FROM sesiones_previstas ORDER BY fk_convocatoria,fk_alumno;

-- 6. Window Function: ranking de calificaciones por convocatoria.
SELECT fk_convocatoria,fk_alumno,calificacion_final,
       RANK() OVER(PARTITION BY fk_convocatoria ORDER BY calificacion_final DESC) AS posicion
FROM matricula WHERE calificacion_final IS NOT NULL;

-- 7. Window Function: media acumulada de calificaciones dentro de cada convocatoria.
SELECT fk_convocatoria,fk_alumno,calificacion_final,
       AVG(calificacion_final) OVER (PARTITION BY fk_convocatoria ORDER BY fk_alumno ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS media_acumulada
FROM matricula WHERE calificacion_final IS NOT NULL;

-- 8. Funciones de texto y fecha: UPPER, LOWER, DATE_FORMAT, TIMESTAMPDIFF.
SELECT UPPER(u.nombre) AS nombre_mayusculas, LOWER(u.email) AS correo_minusculas,
       DATE_FORMAT(u.fecha_alta,'%d/%m/%Y') AS alta,
       TIMESTAMPDIFF(YEAR,a.fecha_nacimiento,CURDATE()) AS edad
FROM usuario u JOIN alumno a ON a.id_usuario=u.id_usuario;

-- 9. Agregación y redondeo: COUNT, AVG, ROUND, MIN, MAX.
SELECT fk_convocatoria,COUNT(*) AS matriculas,
       ROUND(AVG(calificacion_final),2) AS media,
       MIN(calificacion_final) AS minima,MAX(calificacion_final) AS maxima
FROM matricula GROUP BY fk_convocatoria;

-- 10. IFNULL y COALESCE: entregas sin nota.
SELECT e.id_entrega,COALESCE(e.comentario,'Sin comentario') AS comentario,
       IFNULL(CAST(e.calificacion AS CHAR),'Pendiente') AS nota
FROM entrega e;

-- 11. GROUP_CONCAT: docentes por departamento.
SELECT d.nombre AS departamento,
       GROUP_CONCAT(CONCAT(u.nombre,' ',u.apellidos) ORDER BY u.apellidos SEPARATOR ', ') AS personal
FROM staff st JOIN departamento d ON d.id_departamento=st.fk_departamento
JOIN usuario u ON u.id_usuario=st.id_usuario
GROUP BY d.id_departamento,d.nombre;

-- 12. DATEDIFF: días restantes de convocatoria.
SELECT codigo_convocatoria,DATEDIFF(fecha_fin,CURDATE()) AS dias_hasta_fin
FROM convocatoria WHERE estado IN ('Activa','Planificada');

-- 13. Subconsulta correlacionada: alumnos con al menos una entrega calificada.
SELECT u.id_usuario,CONCAT(u.nombre,' ',u.apellidos) AS alumno
FROM alumno a JOIN usuario u ON u.id_usuario=a.id_usuario
WHERE EXISTS (SELECT 1 FROM entrega e WHERE e.fk_alumno=a.id_usuario AND e.calificacion IS NOT NULL);

-- 14. LAG: diferencia de nota respecto a la fila anterior.
SELECT fk_convocatoria,fk_alumno,calificacion_final,
       LAG(calificacion_final) OVER(PARTITION BY fk_convocatoria ORDER BY calificacion_final) AS nota_anterior
FROM matricula WHERE calificacion_final IS NOT NULL;

-- 15. Notificaciones recientes, ordenadas cronológicamente.
SELECT fk_usuario,tipo,titulo,DATE_FORMAT(fecha_creacion,'%d/%m/%Y %H:%i') AS fecha
FROM notificacion ORDER BY fecha_creacion DESC;
