USE eduvioleta;

-- 8.7) USUARIOS: PROFESORA RITA, DIRECTORES, ADMIN Y COMPAÑEROS
-- NOTA: valor de demostración no autenticable. No es un hash bcrypt válido.
-- En producción, FastAPI debe generar y verificar hashes reales (bcrypt o Argon2).
SET @pwd = 'NO_LOGIN_DEMO_HASH';

INSERT INTO usuario (dni, email, nombre, apellidos, telefono, calle, numero, piso, cp, fecha_alta, estado, fk_municipio, tipo_usuario, password_hash, requiere_cambio_password) VALUES 
('12345678A', 'director@eduvioleta.cat', 'Carlos', 'Martínez López', '600111001', 'Passeig de Gràcia', '50', '3º', '08007', '2018-01-15', 'Activo', 8019, 'director', @pwd, FALSE),
('R1234567T', 'rita.delatorre@eduvioleta.cat', 'Rita', 'De la Torre', '600999001', 'Carrer de la Violeta', '1', '1º', '08015', '2015-09-01', 'Activo', 8019, 'docente', @pwd, FALSE),
('A1234567B', 'laura.secretaria@eduvioleta.cat', 'Laura', 'Fernández Pérez', '600222001', 'Calle Aragón', '200', '1º', '08011', '2020-05-10', 'Activo', 8019, 'administrativo', @pwd, FALSE),
('A2345678C', 'pedro.scp@eduvioleta.cat', 'Pedro', 'Sánchez Gómez', '600222002', 'Calle Valencia', '150', '4º', '08011', '2020-06-15', 'Activo', 8019, 'administrativo', @pwd, FALSE),
('D1234567D', 'javier.web@eduvioleta.cat', 'Javier', 'Moreno Castro', '600333003', 'Calle Aribau', '180', '2º', '08036', '2020-02-01', 'Activo', 8279, 'docente', @pwd, FALSE),
('D2345678E', 'isabel.energia@eduvioleta.cat', 'Isabel', 'Romero Vargas', '600333004', 'Calle Muntaner', '90', '1º', '08011', '2021-03-15', 'Activo', 8187, 'docente', @pwd, FALSE);

INSERT INTO staff (id_usuario, fecha_ingreso_centro, tipo_contrato, horas_semanales, fk_departamento, fk_cargo) VALUES 
(1, '2018-01-15', 'Indefinido', 40, 1, 1), 
(2, '2015-09-01', 'Indefinido', 20, 3, 3),
(3, '2020-05-10', 'Indefinido', 35, 1, 4), 
(4, '2020-06-15', 'Indefinido', 35, 4, 4),
(5, '2020-02-01', 'Indefinido', 20, 3, 3), 
(6, '2021-03-15', 'Indefinido', 30, 3, 3);

INSERT INTO director (id_usuario, cargo_directivo, despacho_principal) VALUES 
(1, 'Director General', 'I-13');

INSERT INTO docente (id_usuario, especialidad_docente, anos_experiencia) VALUES 
(2, 'Bases de Datos Relacionales y SQL', 15), 
(5, 'Desarrollo Web Full Stack', 6), 
(6, 'Eficiencia Energética', 10);

INSERT INTO administrativo (id_usuario, cargo_administrativo, despacho) VALUES 
(3, 'Secretaria Académica', 'S-40'), 
(4, 'Cap de Servei SCP', 'S-32');

