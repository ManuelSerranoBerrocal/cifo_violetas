USE eduvioleta;

CREATE OR REPLACE VIEW info_tablas AS
SELECT TABLE_NAME AS tabla, COLUMN_NAME AS campo, DATA_TYPE AS tipo_dato,
       COLUMN_TYPE AS tipo_completo, CHARACTER_MAXIMUM_LENGTH AS longitud,
       IS_NULLABLE AS admite_null, COLUMN_KEY AS clave,
       COLUMN_COMMENT AS comentario
FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA=DATABASE();

CREATE OR REPLACE VIEW registros_tablas AS
SELECT 'comunidad_autonoma' AS tabla,COUNT(*) AS registros FROM comunidad_autonoma UNION ALL
SELECT 'provincia',COUNT(*) FROM provincia UNION ALL SELECT 'municipio',COUNT(*) FROM municipio UNION ALL
SELECT 'departamento',COUNT(*) FROM departamento UNION ALL SELECT 'cargo',COUNT(*) FROM cargo UNION ALL
SELECT 'familia_profesional',COUNT(*) FROM familia_profesional UNION ALL SELECT 'especialidad',COUNT(*) FROM especialidad UNION ALL
SELECT 'curso',COUNT(*) FROM curso UNION ALL SELECT 'aula_fisica',COUNT(*) FROM aula_fisica UNION ALL
SELECT 'usuario',COUNT(*) FROM usuario UNION ALL SELECT 'alumno',COUNT(*) FROM alumno UNION ALL
SELECT 'staff',COUNT(*) FROM staff UNION ALL SELECT 'docente',COUNT(*) FROM docente UNION ALL
SELECT 'administrativo',COUNT(*) FROM administrativo UNION ALL SELECT 'director',COUNT(*) FROM director UNION ALL
SELECT 'convocatoria',COUNT(*) FROM convocatoria UNION ALL SELECT 'sesion',COUNT(*) FROM sesion UNION ALL
SELECT 'justificacion',COUNT(*) FROM justificacion UNION ALL SELECT 'sancion',COUNT(*) FROM sancion UNION ALL
SELECT 'modulo',COUNT(*) FROM modulo UNION ALL SELECT 'material',COUNT(*) FROM material UNION ALL
SELECT 'anuncio',COUNT(*) FROM anuncio UNION ALL SELECT 'incidencia',COUNT(*) FROM incidencia UNION ALL
SELECT 'matricula',COUNT(*) FROM matricula UNION ALL SELECT 'firma_entrada',COUNT(*) FROM firma_entrada UNION ALL
SELECT 'firma_salida',COUNT(*) FROM firma_salida UNION ALL SELECT 'entrega',COUNT(*) FROM entrega UNION ALL
SELECT 'mensaje_privado',COUNT(*) FROM mensaje_privado UNION ALL SELECT 'notificacion',COUNT(*) FROM notificacion;

CREATE OR REPLACE VIEW estructura_bbdd AS
SELECT 'TABLA' AS tipo_objeto,TABLE_NAME AS nombre,ENGINE AS detalle
FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_TYPE='BASE TABLE'
UNION ALL
SELECT 'TRIGGER',TRIGGER_NAME,CONCAT(EVENT_MANIPULATION,' ',EVENT_OBJECT_TABLE)
FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA=DATABASE()
UNION ALL
SELECT ROUTINE_TYPE,ROUTINE_NAME,ROUTINE_DEFINITION
FROM information_schema.ROUTINES WHERE ROUTINE_SCHEMA=DATABASE();

DELIMITER $$
CREATE FUNCTION fn_nombre_completo(p_id_usuario INT)
RETURNS VARCHAR(301) READS SQL DATA
BEGIN
 DECLARE v_nombre VARCHAR(301);
 SELECT CONCAT(nombre,' ',apellidos) INTO v_nombre FROM usuario WHERE id_usuario=p_id_usuario;
 RETURN v_nombre;
