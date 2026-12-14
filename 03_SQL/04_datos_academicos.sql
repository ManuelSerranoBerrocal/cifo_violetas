USE eduvioleta;

-- 8.8) CONVOCATORIAS, MATRÍCULAS Y SESIONES
INSERT INTO convocatoria (codigo_convocatoria, fecha_inicio, fecha_fin, modalidad, horario, plazas, es_certificado, estado, fk_curso, fk_aula, fk_docente_responsable, descripcion) VALUES 
('26/CIFO/IFCD/001', '2026-11-01', '2026-12-15', 'Presencial', 'Tarde', 20, TRUE, 'Activa', 1, 1, 2, 'JavaScript con IA'),
('26/CIFO/ENAA/002', '2027-01-10', '2027-04-30', 'Presencial', 'Mañana', 15, TRUE, 'Planificada', 5, 3, 6, 'Eficiencia Energética');

-- 15 MATRÍCULAS ACTIVAS (Cumple requisito mínimo de la profe)
-- NOTA: Los IDs de alumnos son 7-21 (asignados por AUTO_INCREMENT en usuario)
INSERT INTO matricula (fecha_matricula, estado, calificacion_final, fk_alumno, fk_convocatoria) VALUES 
('2026-10-15', 'Activa', 9.50, 7, 1), 
('2026-10-15', 'Activa', 8.75, 8, 1), 
('2026-10-15', 'Activa', 6.50, 9, 1),
('2026-10-15', 'Activa', 9.00, 10, 1), 
('2026-10-15', 'Activa', 7.75, 11, 1), 
('2026-10-15', 'Activa', NULL, 12, 1),
('2026-10-15', 'Activa', NULL, 13, 1), 
('2026-10-15', 'Activa', NULL, 14, 1), 
('2026-10-15', 'Activa', NULL, 15, 1),
('2026-10-15', 'Activa', NULL, 16, 1), 
('2026-10-15', 'Activa', NULL, 17, 1), 
('2026-10-15', 'Activa', NULL, 18, 1),
('2026-10-15', 'Activa', NULL, 19, 1), 
('2026-10-15', 'Activa', NULL, 20, 1), 
('2026-10-15', 'Activa', NULL, 21, 1);

INSERT INTO sesion (fecha, hora_inicio, hora_fin, estado_sesion, fecha_cierre, fk_convocatoria, fk_aula, fk_docente, fk_administrativo_cierre) VALUES
('2026-11-03', '16:00:00', '20:00:00', 'Cerrada', '2026-11-03 20:05:00', 1, 1, 2, 3),
('2026-11-05', '16:00:00', '20:00:00', 'Cerrada', '2026-11-05 20:05:00', 1, 1, 2, 3),
('2026-11-10', '16:00:00', '20:00:00', 'Cerrada', '2026-11-10 20:05:00', 1, 1, 2, 3),
('2026-11-12', '16:00:00', '20:00:00', 'Cerrada', '2026-11-12 20:05:00', 1, 1, 2, 3),
('2026-11-17', '16:00:00', '20:00:00', 'Cerrada', '2026-11-17 20:05:00', 1, 1, 2, 3),
('2026-11-19', '16:00:00', '20:00:00', 'Abierta', NULL, 1, 1, 2, NULL);


-- Convocatorias adicionales de demostración para completar 15 registros.
-- La convocatoria 3 agrupa a los 15 alumnos ficticios (IDs 61-75).

INSERT INTO convocatoria (codigo_convocatoria,fecha_inicio,fecha_fin,modalidad,horario,plazas,es_certificado,estado,fk_curso,fk_aula,fk_docente_responsable,descripcion) VALUES
('DEMO-CIFO-003','2027-01-01','2027-01-28','Teleformación','Mañana',30,FALSE,'Planificada',1,NULL,22,'Convocatoria ficticia para pruebas académicas'),
('DEMO-CIFO-004','2027-02-01','2027-02-28','Teleformación','Mañana',30,FALSE,'Planificada',2,NULL,23,'Convocatoria ficticia para pruebas académicas'),
('DEMO-CIFO-005','2027-03-01','2027-03-28','Teleformación','Mañana',30,FALSE,'Planificada',3,NULL,24,'Convocatoria ficticia para pruebas académicas'),
('DEMO-CIFO-006','2027-04-01','2027-04-28','Teleformación','Mañana',30,FALSE,'Planificada',4,NULL,25,'Convocatoria ficticia para pruebas académicas'),
('DEMO-CIFO-007','2027-05-01','2027-05-28','Teleformación','Mañana',30,FALSE,'Planificada',5,NULL,26,'Convocatoria ficticia para pruebas académicas'),
('DEMO-CIFO-008','2027-06-01','2027-06-28','Teleformación','Mañana',30,FALSE,'Planificada',6,NULL,27,'Convocatoria ficticia para pruebas académicas'),
('DEMO-CIFO-009','2027-07-01','2027-07-28','Teleformación','Mañana',30,FALSE,'Planificada',7,NULL,28,'Convocatoria ficticia para pruebas académicas'),
('DEMO-CIFO-010','2027-08-01','2027-08-28','Teleformación','Mañana',30,FALSE,'Planificada',1,NULL,29,'Convocatoria ficticia para pruebas académicas'),
('DEMO-CIFO-011','2027-09-01','2027-09-28','Teleformación','Mañana',30,FALSE,'Planificada',2,NULL,30,'Convocatoria ficticia para pruebas académicas'),
('DEMO-CIFO-012','2027-10-01','2027-10-28','Teleformación','Mañana',30,FALSE,'Planificada',3,NULL,31,'Convocatoria ficticia para pruebas académicas'),
('DEMO-CIFO-013','2027-11-01','2027-11-28','Teleformación','Mañana',30,FALSE,'Planificada',4,NULL,32,'Convocatoria ficticia para pruebas académicas'),
('DEMO-CIFO-014','2027-12-01','2027-12-28','Teleformación','Mañana',30,FALSE,'Planificada',5,NULL,33,'Convocatoria ficticia para pruebas académicas'),
('DEMO-CIFO-015','2027-01-01','2027-01-28','Teleformación','Mañana',30,FALSE,'Planificada',6,NULL,22,'Convocatoria ficticia para pruebas académicas');