-- ALUMNOS (Tú y tus compañeros)
INSERT INTO usuario (dni, email, nombre, apellidos, telefono, calle, numero, piso, cp, fecha_alta, estado, fk_municipio, tipo_usuario, password_hash, requiere_cambio_password) VALUES 
('42345678A', 'manuel.serrano@eduvioleta.cat', 'Manuel', 'Serrano Berrocal', '600444001', 'Calle Consell de Cent', '100', '1º', '08015', '2026-10-01', 'Activo', 8019, 'alumno', @pwd, TRUE),
('42345679B', 'lucia.gomez@eduvioleta.cat', 'Lucía', 'Gómez Herrera', '600444002', 'Calle Aragó', '200', '2º', '08011', '2026-10-01', 'Activo', 8019, 'alumno', @pwd, TRUE),
('42345680C', 'pablo.ruiz@eduvioleta.cat', 'Pablo', 'Ruiz Navarro', '600444003', 'Calle Valencia', '50', '3º', '08015', '2026-10-01', 'Activo', 8101, 'alumno', @pwd, TRUE),
('42345681D', 'sofia.martin@eduvioleta.cat', 'Sofía', 'Martín Castro', '600444004', 'Calle Mallorca', '150', '1º', '08013', '2026-10-01', 'Activo', 8279, 'alumno', @pwd, TRUE),
('42345682E', 'diego.lopez@eduvioleta.cat', 'Diego', 'López Fernández', '600444005', 'Calle Girona', '80', '4º', '08009', '2026-10-01', 'Activo', 8187, 'alumno', @pwd, TRUE),
('42345683F', 'maria.sanchez@eduvioleta.cat', 'María', 'Sánchez Pérez', '600444006', 'Calle Rosselló', '120', '2º', '08008', '2026-10-01', 'Activo', 8019, 'alumno', @pwd, TRUE),
('42345684G', 'alejandro.torres@eduvioleta.cat', 'Alejandro', 'Torres Díaz', '600444007', 'Calle Provenza', '300', '5º', '08037', '2026-10-01', 'Activo', 8245, 'alumno', @pwd, TRUE),
('42345685H', 'carmen.vargas@eduvioleta.cat', 'Carmen', 'Vargas Ruiz', '600444008', 'Calle Balmes', '250', '3º', '08006', '2026-10-01', 'Activo', 8096, 'alumno', @pwd, TRUE),
('42345686I', 'javier.moreno@eduvioleta.cat', 'Javier', 'Moreno Silva', '600444009', 'Calle Aribau', '90', '1º', '08036', '2026-10-01', 'Activo', 8169, 'alumno', @pwd, TRUE),
('42345687J', 'ana.jimenez@eduvioleta.cat', 'Ana', 'Jiménez Ortega', '600444010', 'Calle Muntaner', '200', '2º', '08011', '2026-10-01', 'Activo', 8266, 'alumno', @pwd, TRUE),
('42345688K', 'luis.romero@eduvioleta.cat', 'Luis', 'Romero Castro', '600444011', 'Calle Entença', '50', '4º', '08015', '2026-10-01', 'Activo', 8121, 'alumno', @pwd, TRUE),
('42345689L', 'elena.diaz@eduvioleta.cat', 'Elena', 'Díaz Vargas', '600444012', 'Calle Tamarit', '100', '1º', '08015', '2026-10-01', 'Activo', 8102, 'alumno', @pwd, TRUE),
('42345690M', 'carlos.fernandez@eduvioleta.cat', 'Carlos', 'Fernández Torres', '600444013', 'Calle Viladomat', '150', '3º', '08015', '2026-10-01', 'Activo', 8124, 'alumno', @pwd, TRUE),
('42345691N', 'laura.gomez@eduvioleta.cat', 'Laura', 'Gómez Martín', '600444014', 'Calle Floridablanca', '80', '2º', '08011', '2026-10-01', 'Activo', 8073, 'alumno', @pwd, TRUE),
('42345692O', 'pedro.sanchez@eduvioleta.cat', 'Pedro', 'Sánchez López', '600444015', 'Calle Urgell', '200', '5º', '08011', '2026-10-01', 'Activo', 8184, 'alumno', @pwd, TRUE);

