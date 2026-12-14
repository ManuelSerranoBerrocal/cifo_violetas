USE eduvioleta;

INSERT INTO modulo (nombre, descripcion, fk_convocatoria) VALUES 
('Fundamentos JS', 'Variables y tipos', 1), 
('Funciones y Objetos', 'Closures', 1);

INSERT INTO material (titulo, tipo, archivo_url, fecha_limite, fk_modulo, fk_docente_responsable) VALUES 
('Tema 1: Variables', 'PDF', '/docs/t1.pdf', '2026-11-10', 1, 2), 
('Ejercicio 1', 'Tarea', NULL, '2026-11-12', 1, 2);

INSERT INTO entrega (fecha_entrega, calificacion, comentario, fk_material, fk_alumno, fk_docente_evaluador) VALUES 
('2026-11-09 18:00:00', 9.50, 'Excelente trabajo, Manuel', 1, 7, 2), 
('2026-11-11 19:30:00', 8.75, 'Buen trabajo', 2, 7, 2);

INSERT INTO anuncio (titulo, contenido, es_urgente, fecha_publicacion, fk_usuario_publica) VALUES 
('Inicio curso JS', 'Bienvenidos al curso', FALSE, '2026-11-01 09:00:00', 2);

INSERT INTO incidencia (descripcion, prioridad, estado, fecha, fk_usuario_reporta, fk_aula) VALUES 
('No funciona proyector', 'Alta', 'Cerrada', '2026-11-03 16:30:00', 7, 1);

INSERT INTO mensaje_privado (fk_remitente, fk_destinatario, asunto, contenido, fecha_envio, fecha_lectura, leido) VALUES 
(2, 7, 'Bienvenida', 'Hola Manuel, bienvenido al curso.', '2026-11-01 10:00:00', '2026-11-01 10:05:00', TRUE);

INSERT INTO notificacion (fk_usuario, tipo, titulo, mensaje, leido, fecha_creacion) VALUES 
(7, 'material', 'Nuevo material', 'Tema 1 publicado', FALSE, '2026-11-17 08:00:00');

-- Ampliación ficticia del campus virtual hasta 15 registros por tabla.

INSERT INTO modulo (nombre,descripcion,fk_convocatoria) VALUES
('Módulo demo 01','Contenido de demostración 01',3),
('Módulo demo 02','Contenido de demostración 02',3),
('Módulo demo 03','Contenido de demostración 03',3),
('Módulo demo 04','Contenido de demostración 04',3),
('Módulo demo 05','Contenido de demostración 05',3),
('Módulo demo 06','Contenido de demostración 06',3),
('Módulo demo 07','Contenido de demostración 07',3),
('Módulo demo 08','Contenido de demostración 08',3),
('Módulo demo 09','Contenido de demostración 09',3),
('Módulo demo 10','Contenido de demostración 10',3),
('Módulo demo 11','Contenido de demostración 11',3),
('Módulo demo 12','Contenido de demostración 12',3),
('Módulo demo 13','Contenido de demostración 13',3);


INSERT INTO material (titulo,tipo,archivo_url,fecha_limite,fk_modulo,fk_docente_responsable) VALUES
('Material demo 01','PDF','/demo/material_01.pdf','2027-02-15',3,22),
('Material demo 02','PDF','/demo/material_02.pdf','2027-02-15',4,22),
('Material demo 03','PDF','/demo/material_03.pdf','2027-02-15',5,22),
('Material demo 04','PDF','/demo/material_04.pdf','2027-02-15',6,22),
('Material demo 05','PDF','/demo/material_05.pdf','2027-02-15',7,22),
('Material demo 06','PDF','/demo/material_06.pdf','2027-02-15',8,22),
('Material demo 07','PDF','/demo/material_07.pdf','2027-02-15',9,22),
('Material demo 08','PDF','/demo/material_08.pdf','2027-02-15',10,22),
('Material demo 09','PDF','/demo/material_09.pdf','2027-02-15',11,22),
('Material demo 10','PDF','/demo/material_10.pdf','2027-02-15',12,22),
('Material demo 11','PDF','/demo/material_11.pdf','2027-02-15',13,22),
('Material demo 12','PDF','/demo/material_12.pdf','2027-02-15',14,22),
('Material demo 13','PDF','/demo/material_13.pdf','2027-02-15',15,22);