-- Matrículas ficticias separadas de los 15 alumnos originales.
INSERT INTO matricula (fecha_matricula,estado,calificacion_final,fk_alumno,fk_convocatoria) VALUES
('2026-11-01','Activa',NULL,61,3),
('2026-11-01','Activa',NULL,62,3),
('2026-11-01','Activa',NULL,63,3),
('2026-11-01','Activa',NULL,64,3),
('2026-11-01','Activa',NULL,65,3),
('2026-11-01','Activa',NULL,66,3),
('2026-11-01','Activa',NULL,67,3),
('2026-11-01','Activa',NULL,68,3),
('2026-11-01','Activa',NULL,69,3),
('2026-11-01','Activa',NULL,70,3),
('2026-11-01','Activa',NULL,71,3),
('2026-11-01','Activa',NULL,72,3),
('2026-11-01','Activa',NULL,73,3),
('2026-11-01','Activa',NULL,74,3),
('2026-11-01','Activa',NULL,75,3);


-- Nueve sesiones para la convocatoria 3. El archivo incorpora 28 sesiones en total.
INSERT INTO sesion (fecha,hora_inicio,hora_fin,estado_sesion,fecha_cierre,fk_convocatoria,fk_aula,fk_docente,fk_administrativo_cierre) VALUES
('2027-01-01','09:00:00','13:00:00','Cerrada','2027-01-01 13:05:00',3,NULL,22,34),
('2027-01-02','09:00:00','13:00:00','Cerrada','2027-01-02 13:05:00',3,NULL,22,34),
('2027-01-03','09:00:00','13:00:00','Cerrada','2027-01-03 13:05:00',3,NULL,22,34),
('2027-01-04','09:00:00','13:00:00','Cerrada','2027-01-04 13:05:00',3,NULL,22,34),
('2027-01-05','09:00:00','13:00:00','Cerrada','2027-01-05 13:05:00',3,NULL,22,34),
('2027-01-06','09:00:00','13:00:00','Cerrada','2027-01-06 13:05:00',3,NULL,22,34),
('2027-01-07','09:00:00','13:00:00','Cerrada','2027-01-07 13:05:00',3,NULL,22,34),
('2027-01-08','09:00:00','13:00:00','Cerrada','2027-01-08 13:05:00',3,NULL,22,34),
('2027-01-09','09:00:00','13:00:00','Cerrada','2027-01-09 13:05:00',3,NULL,22,34);


-- Las cinco notas definitivas están incluidas en el INSERT inicial de matrículas.


-- Sesiones adicionales para que cada convocatoria tenga su propio calendario; cada convocatoria dispone de al menos una sesión.
-- Las sesiones de demostración futuras quedan abiertas; las firmas se registran antes del cierre.
INSERT INTO sesion (fecha,hora_inicio,hora_fin,estado_sesion,fecha_cierre,fk_convocatoria,fk_aula,fk_docente,fk_administrativo_cierre) VALUES
('2027-01-12','09:00:00','13:00:00','Abierta',NULL,2,3,6,NULL),
('2027-02-02','09:00:00','13:00:00','Abierta',NULL,4,NULL,23,NULL),
('2027-03-02','09:00:00','13:00:00','Abierta',NULL,5,NULL,24,NULL),
('2027-04-02','09:00:00','13:00:00','Abierta',NULL,6,NULL,25,NULL),
('2027-05-02','09:00:00','13:00:00','Abierta',NULL,7,NULL,26,NULL),
('2027-06-02','09:00:00','13:00:00','Abierta',NULL,8,NULL,27,NULL),
('2027-07-02','09:00:00','13:00:00','Abierta',NULL,9,NULL,28,NULL),
('2027-08-02','09:00:00','13:00:00','Abierta',NULL,10,NULL,29,NULL),
('2027-09-02','09:00:00','13:00:00','Abierta',NULL,11,NULL,30,NULL),
('2027-10-02','09:00:00','13:00:00','Abierta',NULL,12,NULL,31,NULL),
('2027-11-02','09:00:00','13:00:00','Abierta',NULL,13,NULL,32,NULL),
('2027-12-02','09:00:00','13:00:00','Abierta',NULL,14,NULL,33,NULL),
('2027-01-15','09:00:00','13:00:00','Abierta',NULL,15,NULL,22,NULL);