-- ALUMNOS (COMPAÑWEROS DE CLASE)
-- NOTA: Los IDs 7-21 fueron asignados automáticamente por AUTO_INCREMENT en usuario
INSERT INTO alumno (id_usuario, fecha_nacimiento, nivel_estudios_previos, situacion_laboral, empresa_trabajo, estado_academico) VALUES 
(7, '1990-05-15', 'Bachillerato', 'Desempleado', NULL, 'Regular'),
(8, '1985-08-20', 'Grado Universitario', 'Trabajador', 'Tech Solutions SL', 'Regular'),
(9, '1992-03-10', 'FP Superior', 'Desempleado', NULL, 'Regular'),
(10, '1988-11-25', 'Bachillerato', 'Trabajador', 'Digital Marketing SA', 'Regular'),
(11, '1995-07-05', 'FP Medio', 'Desempleado', NULL, 'Regular'),
(12, '1991-02-14', 'Grado Universitario', 'Trabajador', 'EcoEnergy SL', 'Regular'),
(13, '1987-09-30', 'Bachillerato', 'Desempleado', NULL, 'Regular'),
(14, '1993-12-18', 'FP Superior', 'Trabajador', 'Social Care SL', 'Regular'),
(15, '1989-04-22', 'Grado Universitario', 'Desempleado', NULL, 'Regular'),
(16, '1994-06-08', 'Bachillerato', 'Trabajador', 'Admin Services SA', 'Regular'),
(17, '1990-10-12', 'FP Medio', 'Desempleado', NULL, 'Regular'),
(18, '1986-01-28', 'Bachillerato', 'Trabajador', 'WebDev SL', 'Regular'),
(19, '1992-08-15', 'FP Superior', 'Desempleado', NULL, 'Regular'),
(20, '1988-05-03', 'Grado Universitario', 'Trabajador', 'Linux Systems SA', 'Regular'),
(21, '1995-11-20', 'Bachillerato', 'Desempleado', NULL, 'Regular');


-- REGISTROS ADICIONALES DE DEMOSTRACIÓN. No representan personas reales.
-- Se conservan íntegros los 21 usuarios originales (Rita y los 15 alumnos incluidos).
-- Los correos usan el dominio reservado .invalid y los DNI son ficticios.