INSERT INTO entrega (fecha_entrega,calificacion,comentario,fk_material,fk_alumno,fk_docente_evaluador) VALUES
('2027-02-02 12:00:00',6.5,'Entrega ficticia de demostración',3,61,22),
('2027-02-03 12:00:00',7.0,'Entrega ficticia de demostración',4,62,22),
('2027-02-04 12:00:00',7.5,'Entrega ficticia de demostración',5,63,22),
('2027-02-05 12:00:00',8.0,'Entrega ficticia de demostración',6,64,22),
('2027-02-06 12:00:00',6.0,'Entrega ficticia de demostración',7,65,22),
('2027-02-07 12:00:00',6.5,'Entrega ficticia de demostración',8,66,22),
('2027-02-08 12:00:00',7.0,'Entrega ficticia de demostración',9,67,22),
('2027-02-09 12:00:00',7.5,'Entrega ficticia de demostración',10,68,22),
('2027-02-10 12:00:00',8.0,'Entrega ficticia de demostración',11,69,22),
('2027-02-11 12:00:00',6.0,'Entrega ficticia de demostración',12,70,22),
('2027-02-12 12:00:00',6.5,'Entrega ficticia de demostración',13,71,22),
('2027-02-13 12:00:00',7.0,'Entrega ficticia de demostración',14,72,22),
('2027-02-14 12:00:00',7.5,'Entrega ficticia de demostración',15,73,22);


INSERT INTO anuncio (titulo,contenido,es_urgente,fecha_publicacion,fk_usuario_publica) VALUES
('Anuncio demo 01','Contenido de demostración, sin comunicación real.',FALSE,'2027-01-02 08:00:00',22),
('Anuncio demo 02','Contenido de demostración, sin comunicación real.',FALSE,'2027-01-03 08:00:00',22),
('Anuncio demo 03','Contenido de demostración, sin comunicación real.',FALSE,'2027-01-04 08:00:00',22),
('Anuncio demo 04','Contenido de demostración, sin comunicación real.',FALSE,'2027-01-05 08:00:00',22),
('Anuncio demo 05','Contenido de demostración, sin comunicación real.',FALSE,'2027-01-06 08:00:00',22),
('Anuncio demo 06','Contenido de demostración, sin comunicación real.',FALSE,'2027-01-07 08:00:00',22),
('Anuncio demo 07','Contenido de demostración, sin comunicación real.',FALSE,'2027-01-08 08:00:00',22),
('Anuncio demo 08','Contenido de demostración, sin comunicación real.',FALSE,'2027-01-09 08:00:00',22),
('Anuncio demo 09','Contenido de demostración, sin comunicación real.',FALSE,'2027-01-10 08:00:00',22),
('Anuncio demo 10','Contenido de demostración, sin comunicación real.',FALSE,'2027-01-11 08:00:00',22),
('Anuncio demo 11','Contenido de demostración, sin comunicación real.',FALSE,'2027-01-12 08:00:00',22),
('Anuncio demo 12','Contenido de demostración, sin comunicación real.',FALSE,'2027-01-13 08:00:00',22),
('Anuncio demo 13','Contenido de demostración, sin comunicación real.',FALSE,'2027-01-14 08:00:00',22),
('Anuncio demo 14','Contenido de demostración, sin comunicación real.',FALSE,'2027-01-15 08:00:00',22);


