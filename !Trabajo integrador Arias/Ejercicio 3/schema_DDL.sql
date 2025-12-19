drop database if exists DB_integrador_3;
create database DB_integrador_3;
use DB_integrador_3;

CREATE TABLE curso (
    id_curso INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL
);

CREATE TABLE alumno (
    id_alumno INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL
);

CREATE TABLE clasificaciones (
    id_clasificacion INT AUTO_INCREMENT PRIMARY KEY,
    id_alumno INT NOT NULL,
    id_curso INT NOT NULL,
    calificacion DECIMAL(4,2),
    FOREIGN KEY (id_alumno) REFERENCES alumno(id_alumno),
    FOREIGN KEY (id_curso) REFERENCES curso(id_curso)
);

INSERT INTO curso (nombre) VALUES
('Matemática'),
('Biologia'),
('Historia');

INSERT INTO alumno (nombre) VALUES
('Juan Pérez'),
('María Gómez'),
('Lucas Díaz'),
('Ana López');

INSERT INTO clasificaciones (id_alumno, id_curso, calificacion) VALUES
(1, 1, 8.50),
(2, 1, 7.00),
(3, 1, 9.00),
(1, 2, 6.50),
(2, 2, 8.00),
(4, 2, 9.50),
(3, 3, 7.00),
(4, 3, 8.50);