INSERT INTO usuario (dni,email,nombre,apellidos,cp,fecha_alta,estado,fk_municipio,tipo_usuario,password_hash,requiere_cambio_password) VALUES
('XDOC0001Z','docente.demo01@eduvioleta.invalid','DocenteDemo01','Registro Prueba','08015','2026-11-01','Activo',8019,'docente','NO_LOGIN_DEMO_HASH',TRUE),
('XDOC0002Z','docente.demo02@eduvioleta.invalid','DocenteDemo02','Registro Prueba','08015','2026-11-01','Activo',8019,'docente','NO_LOGIN_DEMO_HASH',TRUE),
('XDOC0003Z','docente.demo03@eduvioleta.invalid','DocenteDemo03','Registro Prueba','08015','2026-11-01','Activo',8019,'docente','NO_LOGIN_DEMO_HASH',TRUE),
('XDOC0004Z','docente.demo04@eduvioleta.invalid','DocenteDemo04','Registro Prueba','08015','2026-11-01','Activo',8019,'docente','NO_LOGIN_DEMO_HASH',TRUE),
('XDOC0005Z','docente.demo05@eduvioleta.invalid','DocenteDemo05','Registro Prueba','08015','2026-11-01','Activo',8019,'docente','NO_LOGIN_DEMO_HASH',TRUE),
('XDOC0006Z','docente.demo06@eduvioleta.invalid','DocenteDemo06','Registro Prueba','08015','2026-11-01','Activo',8019,'docente','NO_LOGIN_DEMO_HASH',TRUE),
('XDOC0007Z','docente.demo07@eduvioleta.invalid','DocenteDemo07','Registro Prueba','08015','2026-11-01','Activo',8019,'docente','NO_LOGIN_DEMO_HASH',TRUE),
('XDOC0008Z','docente.demo08@eduvioleta.invalid','DocenteDemo08','Registro Prueba','08015','2026-11-01','Activo',8019,'docente','NO_LOGIN_DEMO_HASH',TRUE),
('XDOC0009Z','docente.demo09@eduvioleta.invalid','DocenteDemo09','Registro Prueba','08015','2026-11-01','Activo',8019,'docente','NO_LOGIN_DEMO_HASH',TRUE),
('XDOC0010Z','docente.demo10@eduvioleta.invalid','DocenteDemo10','Registro Prueba','08015','2026-11-01','Activo',8019,'docente','NO_LOGIN_DEMO_HASH',TRUE),
('XDOC0011Z','docente.demo11@eduvioleta.invalid','DocenteDemo11','Registro Prueba','08015','2026-11-01','Activo',8019,'docente','NO_LOGIN_DEMO_HASH',TRUE),
('XDOC0012Z','docente.demo12@eduvioleta.invalid','DocenteDemo12','Registro Prueba','08015','2026-11-01','Activo',8019,'docente','NO_LOGIN_DEMO_HASH',TRUE),
('XADM0001Z','admin.demo01@eduvioleta.invalid','AdminDemo01','Registro Prueba','08015','2026-11-01','Activo',8019,'administrativo','NO_LOGIN_DEMO_HASH',TRUE),
('XADM0002Z','admin.demo02@eduvioleta.invalid','AdminDemo02','Registro Prueba','08015','2026-11-01','Activo',8019,'administrativo','NO_LOGIN_DEMO_HASH',TRUE),
('XADM0003Z','admin.demo03@eduvioleta.invalid','AdminDemo03','Registro Prueba','08015','2026-11-01','Activo',8019,'administrativo','NO_LOGIN_DEMO_HASH',TRUE),
('XADM0004Z','admin.demo04@eduvioleta.invalid','AdminDemo04','Registro Prueba','08015','2026-11-01','Activo',8019,'administrativo','NO_LOGIN_DEMO_HASH',TRUE),
('XADM0005Z','admin.demo05@eduvioleta.invalid','AdminDemo05','Registro Prueba','08015','2026-11-01','Activo',8019,'administrativo','NO_LOGIN_DEMO_HASH',TRUE),
('XADM0006Z','admin.demo06@eduvioleta.invalid','AdminDemo06','Registro Prueba','08015','2026-11-01','Activo',8019,'administrativo','NO_LOGIN_DEMO_HASH',TRUE),
('XADM0007Z','admin.demo07@eduvioleta.invalid','AdminDemo07','Registro Prueba','08015','2026-11-01','Activo',8019,'administrativo','NO_LOGIN_DEMO_HASH',TRUE),
('XADM0008Z','admin.demo08@eduvioleta.invalid','AdminDemo08','Registro Prueba','08015','2026-11-01','Activo',8019,'administrativo','NO_LOGIN_DEMO_HASH',TRUE),
('XADM0009Z','admin.demo09@eduvioleta.invalid','AdminDemo09','Registro Prueba','08015','2026-11-01','Activo',8019,'administrativo','NO_LOGIN_DEMO_HASH',TRUE),
('XADM0010Z','admin.demo10@eduvioleta.invalid','AdminDemo10','Registro Prueba','08015','2026-11-01','Activo',8019,'administrativo','NO_LOGIN_DEMO_HASH',TRUE),
('XADM0011Z','admin.demo11@eduvioleta.invalid','AdminDemo11','Registro Prueba','08015','2026-11-01','Activo',8019,'administrativo','NO_LOGIN_DEMO_HASH',TRUE),
('XADM0012Z','admin.demo12@eduvioleta.invalid','AdminDemo12','Registro Prueba','08015','2026-11-01','Activo',8019,'administrativo','NO_LOGIN_DEMO_HASH',TRUE),
('XADM0013Z','admin.demo13@eduvioleta.invalid','AdminDemo13','Registro Prueba','08015','2026-11-01','Activo',8019,'administrativo','NO_LOGIN_DEMO_HASH',TRUE),
('XDIR0001Z','director.demo01@eduvioleta.invalid','DirectorDemo01','Registro Prueba','08015','2026-11-01','Activo',8019,'director','NO_LOGIN_DEMO_HASH',TRUE),
('XDIR0002Z','director.demo02@eduvioleta.invalid','DirectorDemo02','Registro Prueba','08015','2026-11-01','Activo',8019,'director','NO_LOGIN_DEMO_HASH',TRUE),
('XDIR0003Z','director.demo03@eduvioleta.invalid','DirectorDemo03','Registro Prueba','08015','2026-11-01','Activo',8019,'director','NO_LOGIN_DEMO_HASH',TRUE),
('XDIR0004Z','director.demo04@eduvioleta.invalid','DirectorDemo04','Registro Prueba','08015','2026-11-01','Activo',8019,'director','NO_LOGIN_DEMO_HASH',TRUE),
('XDIR0005Z','director.demo05@eduvioleta.invalid','DirectorDemo05','Registro Prueba','08015','2026-11-01','Activo',8019,'director','NO_LOGIN_DEMO_HASH',TRUE),
('XDIR0006Z','director.demo06@eduvioleta.invalid','DirectorDemo06','Registro Prueba','08015','2026-11-01','Activo',8019,'director','NO_LOGIN_DEMO_HASH',TRUE),
('XDIR0007Z','director.demo07@eduvioleta.invalid','DirectorDemo07','Registro Prueba','08015','2026-11-01','Activo',8019,'director','NO_LOGIN_DEMO_HASH',TRUE),
('XDIR0008Z','director.demo08@eduvioleta.invalid','DirectorDemo08','Registro Prueba','08015','2026-11-01','Activo',8019,'director','NO_LOGIN_DEMO_HASH',TRUE),
('XDIR0009Z','director.demo09@eduvioleta.invalid','DirectorDemo09','Registro Prueba','08015','2026-11-01','Activo',8019,'director','NO_LOGIN_DEMO_HASH',TRUE),
('XDIR0010Z','director.demo10@eduvioleta.invalid','DirectorDemo10','Registro Prueba','08015','2026-11-01','Activo',8019,'director','NO_LOGIN_DEMO_HASH',TRUE),
('XDIR0011Z','director.demo11@eduvioleta.invalid','DirectorDemo11','Registro Prueba','08015','2026-11-01','Activo',8019,'director','NO_LOGIN_DEMO_HASH',TRUE),
('XDIR0012Z','director.demo12@eduvioleta.invalid','DirectorDemo12','Registro Prueba','08015','2026-11-01','Activo',8019,'director','NO_LOGIN_DEMO_HASH',TRUE),
('XDIR0013Z','director.demo13@eduvioleta.invalid','DirectorDemo13','Registro Prueba','08015','2026-11-01','Activo',8019,'director','NO_LOGIN_DEMO_HASH',TRUE),
('XDIR0014Z','director.demo14@eduvioleta.invalid','DirectorDemo14','Registro Prueba','08015','2026-11-01','Activo',8019,'director','NO_LOGIN_DEMO_HASH',TRUE),
('XALU0001Z','alumno.demo01@eduvioleta.invalid','AlumnoDemo01','Registro Prueba','08015','2026-11-01','Activo',8019,'alumno','NO_LOGIN_DEMO_HASH',TRUE),
('XALU0002Z','alumno.demo02@eduvioleta.invalid','AlumnoDemo02','Registro Prueba','08015','2026-11-01','Activo',8019,'alumno','NO_LOGIN_DEMO_HASH',TRUE),
('XALU0003Z','alumno.demo03@eduvioleta.invalid','AlumnoDemo03','Registro Prueba','08015','2026-11-01','Activo',8019,'alumno','NO_LOGIN_DEMO_HASH',TRUE),
('XALU0004Z','alumno.demo04@eduvioleta.invalid','AlumnoDemo04','Registro Prueba','08015','2026-11-01','Activo',8019,'alumno','NO_LOGIN_DEMO_HASH',TRUE),
('XALU0005Z','alumno.demo05@eduvioleta.invalid','AlumnoDemo05','Registro Prueba','08015','2026-11-01','Activo',8019,'alumno','NO_LOGIN_DEMO_HASH',TRUE),
('XALU0006Z','alumno.demo06@eduvioleta.invalid','AlumnoDemo06','Registro Prueba','08015','2026-11-01','Activo',8019,'alumno','NO_LOGIN_DEMO_HASH',TRUE),
('XALU0007Z','alumno.demo07@eduvioleta.invalid','AlumnoDemo07','Registro Prueba','08015','2026-11-01','Activo',8019,'alumno','NO_LOGIN_DEMO_HASH',TRUE),
('XALU0008Z','alumno.demo08@eduvioleta.invalid','AlumnoDemo08','Registro Prueba','08015','2026-11-01','Activo',8019,'alumno','NO_LOGIN_DEMO_HASH',TRUE),
('XALU0009Z','alumno.demo09@eduvioleta.invalid','AlumnoDemo09','Registro Prueba','08015','2026-11-01','Activo',8019,'alumno','NO_LOGIN_DEMO_HASH',TRUE),
('XALU0010Z','alumno.demo10@eduvioleta.invalid','AlumnoDemo10','Registro Prueba','08015','2026-11-01','Activo',8019,'alumno','NO_LOGIN_DEMO_HASH',TRUE),
('XALU0011Z','alumno.demo11@eduvioleta.invalid','AlumnoDemo11','Registro Prueba','08015','2026-11-01','Activo',8019,'alumno','NO_LOGIN_DEMO_HASH',TRUE),
('XALU0012Z','alumno.demo12@eduvioleta.invalid','AlumnoDemo12','Registro Prueba','08015','2026-11-01','Activo',8019,'alumno','NO_LOGIN_DEMO_HASH',TRUE),
('XALU0013Z','alumno.demo13@eduvioleta.invalid','AlumnoDemo13','Registro Prueba','08015','2026-11-01','Activo',8019,'alumno','NO_LOGIN_DEMO_HASH',TRUE),
('XALU0014Z','alumno.demo14@eduvioleta.invalid','AlumnoDemo14','Registro Prueba','08015','2026-11-01','Activo',8019,'alumno','NO_LOGIN_DEMO_HASH',TRUE),
('XALU0015Z','alumno.demo15@eduvioleta.invalid','AlumnoDemo15','Registro Prueba','08015','2026-11-01','Activo',8019,'alumno','NO_LOGIN_DEMO_HASH',TRUE);