END$$

CREATE FUNCTION fn_calcular_inasistencias(p_id_alumno INT,p_id_convocatoria INT)
RETURNS DECIMAL(5,2) READS SQL DATA
BEGIN
 DECLARE v_total INT DEFAULT 0;
 DECLARE v_ausencias INT DEFAULT 0;
 SELECT COUNT(*) INTO v_total FROM sesion
  WHERE fk_convocatoria=p_id_convocatoria AND estado_sesion='Cerrada';
 IF v_total=0 THEN RETURN 0.00; END IF;
 SELECT COUNT(*) INTO v_ausencias FROM sesion s
  WHERE s.fk_convocatoria=p_id_convocatoria AND s.estado_sesion='Cerrada'
    AND (NOT EXISTS (SELECT 1 FROM firma_entrada fe WHERE fe.fk_sesion=s.id_sesion AND fe.fk_alumno=p_id_alumno)
      OR NOT EXISTS (SELECT 1 FROM firma_salida fs WHERE fs.fk_sesion=s.id_sesion AND fs.fk_alumno=p_id_alumno));
 RETURN ROUND((v_ausencias/v_total)*100,2);
END$$

-- Validación de modalidad y aula en convocatoria. La FK conserva ON DELETE SET NULL.
CREATE TRIGGER trg_convocatoria_validar_aula_bi BEFORE INSERT ON convocatoria FOR EACH ROW
BEGIN
 IF (NEW.modalidad='Presencial' AND NEW.fk_aula IS NULL)
    OR (NEW.modalidad='Teleformación' AND NEW.fk_aula IS NOT NULL) THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Presencial requiere aula y teleformación debe tener fk_aula NULL';
 END IF;
END$$
CREATE TRIGGER trg_convocatoria_validar_aula_bu BEFORE UPDATE ON convocatoria FOR EACH ROW
BEGIN
 IF (NEW.modalidad='Presencial' AND NEW.fk_aula IS NULL)
    OR (NEW.modalidad='Teleformación' AND NEW.fk_aula IS NOT NULL) THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Presencial requiere aula y teleformación debe tener fk_aula NULL';
 END IF;
END$$

-- La sesión debe respetar la modalidad de su convocatoria.
CREATE TRIGGER trg_sesion_validar_aula_bi BEFORE INSERT ON sesion FOR EACH ROW
BEGIN
 DECLARE v_modalidad VARCHAR(20);
 SELECT modalidad INTO v_modalidad FROM convocatoria WHERE id_convocatoria=NEW.fk_convocatoria;
 IF (v_modalidad='Presencial' AND NEW.fk_aula IS NULL)
    OR (v_modalidad='Teleformación' AND NEW.fk_aula IS NOT NULL) THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='El aula de la sesión no coincide con la modalidad de la convocatoria';
 END IF;
END$$
CREATE TRIGGER trg_sesion_validar_aula_bu BEFORE UPDATE ON sesion FOR EACH ROW
BEGIN
 DECLARE v_modalidad VARCHAR(20);
 SELECT modalidad INTO v_modalidad FROM convocatoria WHERE id_convocatoria=NEW.fk_convocatoria;
 IF (v_modalidad='Presencial' AND NEW.fk_aula IS NULL)
    OR (v_modalidad='Teleformación' AND NEW.fk_aula IS NOT NULL) THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='El aula de la sesión no coincide con la modalidad de la convocatoria';
 END IF;
END$$

-- ISA: valida la categoría y evita cambios de tipo incompatibles con los subtipos existentes.
CREATE TRIGGER trg_usuario_tipo_bu BEFORE UPDATE ON usuario FOR EACH ROW
BEGIN
 IF NEW.tipo_usuario<>OLD.tipo_usuario AND (
   EXISTS(SELECT 1 FROM alumno WHERE id_usuario=OLD.id_usuario)
   OR EXISTS(SELECT 1 FROM staff WHERE id_usuario=OLD.id_usuario)) THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='No se puede cambiar el tipo de usuario después de crear su subtipo';
 END IF;