INSERT INTO incidencia (descripcion,prioridad,estado,fecha,fk_usuario_reporta,fk_aula) VALUES
('Incidencia ficticia de prueba 01','Media','Abierta','2027-01-02 10:00:00',22,1),
('Incidencia ficticia de prueba 02','Media','Abierta','2027-01-03 10:00:00',22,1),
('Incidencia ficticia de prueba 03','Media','Abierta','2027-01-04 10:00:00',22,1),
('Incidencia ficticia de prueba 04','Media','Abierta','2027-01-05 10:00:00',22,1),
('Incidencia ficticia de prueba 05','Media','Abierta','2027-01-06 10:00:00',22,1),
('Incidencia ficticia de prueba 06','Media','Abierta','2027-01-07 10:00:00',22,1),
('Incidencia ficticia de prueba 07','Media','Abierta','2027-01-08 10:00:00',22,1),
('Incidencia ficticia de prueba 08','Media','Abierta','2027-01-09 10:00:00',22,1),
('Incidencia ficticia de prueba 09','Media','Abierta','2027-01-10 10:00:00',22,1),
('Incidencia ficticia de prueba 10','Media','Abierta','2027-01-11 10:00:00',22,1),
('Incidencia ficticia de prueba 11','Media','Abierta','2027-01-12 10:00:00',22,1),
('Incidencia ficticia de prueba 12','Media','Abierta','2027-01-13 10:00:00',22,1),
('Incidencia ficticia de prueba 13','Media','Abierta','2027-01-14 10:00:00',22,1),
('Incidencia ficticia de prueba 14','Media','Abierta','2027-01-15 10:00:00',22,1);


INSERT INTO mensaje_privado (fk_remitente,fk_destinatario,asunto,contenido,fecha_envio,leido) VALUES
(22,61,'Mensaje demo 01','Mensaje ficticio para validar mensajería.','2027-01-15 10:00:00',FALSE),
(22,62,'Mensaje demo 02','Mensaje ficticio para validar mensajería.','2027-01-15 10:00:00',FALSE),
(22,63,'Mensaje demo 03','Mensaje ficticio para validar mensajería.','2027-01-15 10:00:00',FALSE),
(22,64,'Mensaje demo 04','Mensaje ficticio para validar mensajería.','2027-01-15 10:00:00',FALSE),
(22,65,'Mensaje demo 05','Mensaje ficticio para validar mensajería.','2027-01-15 10:00:00',FALSE),
(22,66,'Mensaje demo 06','Mensaje ficticio para validar mensajería.','2027-01-15 10:00:00',FALSE),
(22,67,'Mensaje demo 07','Mensaje ficticio para validar mensajería.','2027-01-15 10:00:00',FALSE),
(22,68,'Mensaje demo 08','Mensaje ficticio para validar mensajería.','2027-01-15 10:00:00',FALSE),
(22,69,'Mensaje demo 09','Mensaje ficticio para validar mensajería.','2027-01-15 10:00:00',FALSE),
(22,70,'Mensaje demo 10','Mensaje ficticio para validar mensajería.','2027-01-15 10:00:00',FALSE),
(22,71,'Mensaje demo 11','Mensaje ficticio para validar mensajería.','2027-01-15 10:00:00',FALSE),
(22,72,'Mensaje demo 12','Mensaje ficticio para validar mensajería.','2027-01-15 10:00:00',FALSE),
(22,73,'Mensaje demo 13','Mensaje ficticio para validar mensajería.','2027-01-15 10:00:00',FALSE),
(22,74,'Mensaje demo 14','Mensaje ficticio para validar mensajería.','2027-01-15 10:00:00',FALSE);