INSERT INTO staff (id_usuario,fecha_ingreso_centro,tipo_contrato,horas_semanales,fk_departamento,fk_cargo) VALUES

(22,'2026-11-01','Demostración',20,3,3),
(23,'2026-11-01','Demostración',20,3,3),
(24,'2026-11-01','Demostración',20,3,3),
(25,'2026-11-01','Demostración',20,3,3),
(26,'2026-11-01','Demostración',20,3,3),
(27,'2026-11-01','Demostración',20,3,3),
(28,'2026-11-01','Demostración',20,3,3),
(29,'2026-11-01','Demostración',20,3,3),
(30,'2026-11-01','Demostración',20,3,3),
(31,'2026-11-01','Demostración',20,3,3),
(32,'2026-11-01','Demostración',20,3,3),
(33,'2026-11-01','Demostración',20,3,3),
(34,'2026-11-01','Demostración',20,1,4),
(35,'2026-11-01','Demostración',20,1,4),
(36,'2026-11-01','Demostración',20,1,4),
(37,'2026-11-01','Demostración',20,1,4),
(38,'2026-11-01','Demostración',20,1,4),
(39,'2026-11-01','Demostración',20,1,4),
(40,'2026-11-01','Demostración',20,1,4),
(41,'2026-11-01','Demostración',20,1,4),
(42,'2026-11-01','Demostración',20,1,4),
(43,'2026-11-01','Demostración',20,1,4),
(44,'2026-11-01','Demostración',20,1,4),
(45,'2026-11-01','Demostración',20,1,4),
(46,'2026-11-01','Demostración',20,1,4),
(47,'2026-11-01','Demostración',20,1,1),
(48,'2026-11-01','Demostración',20,1,1),
(49,'2026-11-01','Demostración',20,1,1),
(50,'2026-11-01','Demostración',20,1,1),
(51,'2026-11-01','Demostración',20,1,1),
(52,'2026-11-01','Demostración',20,1,1),
(53,'2026-11-01','Demostración',20,1,1),
(54,'2026-11-01','Demostración',20,1,1),
(55,'2026-11-01','Demostración',20,1,1),
(56,'2026-11-01','Demostración',20,1,1),
(57,'2026-11-01','Demostración',20,1,1),
(58,'2026-11-01','Demostración',20,1,1),
(59,'2026-11-01','Demostración',20,1,1),
(60,'2026-11-01','Demostración',20,1,1);


