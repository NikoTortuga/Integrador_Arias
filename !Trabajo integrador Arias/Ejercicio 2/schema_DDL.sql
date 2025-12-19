drop database if exists DB_integrador_2;
create database DB_integrador_2;
use DB_integrador_2;

CREATE TABLE empleados (
    id_empleado INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    puesto VARCHAR(50),
    salario DECIMAL(10,2)
);

INSERT INTO empleados (nombre, apellido, puesto, salario) VALUES
('Juan', 'Pérez', 'Administrativo', 250000),
('María', 'Gómez', 'Contadora', 320000),
('Carlos', 'López', 'Vendedor', 220000),
('Ana', 'Martínez', 'Gerente', 450000);