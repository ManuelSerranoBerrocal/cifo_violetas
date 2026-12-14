USE eduvioleta;

-- 8.9) ASISTENCIA, ENTREGAS Y COMUNICACIÓN
-- Estas son firmas históricas de sesiones ya cerradas. Se cargan antes del archivo 08,
-- que instala los triggers para impedir nuevas firmas o modificaciones en sesiones cerradas.
-- Alumno 7 (Manuel Serrano) - Asiste a todas las sesiones cerradas
INSERT INTO firma_entrada (hora_firma, fk_sesion, fk_alumno) VALUES 
('2026-11-03 16:05:00', 1, 7), 
('2026-11-05 16:02:00', 2, 7), 
('2026-11-10 16:03:00', 3, 7),
('2026-11-12 16:01:00', 4, 7), 
('2026-11-17 16:04:00', 5, 7);

INSERT INTO firma_salida (hora_firma, fk_sesion, fk_alumno) VALUES 
('2026-11-03 19:55:00', 1, 7), 
('2026-11-05 19:58:00', 2, 7), 
('2026-11-10 19:57:00', 3, 7),
('2026-11-12 19:59:00', 4, 7), 
('2026-11-17 19:56:00', 5, 7);

-- Firmas ficticias de los 15 alumnos demo en sesiones 7-15.
-- No se modifica la asistencia del alumnado original.

INSERT INTO firma_entrada (hora_firma,fk_sesion,fk_alumno) VALUES
('2027-01-01 09:05:00',7,61),
('2027-01-02 09:05:00',8,62),
('2027-01-03 09:05:00',9,63),
('2027-01-04 09:05:00',10,64),
('2027-01-05 09:05:00',11,65),
('2027-01-06 09:05:00',12,66),
('2027-01-07 09:05:00',13,67),
('2027-01-08 09:05:00',14,68),
('2027-01-09 09:05:00',15,69),
('2027-01-01 09:05:00',7,70),
('2027-01-02 09:05:00',8,71),
('2027-01-03 09:05:00',9,72),
('2027-01-04 09:05:00',10,73),
('2027-01-05 09:05:00',11,74),
('2027-01-06 09:05:00',12,75);


INSERT INTO firma_salida (hora_firma,fk_sesion,fk_alumno) VALUES
('2027-01-01 12:55:00',7,61),
('2027-01-02 12:55:00',8,62),
('2027-01-03 12:55:00',9,63),
('2027-01-04 12:55:00',10,64),
('2027-01-05 12:55:00',11,65),
('2027-01-06 12:55:00',12,66),
('2027-01-07 12:55:00',13,67),
('2027-01-08 12:55:00',14,68),
('2027-01-09 12:55:00',15,69),
('2027-01-01 12:55:00',7,70),
('2027-01-02 12:55:00',8,71),
('2027-01-03 12:55:00',9,72),
('2027-01-04 12:55:00',10,73),
('2027-01-05 12:55:00',11,74),
('2027-01-06 12:55:00',12,75);


-- Justificaciones de demostración (laborales y con adjunto ficticio).
INSERT INTO justificacion (tipo_motivo,archivo_adjunto,estado,fecha_solicitud,fk_alumno,fk_convocatoria) VALUES
('Laboral','/demo/contrato_alumno_61.pdf','Pendiente','2027-01-15',61,3),
('Laboral','/demo/contrato_alumno_62.pdf','Pendiente','2027-01-15',62,3),
('Laboral','/demo/contrato_alumno_63.pdf','Pendiente','2027-01-15',63,3),
('Laboral','/demo/contrato_alumno_64.pdf','Pendiente','2027-01-15',64,3),
('Laboral','/demo/contrato_alumno_65.pdf','Pendiente','2027-01-15',65,3),
('Laboral','/demo/contrato_alumno_66.pdf','Pendiente','2027-01-15',66,3),
('Laboral','/demo/contrato_alumno_67.pdf','Pendiente','2027-01-15',67,3),
('Laboral','/demo/contrato_alumno_68.pdf','Pendiente','2027-01-15',68,3),
('Laboral','/demo/contrato_alumno_69.pdf','Pendiente','2027-01-15',69,3),
('Laboral','/demo/contrato_alumno_70.pdf','Pendiente','2027-01-15',70,3),
('Laboral','/demo/contrato_alumno_71.pdf','Pendiente','2027-01-15',71,3),
('Laboral','/demo/contrato_alumno_72.pdf','Pendiente','2027-01-15',72,3),
('Laboral','/demo/contrato_alumno_73.pdf','Pendiente','2027-01-15',73,3),
('Laboral','/demo/contrato_alumno_74.pdf','Pendiente','2027-01-15',74,3),
('Laboral','/demo/contrato_alumno_75.pdf','Pendiente','2027-01-15',75,3);


-- Sanciones ficticias de demostración; no corresponden a los alumnos originales.
INSERT INTO sancion (fecha_inicio,fecha_fin,motivo,estado,fk_alumno,fk_convocatoria) VALUES
('2027-02-01','2027-07-31','Registro de demostración; no constituye sanción real.','Pendiente',61,3),
('2027-02-01','2027-07-31','Registro de demostración; no constituye sanción real.','Pendiente',62,3),
('2027-02-01','2027-07-31','Registro de demostración; no constituye sanción real.','Pendiente',63,3),
('2027-02-01','2027-07-31','Registro de demostración; no constituye sanción real.','Pendiente',64,3),
('2027-02-01','2027-07-31','Registro de demostración; no constituye sanción real.','Pendiente',65,3),
('2027-02-01','2027-07-31','Registro de demostración; no constituye sanción real.','Pendiente',66,3),
('2027-02-01','2027-07-31','Registro de demostración; no constituye sanción real.','Pendiente',67,3),
('2027-02-01','2027-07-31','Registro de demostración; no constituye sanción real.','Pendiente',68,3),
('2027-02-01','2027-07-31','Registro de demostración; no constituye sanción real.','Pendiente',69,3),
('2027-02-01','2027-07-31','Registro de demostración; no constituye sanción real.','Pendiente',70,3),
('2027-02-01','2027-07-31','Registro de demostración; no constituye sanción real.','Pendiente',71,3),
('2027-02-01','2027-07-31','Registro de demostración; no constituye sanción real.','Pendiente',72,3),
('2027-02-01','2027-07-31','Registro de demostración; no constituye sanción real.','Pendiente',73,3),
('2027-02-01','2027-07-31','Registro de demostración; no constituye sanción real.','Pendiente',74,3),
('2027-02-01','2027-07-31','Registro de demostración; no constituye sanción real.','Pendiente',75,3);