INSERT INTO docente (id_usuario,especialidad_docente,anos_experiencia) VALUES
(22,'Docencia de demostración',1),
(23,'Docencia de demostración',1),
(24,'Docencia de demostración',1),
(25,'Docencia de demostración',1),
(26,'Docencia de demostración',1),
(27,'Docencia de demostración',1),
(28,'Docencia de demostración',1),
(29,'Docencia de demostración',1),
(30,'Docencia de demostración',1),
(31,'Docencia de demostración',1),
(32,'Docencia de demostración',1),
(33,'Docencia de demostración',1);


INSERT INTO administrativo (id_usuario,cargo_administrativo,despacho) VALUES
(34,'Administrativo de demostración','D-34'),
(35,'Administrativo de demostración','D-35'),
(36,'Administrativo de demostración','D-36'),
(37,'Administrativo de demostración','D-37'),
(38,'Administrativo de demostración','D-38'),
(39,'Administrativo de demostración','D-39'),
(40,'Administrativo de demostración','D-40'),
(41,'Administrativo de demostración','D-41'),
(42,'Administrativo de demostración','D-42'),
(43,'Administrativo de demostración','D-43'),
(44,'Administrativo de demostración','D-44'),
(45,'Administrativo de demostración','D-45'),
(46,'Administrativo de demostración','D-46');


