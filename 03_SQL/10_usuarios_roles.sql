USE eduvioleta;
CREATE ROLE IF NOT EXISTS 'administrador';
CREATE ROLE IF NOT EXISTS 'usuario';

GRANT ALL PRIVILEGES ON eduvioleta.* TO 'administrador';
GRANT SELECT ON eduvioleta.* TO 'usuario';

-- Cambiar estas contraseñas antes de cualquier uso fuera del entorno local.
CREATE USER IF NOT EXISTS 'eduvioleta_admin'@'localhost' IDENTIFIED BY 'Cambiar_Admin_2026!';
CREATE USER IF NOT EXISTS 'eduvioleta_lectura'@'localhost' IDENTIFIED BY 'Cambiar_Lectura_2026!';
GRANT 'administrador' TO 'eduvioleta_admin'@'localhost';
GRANT 'usuario' TO 'eduvioleta_lectura'@'localhost';
SET DEFAULT ROLE 'administrador' TO 'eduvioleta_admin'@'localhost';
SET DEFAULT ROLE 'usuario' TO 'eduvioleta_lectura'@'localhost';
