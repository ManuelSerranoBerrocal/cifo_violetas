USE eduvioleta;

-- 1) Deben existir exactamente 29 tablas físicas.
SELECT COUNT(*) AS total_tablas_fisicas
FROM information_schema.TABLES
WHERE TABLE_SCHEMA=DATABASE() AND TABLE_TYPE='BASE TABLE';

-- 2) Deben existir exactamente 3 vistas: info_tablas, registros_tablas, estructura_bbdd.
SELECT TABLE_NAME AS vista
FROM information_schema.VIEWS WHERE TABLE_SCHEMA=DATABASE();

-- 3) Confirmación de 29 tablas + 3 vistas = 32 objetos visibles en SHOW TABLES.
SELECT (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_TYPE='BASE TABLE') AS tablas,
       (SELECT COUNT(*) FROM information_schema.VIEWS WHERE TABLE_SCHEMA=DATABASE()) AS vistas,
       (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE()) AS objetos_totales;

-- 4) Recuento de registros por tabla.
SELECT * FROM registros_tablas ORDER BY registros,tabla;

-- 5) Tablas que no alcanzan el mínimo de 15 registros (revisar catálogos de referencia aparte).
SELECT * FROM registros_tablas
WHERE registros<15
  AND tabla NOT IN ('comunidad_autonoma','provincia','municipio','departamento','cargo',
                    'familia_profesional','especialidad','curso')
ORDER BY tabla;

-- 6) Comprobar usuarios sin subtipo y subtipos incoherentes.
SELECT u.id_usuario,u.nombre,u.apellidos,u.tipo_usuario
FROM usuario u
LEFT JOIN alumno a ON a.id_usuario=u.id_usuario
LEFT JOIN staff st ON st.id_usuario=u.id_usuario
WHERE (u.tipo_usuario='alumno' AND (a.id_usuario IS NULL OR st.id_usuario IS NOT NULL))
   OR (u.tipo_usuario IN ('docente','administrativo','director') AND (st.id_usuario IS NULL OR a.id_usuario IS NOT NULL));

-- 7) Miembros de STAFF sin subtipo especializado o con más de uno.
SELECT st.id_usuario,COUNT(x.id_usuario) AS subtipos
FROM staff st
LEFT JOIN (
 SELECT id_usuario FROM docente UNION ALL
 SELECT id_usuario FROM administrativo UNION ALL
 SELECT id_usuario FROM director
) x ON x.id_usuario=st.id_usuario
GROUP BY st.id_usuario HAVING COUNT(x.id_usuario)<>1;

-- 7b) El subtipo debe coincidir exactamente con tipo_usuario.
SELECT u.id_usuario,u.tipo_usuario,
       CASE WHEN d.id_usuario IS NOT NULL THEN 'docente'
            WHEN ad.id_usuario IS NOT NULL THEN 'administrativo'
            WHEN dr.id_usuario IS NOT NULL THEN 'director' END AS subtipo_real
FROM usuario u JOIN staff st ON st.id_usuario=u.id_usuario
LEFT JOIN docente d ON d.id_usuario=u.id_usuario
LEFT JOIN administrativo ad ON ad.id_usuario=u.id_usuario
LEFT JOIN director dr ON dr.id_usuario=u.id_usuario
WHERE (u.tipo_usuario='docente' AND d.id_usuario IS NULL)
   OR (u.tipo_usuario='administrativo' AND ad.id_usuario IS NULL)
   OR (u.tipo_usuario='director' AND dr.id_usuario IS NULL);

-- 8) Alumnos con más de una matrícula activa (debe devolver cero filas).
SELECT fk_alumno,COUNT(*) AS activas FROM matricula WHERE estado='Activa'
GROUP BY fk_alumno HAVING COUNT(*)>1;