END$$
CREATE TRIGGER trg_alumno_isa_bi BEFORE INSERT ON alumno FOR EACH ROW
BEGIN
 IF (SELECT tipo_usuario FROM usuario WHERE id_usuario=NEW.id_usuario) <> 'alumno' THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='El usuario debe tener tipo_usuario alumno';
 END IF;
 IF EXISTS(SELECT 1 FROM staff WHERE id_usuario=NEW.id_usuario) THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Un alumno no puede pertenecer a STAFF';
 END IF;
END$$

CREATE TRIGGER trg_alumno_isa_bu BEFORE UPDATE ON alumno FOR EACH ROW
BEGIN
 IF (SELECT tipo_usuario FROM usuario WHERE id_usuario=NEW.id_usuario)<>'alumno'
 OR EXISTS(SELECT 1 FROM staff WHERE id_usuario=NEW.id_usuario) THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Actualización de ALUMNO incompatible con la jerarquía ISA';
 END IF;
END$$
CREATE TRIGGER trg_staff_isa_bi BEFORE INSERT ON staff FOR EACH ROW
BEGIN
 IF (SELECT tipo_usuario FROM usuario WHERE id_usuario=NEW.id_usuario) NOT IN ('docente','administrativo','director') THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='El tipo_usuario no corresponde a STAFF';
 END IF;
 IF EXISTS(SELECT 1 FROM alumno WHERE id_usuario=NEW.id_usuario) THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Un miembro de STAFF no puede ser alumno';
 END IF;
END$$

CREATE TRIGGER trg_staff_isa_bu BEFORE UPDATE ON staff FOR EACH ROW
BEGIN
 IF (SELECT tipo_usuario FROM usuario WHERE id_usuario=NEW.id_usuario) NOT IN ('docente','administrativo','director')
 OR EXISTS(SELECT 1 FROM alumno WHERE id_usuario=NEW.id_usuario) THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Actualización de STAFF incompatible con la jerarquía ISA';
 END IF;
END$$

-- Cada subtipo de STAFF debe coincidir con tipo_usuario y ser exclusivo.
CREATE TRIGGER trg_docente_isa_bi BEFORE INSERT ON docente FOR EACH ROW
BEGIN
 IF (SELECT tipo_usuario FROM usuario u JOIN staff st ON st.id_usuario=u.id_usuario WHERE u.id_usuario=NEW.id_usuario)<>'docente'
 OR EXISTS(SELECT 1 FROM administrativo WHERE id_usuario=NEW.id_usuario)
 OR EXISTS(SELECT 1 FROM director WHERE id_usuario=NEW.id_usuario) THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='El subtipo DOCENTE no coincide con el tipo de usuario o ya existe otro subtipo';
 END IF;
END$$
CREATE TRIGGER trg_administrativo_isa_bi BEFORE INSERT ON administrativo FOR EACH ROW
BEGIN
 IF (SELECT tipo_usuario FROM usuario u JOIN staff st ON st.id_usuario=u.id_usuario WHERE u.id_usuario=NEW.id_usuario)<>'administrativo'
 OR EXISTS(SELECT 1 FROM docente WHERE id_usuario=NEW.id_usuario)
 OR EXISTS(SELECT 1 FROM director WHERE id_usuario=NEW.id_usuario) THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='El subtipo ADMINISTRATIVO no coincide con el tipo de usuario o ya existe otro subtipo';
 END IF;
END$$
CREATE TRIGGER trg_director_isa_bi BEFORE INSERT ON director FOR EACH ROW
BEGIN
 IF (SELECT tipo_usuario FROM usuario u JOIN staff st ON st.id_usuario=u.id_usuario WHERE u.id_usuario=NEW.id_usuario)<>'director'
 OR EXISTS(SELECT 1 FROM docente WHERE id_usuario=NEW.id_usuario)
 OR EXISTS(SELECT 1 FROM administrativo WHERE id_usuario=NEW.id_usuario) THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='El subtipo DIRECTOR no coincide con el tipo de usuario o ya existe otro subtipo';
 END IF;