INSERT INTO director (id_usuario,cargo_directivo,despacho_principal) VALUES
(47,'Director de demostración','DP-47'),
(48,'Director de demostración','DP-48'),
(49,'Director de demostración','DP-49'),
(50,'Director de demostración','DP-50'),
(51,'Director de demostración','DP-51'),
(52,'Director de demostración','DP-52'),
(53,'Director de demostración','DP-53'),
(54,'Director de demostración','DP-54'),
(55,'Director de demostración','DP-55'),
(56,'Director de demostración','DP-56'),
(57,'Director de demostración','DP-57'),
(58,'Director de demostración','DP-58'),
(59,'Director de demostración','DP-59'),
(60,'Director de demostración','DP-60');


INSERT INTO alumno (id_usuario,fecha_nacimiento,nivel_estudios_previos,situacion_laboral,empresa_trabajo,estado_academico) VALUES

(61,'1995-01-01','Registro de demostración','Desempleado',NULL,'Regular'),
(62,'1995-01-02','Registro de demostración','Desempleado',NULL,'Regular'),
(63,'1995-01-03','Registro de demostración','Desempleado',NULL,'Regular'),
(64,'1995-01-04','Registro de demostración','Desempleado',NULL,'Regular'),
(65,'1995-01-05','Registro de demostración','Desempleado',NULL,'Regular'),
(66,'1995-01-06','Registro de demostración','Desempleado',NULL,'Regular'),
(67,'1995-01-07','Registro de demostración','Desempleado',NULL,'Regular'),
(68,'1995-01-08','Registro de demostración','Desempleado',NULL,'Regular'),
(69,'1995-01-09','Registro de demostración','Desempleado',NULL,'Regular'),
(70,'1995-01-10','Registro de demostración','Desempleado',NULL,'Regular'),
(71,'1995-01-11','Registro de demostración','Desempleado',NULL,'Regular'),
(72,'1995-01-12','Registro de demostración','Desempleado',NULL,'Regular'),
(73,'1995-01-13','Registro de demostración','Desempleado',NULL,'Regular'),
(74,'1995-01-14','Registro de demostración','Desempleado',NULL,'Regular'),
(75,'1995-01-15','Registro de demostración','Desempleado',NULL,'Regular');