INSERT INTO notificacion (fk_usuario,tipo,titulo,mensaje,leido,fecha_creacion) VALUES
(61,'sistema','Notificación demo 01','Notificación ficticia para validar el sistema.',FALSE,'2027-01-15 10:00:00'),
(62,'sistema','Notificación demo 02','Notificación ficticia para validar el sistema.',FALSE,'2027-01-15 10:00:00'),
(63,'sistema','Notificación demo 03','Notificación ficticia para validar el sistema.',FALSE,'2027-01-15 10:00:00'),
(64,'sistema','Notificación demo 04','Notificación ficticia para validar el sistema.',FALSE,'2027-01-15 10:00:00'),
(65,'sistema','Notificación demo 05','Notificación ficticia para validar el sistema.',FALSE,'2027-01-15 10:00:00'),
(66,'sistema','Notificación demo 06','Notificación ficticia para validar el sistema.',FALSE,'2027-01-15 10:00:00'),
(67,'sistema','Notificación demo 07','Notificación ficticia para validar el sistema.',FALSE,'2027-01-15 10:00:00'),
(68,'sistema','Notificación demo 08','Notificación ficticia para validar el sistema.',FALSE,'2027-01-15 10:00:00'),
(69,'sistema','Notificación demo 09','Notificación ficticia para validar el sistema.',FALSE,'2027-01-15 10:00:00'),
(70,'sistema','Notificación demo 10','Notificación ficticia para validar el sistema.',FALSE,'2027-01-15 10:00:00'),
(71,'sistema','Notificación demo 11','Notificación ficticia para validar el sistema.',FALSE,'2027-01-15 10:00:00'),
(72,'sistema','Notificación demo 12','Notificación ficticia para validar el sistema.',FALSE,'2027-01-15 10:00:00'),
(73,'sistema','Notificación demo 13','Notificación ficticia para validar el sistema.',FALSE,'2027-01-15 10:00:00'),
(74,'sistema','Notificación demo 14','Notificación ficticia para validar el sistema.',FALSE,'2027-01-15 10:00:00');


-- Módulos propios para las convocatorias restantes (una convocatoria no comparte módulos).
INSERT INTO modulo (nombre,descripcion,fk_convocatoria) VALUES
('Módulo convocatoria 02','Contenido específico de la convocatoria 02',2),
('Módulo convocatoria 04','Contenido específico de la convocatoria 04',4),
('Módulo convocatoria 05','Contenido específico de la convocatoria 05',5),
('Módulo convocatoria 06','Contenido específico de la convocatoria 06',6),
('Módulo convocatoria 07','Contenido específico de la convocatoria 07',7),
('Módulo convocatoria 08','Contenido específico de la convocatoria 08',8),
('Módulo convocatoria 09','Contenido específico de la convocatoria 09',9),
('Módulo convocatoria 10','Contenido específico de la convocatoria 10',10),
('Módulo convocatoria 11','Contenido específico de la convocatoria 11',11),
('Módulo convocatoria 12','Contenido específico de la convocatoria 12',12),
('Módulo convocatoria 13','Contenido específico de la convocatoria 13',13),
('Módulo convocatoria 14','Contenido específico de la convocatoria 14',14),
('Módulo convocatoria 15','Contenido específico de la convocatoria 15',15);

-- Cada módulo añadido tiene su propio material y docente responsable.
INSERT INTO material (titulo,tipo,archivo_url,fecha_limite,fk_modulo,fk_docente_responsable) VALUES
('Material convocatoria 02','PDF','/demo/convocatoria_02.pdf','2027-02-15',16,6),
('Material convocatoria 04','PDF','/demo/convocatoria_04.pdf','2027-03-15',17,23),
('Material convocatoria 05','PDF','/demo/convocatoria_05.pdf','2027-04-15',18,24),
('Material convocatoria 06','PDF','/demo/convocatoria_06.pdf','2027-05-15',19,25),
('Material convocatoria 07','PDF','/demo/convocatoria_07.pdf','2027-06-15',20,26),
('Material convocatoria 08','PDF','/demo/convocatoria_08.pdf','2027-07-15',21,27),
('Material convocatoria 09','PDF','/demo/convocatoria_09.pdf','2027-08-15',22,28),
('Material convocatoria 10','PDF','/demo/convocatoria_10.pdf','2027-09-15',23,29),
('Material convocatoria 11','PDF','/demo/convocatoria_11.pdf','2027-10-15',24,30),
('Material convocatoria 12','PDF','/demo/convocatoria_12.pdf','2027-11-15',25,31),
('Material convocatoria 13','PDF','/demo/convocatoria_13.pdf','2027-12-15',26,32),
('Material convocatoria 14','PDF','/demo/convocatoria_14.pdf','2028-01-15',27,33),
('Material convocatoria 15','PDF','/demo/convocatoria_15.pdf','2027-02-15',28,22);