END$$

CREATE TRIGGER trg_docente_isa_bu BEFORE UPDATE ON docente FOR EACH ROW
BEGIN
 IF (SELECT tipo_usuario FROM usuario WHERE id_usuario=NEW.id_usuario)<>'docente'
 OR EXISTS(SELECT 1 FROM administrativo WHERE id_usuario=NEW.id_usuario)
 OR EXISTS(SELECT 1 FROM director WHERE id_usuario=NEW.id_usuario) THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Actualización de DOCENTE incompatible con la jerarquía ISA';
 END IF;
END$$
CREATE TRIGGER trg_administrativo_isa_bu BEFORE UPDATE ON administrativo FOR EACH ROW
BEGIN
 IF (SELECT tipo_usuario FROM usuario WHERE id_usuario=NEW.id_usuario)<>'administrativo'
 OR EXISTS(SELECT 1 FROM docente WHERE id_usuario=NEW.id_usuario)
 OR EXISTS(SELECT 1 FROM director WHERE id_usuario=NEW.id_usuario) THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Actualización de ADMINISTRATIVO incompatible con la jerarquía ISA';
 END IF;
END$$
CREATE TRIGGER trg_director_isa_bu BEFORE UPDATE ON director FOR EACH ROW
BEGIN
 IF (SELECT tipo_usuario FROM usuario WHERE id_usuario=NEW.id_usuario)<>'director'
 OR EXISTS(SELECT 1 FROM docente WHERE id_usuario=NEW.id_usuario)
 OR EXISTS(SELECT 1 FROM administrativo WHERE id_usuario=NEW.id_usuario) THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Actualización de DIRECTOR incompatible con la jerarquía ISA';
 END IF;
END$$

CREATE TRIGGER trg_matricula_unica_bi BEFORE INSERT ON matricula FOR EACH ROW
BEGIN
 IF NEW.estado='Activa' AND EXISTS(SELECT 1 FROM matricula WHERE fk_alumno=NEW.fk_alumno AND estado='Activa') THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='El alumno ya tiene una matrícula activa';
 END IF;
END$$
CREATE TRIGGER trg_matricula_unica_bu BEFORE UPDATE ON matricula FOR EACH ROW
BEGIN
 IF NEW.estado='Activa' AND EXISTS(SELECT 1 FROM matricula WHERE fk_alumno=NEW.fk_alumno AND estado='Activa' AND id_matricula<>OLD.id_matricula) THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='El alumno ya tiene otra matrícula activa';
 END IF;
END$$

-- Solo se admiten firmas en sesiones abiertas y con matrícula activa.
CREATE TRIGGER trg_firma_entrada_bi BEFORE INSERT ON firma_entrada FOR EACH ROW
BEGIN
 IF NOT EXISTS(SELECT 1 FROM sesion s JOIN matricula m ON m.fk_convocatoria=s.fk_convocatoria
   WHERE s.id_sesion=NEW.fk_sesion AND s.estado_sesion='Abierta' AND m.fk_alumno=NEW.fk_alumno AND m.estado='Activa') THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Firma no permitida: sesión cerrada o alumno sin matrícula activa';
 END IF;
END$$
CREATE TRIGGER trg_firma_salida_bi BEFORE INSERT ON firma_salida FOR EACH ROW
BEGIN
 IF NOT EXISTS(SELECT 1 FROM firma_entrada fe WHERE fe.fk_sesion=NEW.fk_sesion AND fe.fk_alumno=NEW.fk_alumno) THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='No se puede firmar salida sin una firma de entrada';
 END IF;
 IF NOT EXISTS(SELECT 1 FROM sesion s JOIN matricula m ON m.fk_convocatoria=s.fk_convocatoria
   WHERE s.id_sesion=NEW.fk_sesion AND s.estado_sesion='Abierta' AND m.fk_alumno=NEW.fk_alumno AND m.estado='Activa') THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Firma no permitida: sesión cerrada o alumno sin matrícula activa';
 END IF;
