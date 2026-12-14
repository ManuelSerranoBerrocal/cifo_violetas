USE eduvioleta;
DELIMITER $$
CREATE PROCEDURE sp_cerrar_sesion(IN p_id_sesion INT,IN p_id_administrativo INT)
BEGIN
 DECLARE v_estado VARCHAR(20);
 DECLARE EXIT HANDLER FOR SQLEXCEPTION
 BEGIN ROLLBACK; RESIGNAL; END;
 START TRANSACTION;
 SELECT estado_sesion INTO v_estado FROM sesion WHERE id_sesion=p_id_sesion FOR UPDATE;
 IF v_estado IS NULL THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='La sesión indicada no existe'; END IF;
 IF v_estado<>'Abierta' THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='La sesión ya está cerrada'; END IF;
 IF NOT EXISTS(SELECT 1 FROM administrativo WHERE id_usuario=p_id_administrativo) THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='El usuario indicado no es administrativo';
 END IF;
 UPDATE sesion SET estado_sesion='Cerrada',fecha_cierre=NOW(),fk_administrativo_cierre=p_id_administrativo
 WHERE id_sesion=p_id_sesion;
 COMMIT;
END$$

CREATE PROCEDURE sp_mantenimiento_diario()
BEGIN
 DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
 START TRANSACTION;

 -- Primero se evalúan las sesiones cerradas, incluso si la convocatoria acaba hoy.
 UPDATE alumno a
 JOIN matricula m ON m.fk_alumno=a.id_usuario
 JOIN convocatoria c ON c.id_convocatoria=m.fk_convocatoria
 SET a.estado_academico='Bloqueado_Pendiente'
 WHERE m.estado='Activa'
   AND a.estado_academico<>'Sancionado'
   AND c.fecha_fin<=CURDATE()
   AND fn_calcular_inasistencias(a.id_usuario,m.fk_convocatoria)>=25
   AND NOT EXISTS (SELECT 1 FROM justificacion j
       WHERE j.fk_alumno=a.id_usuario AND j.fk_convocatoria=m.fk_convocatoria
         AND j.estado='Aprobada');

 -- Si no se presentó ninguna justificación, se activa una sanción pendiente existente.
 UPDATE sancion s
 JOIN matricula m ON m.fk_alumno=s.fk_alumno AND m.fk_convocatoria=s.fk_convocatoria
 JOIN convocatoria c ON c.id_convocatoria=m.fk_convocatoria
 SET s.fecha_inicio=CURDATE(),s.fecha_fin=DATE_ADD(CURDATE(),INTERVAL 6 MONTH),s.estado='Activa'
 WHERE m.estado='Activa' AND c.fecha_fin<=CURDATE() AND s.estado='Pendiente'
   AND fn_calcular_inasistencias(m.fk_alumno,m.fk_convocatoria)>=25
   AND NOT EXISTS (SELECT 1 FROM justificacion j WHERE j.fk_alumno=m.fk_alumno
       AND j.fk_convocatoria=m.fk_convocatoria);

 -- Si no se presentó ninguna justificación ni existía sanción, se crea una nueva.
 INSERT INTO sancion (fecha_inicio,fecha_fin,motivo,estado,fk_alumno,fk_convocatoria)
 SELECT CURDATE(),DATE_ADD(CURDATE(),INTERVAL 6 MONTH),
        'Inasistencias iguales o superiores al 25 % sin justificación presentada.',
        'Activa',m.fk_alumno,m.fk_convocatoria
 FROM matricula m JOIN convocatoria c ON c.id_convocatoria=m.fk_convocatoria
 WHERE m.estado='Activa' AND c.fecha_fin<=CURDATE()
   AND fn_calcular_inasistencias(m.fk_alumno,m.fk_convocatoria)>=25
   AND NOT EXISTS (SELECT 1 FROM justificacion j
       WHERE j.fk_alumno=m.fk_alumno AND j.fk_convocatoria=m.fk_convocatoria)
   AND NOT EXISTS (SELECT 1 FROM sancion s
       WHERE s.fk_alumno=m.fk_alumno AND s.fk_convocatoria=m.fk_convocatoria
         AND s.estado IN ('Pendiente','Activa'));

 UPDATE alumno a
 JOIN matricula m ON m.fk_alumno=a.id_usuario
 JOIN convocatoria c ON c.id_convocatoria=m.fk_convocatoria
 SET a.estado_academico='Sancionado'
 WHERE m.estado='Activa' AND c.fecha_fin<=CURDATE()
   AND EXISTS (SELECT 1 FROM sancion s WHERE s.fk_alumno=a.id_usuario
       AND s.fk_convocatoria=m.fk_convocatoria AND s.estado='Activa');

 UPDATE convocatoria SET estado='Finalizada'
 WHERE fecha_fin<CURDATE() AND estado IN ('Activa','Planificada');
 UPDATE sancion SET estado='Cumplida'
 WHERE fecha_fin<CURDATE() AND estado='Activa';
 UPDATE matricula m JOIN convocatoria c ON c.id_convocatoria=m.fk_convocatoria
 SET m.estado='Completada'
 WHERE c.estado='Finalizada' AND m.estado='Activa';
 COMMIT;
END$$
DELIMITER ;

-- El evento requiere privilegio EVENT y event_scheduler=ON.
-- Si tienes privilegios administrativos, habilita el programador con:
-- SET GLOBAL event_scheduler = ON;
DELIMITER $$
CREATE EVENT IF NOT EXISTS evt_mantenimiento_diario
ON SCHEDULE EVERY 1 DAY STARTS (CURRENT_DATE + INTERVAL 1 DAY + INTERVAL 2 HOUR)
DO CALL sp_mantenimiento_diario()$$
DELIMITER ;
