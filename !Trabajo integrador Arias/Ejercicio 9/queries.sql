use DB_integrador_9;

-- Ejercicio a
CREATE USER 'usuario_sin_privilegios'@'localhost' IDENTIFIED BY '1234';

-- Ejercicio b
CREATE USER 'usuario_lectura'@'localhost' IDENTIFIED BY '1234';
GRANT SELECT ON DB_integrador_9.* TO 'usuario_lectura'@'localhost';

-- Ejercicio c
CREATE USER 'usuario_escritura'@'localhost' IDENTIFIED BY '1234';
GRANT SELECT, INSERT, UPDATE, DELETE ON DB_integrador_9.* 
TO 'usuario_escritura'@'localhost';

-- Ejercicio d
CREATE USER 'usuario_admin'@'localhost' IDENTIFIED BY '1234';
GRANT ALL PRIVILEGES ON DB_integrador_9.* 
TO 'usuario_admin'@'localhost';

-- Ejercicio e
CREATE USER 'usuario_titulos'@'localhost' IDENTIFIED BY '1234';
GRANT SELECT ON DB_integrador_9.titles 
TO 'usuario_titulos'@'localhost';

-- Ejercicio f
DROP USER 'usuario_admin'@'localhost';

-- Ejercicio g
DROP USER 
'usuario_lectura'@'localhost',
'usuario_escritura'@'localhost';

-- Ejercicio h 
DROP USER 'usuario_titulos'@'localhost';

-- Ejercicio i
SHOW GRANTS FOR 'usuario_sin_privilegios'@'localhost';