END$$
CREATE TRIGGER trg_firma_entrada_bu BEFORE UPDATE ON firma_entrada FOR EACH ROW
BEGIN
 IF NOT EXISTS(SELECT 1 FROM sesion WHERE id_sesion=OLD.fk_sesion AND estado_sesion='Abierta')
 OR NOT EXISTS(SELECT 1 FROM sesion WHERE id_sesion=NEW.fk_sesion AND estado_sesion='Abierta') THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='No se puede modificar una firma de una sesión cerrada';
 END IF;
END$$
CREATE TRIGGER trg_firma_salida_bu BEFORE UPDATE ON firma_salida FOR EACH ROW
BEGIN
 IF NOT EXISTS(SELECT 1 FROM sesion WHERE id_sesion=OLD.fk_sesion AND estado_sesion='Abierta')
 OR NOT EXISTS(SELECT 1 FROM sesion WHERE id_sesion=NEW.fk_sesion AND estado_sesion='Abierta') THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='No se puede modificar una firma de una sesión cerrada';
 END IF;
END$$

CREATE TRIGGER trg_firma_entrada_bd BEFORE DELETE ON firma_entrada FOR EACH ROW
BEGIN
 IF NOT EXISTS(SELECT 1 FROM sesion WHERE id_sesion=OLD.fk_sesion AND estado_sesion='Abierta') THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='No se puede eliminar una firma de una sesión cerrada';
 END IF;
END$$
CREATE TRIGGER trg_firma_salida_bd BEFORE DELETE ON firma_salida FOR EACH ROW
BEGIN
 IF NOT EXISTS(SELECT 1 FROM sesion WHERE id_sesion=OLD.fk_sesion AND estado_sesion='Abierta') THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='No se puede eliminar una firma de una sesión cerrada';
 END IF;
END$$

-- Justificación laboral exige contrato. Motivos médicos/personales se rechazan automáticamente.
CREATE TRIGGER trg_justificacion_bi BEFORE INSERT ON justificacion FOR EACH ROW
BEGIN
 IF NEW.tipo_motivo<>'Laboral' THEN
  SET NEW.estado='Rechazada';
  SET NEW.fecha_revision=COALESCE(NEW.fecha_revision,CURDATE());
  SET NEW.comentario_revision=COALESCE(NEW.comentario_revision,'Rechazada automáticamente: solo se admiten justificaciones laborales.');
 ELSEIF NEW.archivo_adjunto IS NULL OR TRIM(NEW.archivo_adjunto)='' THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='La justificación laboral requiere contrato adjunto';
 END IF;
END$$
CREATE TRIGGER trg_justificacion_bu BEFORE UPDATE ON justificacion FOR EACH ROW
BEGIN
 IF NEW.tipo_motivo<>'Laboral' THEN
  SET NEW.estado='Rechazada';
  SET NEW.fecha_revision=COALESCE(NEW.fecha_revision,CURDATE());
  SET NEW.comentario_revision=COALESCE(NEW.comentario_revision,'Rechazada automáticamente: solo se admiten justificaciones laborales.');
 ELSEIF NEW.archivo_adjunto IS NULL OR TRIM(NEW.archivo_adjunto)='' THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='La justificación laboral requiere contrato adjunto';
 END IF;
 IF NEW.estado IN ('Aprobada','Rechazada') AND NEW.fecha_revision IS NULL THEN SET NEW.fecha_revision=CURDATE(); END IF;
END$$