-- 9) Firmas sin matrícula correspondiente (entrada y salida; debe devolver cero filas).
SELECT 'entrada' AS tipo,fe.id_firma_entrada AS id_firma,fe.fk_alumno,fe.fk_sesion
FROM firma_entrada fe JOIN sesion s ON s.id_sesion=fe.fk_sesion
LEFT JOIN matricula m ON m.fk_alumno=fe.fk_alumno AND m.fk_convocatoria=s.fk_convocatoria
WHERE m.id_matricula IS NULL
UNION ALL
SELECT 'salida',fs.id_firma_salida,fs.fk_alumno,fs.fk_sesion
FROM firma_salida fs JOIN sesion s ON s.id_sesion=fs.fk_sesion
LEFT JOIN matricula m ON m.fk_alumno=fs.fk_alumno AND m.fk_convocatoria=s.fk_convocatoria
WHERE m.id_matricula IS NULL;

-- 10) Firmas incompletas por alumno y sesión (la asistencia válida requiere entrada y salida).
SELECT fe.fk_sesion,fe.fk_alumno,'Falta firma de salida' AS incidencia
FROM firma_entrada fe LEFT JOIN firma_salida fs
 ON fs.fk_sesion=fe.fk_sesion AND fs.fk_alumno=fe.fk_alumno
WHERE fs.id_firma_salida IS NULL
UNION ALL
SELECT fs.fk_sesion,fs.fk_alumno,'Falta firma de entrada'
FROM firma_salida fs LEFT JOIN firma_entrada fe
 ON fe.fk_sesion=fs.fk_sesion AND fe.fk_alumno=fs.fk_alumno
WHERE fe.id_firma_entrada IS NULL;

-- 11) Coherencia modalidad/aula en convocatorias y sesiones.
SELECT id_convocatoria,codigo_convocatoria,modalidad,fk_aula
FROM convocatoria
WHERE (modalidad='Presencial' AND fk_aula IS NULL)
   OR (modalidad='Teleformación' AND fk_aula IS NOT NULL);
SELECT s.id_sesion,s.fk_convocatoria,s.fk_aula,c.modalidad
FROM sesion s JOIN convocatoria c ON c.id_convocatoria=s.fk_convocatoria
WHERE (c.modalidad='Presencial' AND s.fk_aula IS NULL)
   OR (c.modalidad='Teleformación' AND s.fk_aula IS NOT NULL);

-- 12) Alumnos con al menos 25 % de ausencias y estado que debe revisarse.
SELECT m.fk_alumno,m.fk_convocatoria,fn_calcular_inasistencias(m.fk_alumno,m.fk_convocatoria) AS porcentaje,
       a.estado_academico
FROM matricula m JOIN alumno a ON a.id_usuario=m.fk_alumno
WHERE fn_calcular_inasistencias(m.fk_alumno,m.fk_convocatoria)>=25;

-- 12b) Convocatorias sin sesiones, módulos o materiales propios (debe devolver cero filas).
SELECT c.id_convocatoria,c.codigo_convocatoria,'Sin sesiones' AS falta
FROM convocatoria c WHERE NOT EXISTS (SELECT 1 FROM sesion s WHERE s.fk_convocatoria=c.id_convocatoria)
UNION ALL
SELECT c.id_convocatoria,c.codigo_convocatoria,'Sin módulos'
FROM convocatoria c WHERE NOT EXISTS (SELECT 1 FROM modulo mo WHERE mo.fk_convocatoria=c.id_convocatoria)
UNION ALL
SELECT c.id_convocatoria,c.codigo_convocatoria,'Sin materiales'
FROM convocatoria c
WHERE NOT EXISTS (SELECT 1 FROM modulo mo JOIN material ma ON ma.fk_modulo=mo.id_modulo
                  WHERE mo.fk_convocatoria=c.id_convocatoria);

-- 13) Verificar objetos programados.
SELECT TRIGGER_NAME,EVENT_OBJECT_TABLE,EVENT_MANIPULATION FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA=DATABASE();
SELECT ROUTINE_NAME,ROUTINE_TYPE FROM information_schema.ROUTINES WHERE ROUTINE_SCHEMA=DATABASE();
SELECT EVENT_NAME,STATUS,INTERVAL_VALUE,INTERVAL_FIELD FROM information_schema.EVENTS WHERE EVENT_SCHEMA=DATABASE();

-- 14) Estado del programador de eventos.
SHOW VARIABLES LIKE 'event_scheduler';