CREATE TRIGGER trg_entrega_calificacion_bi BEFORE INSERT ON entrega FOR EACH ROW
BEGIN
 IF NEW.calificacion IS NOT NULL AND (NEW.calificacion<0 OR NEW.calificacion>10) THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='La calificación debe estar entre 0 y 10';
 END IF;
END$$
CREATE TRIGGER trg_entrega_calificacion_bu BEFORE UPDATE ON entrega FOR EACH ROW
BEGIN
 IF NEW.calificacion IS NOT NULL AND (NEW.calificacion<0 OR NEW.calificacion>10) THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='La calificación debe estar entre 0 y 10';
 END IF;
END$$

-- Las justificaciones rechazadas generan sanción; las aprobadas anulan la sanción de esa causa.
CREATE TRIGGER trg_justificacion_resultado_ai AFTER INSERT ON justificacion FOR EACH ROW
BEGIN
 IF NEW.estado='Rechazada' AND NOT EXISTS (SELECT 1 FROM justificacion j
     WHERE j.fk_alumno=NEW.fk_alumno AND j.fk_convocatoria=NEW.fk_convocatoria AND j.estado='Aprobada') THEN
  UPDATE alumno SET estado_academico='Sancionado' WHERE id_usuario=NEW.fk_alumno;
  INSERT INTO sancion (fecha_inicio,fecha_fin,motivo,estado,fk_alumno,fk_convocatoria)
  VALUES (CURDATE(),DATE_ADD(CURDATE(),INTERVAL 6 MONTH),'Justificación rechazada o no válida.','Activa',NEW.fk_alumno,NEW.fk_convocatoria);
 END IF;
END$$
CREATE TRIGGER trg_justificacion_resultado_au AFTER UPDATE ON justificacion FOR EACH ROW
BEGIN
 IF OLD.estado<>NEW.estado AND NEW.estado='Aprobada' THEN
  UPDATE sancion SET estado='Anulada' WHERE fk_alumno=NEW.fk_alumno AND fk_convocatoria=NEW.fk_convocatoria AND estado IN ('Pendiente','Activa');
  IF NOT EXISTS(SELECT 1 FROM sancion WHERE fk_alumno=NEW.fk_alumno AND estado='Activa')
     AND NOT EXISTS(SELECT 1 FROM justificacion j WHERE j.fk_alumno=NEW.fk_alumno
       AND j.id_justificacion<>NEW.id_justificacion AND j.estado='Pendiente') THEN
   UPDATE alumno SET estado_academico='Regular' WHERE id_usuario=NEW.fk_alumno;
  END IF;
 ELSEIF OLD.estado<>NEW.estado AND NEW.estado='Rechazada' THEN
  IF NOT EXISTS(SELECT 1 FROM justificacion j WHERE j.fk_alumno=NEW.fk_alumno AND j.fk_convocatoria=NEW.fk_convocatoria AND j.estado='Aprobada') THEN
   UPDATE alumno SET estado_academico='Sancionado' WHERE id_usuario=NEW.fk_alumno;
   IF EXISTS(SELECT 1 FROM sancion WHERE fk_alumno=NEW.fk_alumno AND fk_convocatoria=NEW.fk_convocatoria AND estado IN ('Pendiente','Activa')) THEN
    UPDATE sancion SET fecha_inicio=CURDATE(),fecha_fin=DATE_ADD(CURDATE(),INTERVAL 6 MONTH),estado='Activa'
    WHERE fk_alumno=NEW.fk_alumno AND fk_convocatoria=NEW.fk_convocatoria AND estado IN ('Pendiente','Activa');
   ELSE
    INSERT INTO sancion (fecha_inicio,fecha_fin,motivo,estado,fk_alumno,fk_convocatoria)
    VALUES (CURDATE(),DATE_ADD(CURDATE(),INTERVAL 6 MONTH),'Justificación rechazada o no válida.','Activa',NEW.fk_alumno,NEW.fk_convocatoria);
   END IF;
  END IF;
 END IF;
END$$
DELIMITER ;
