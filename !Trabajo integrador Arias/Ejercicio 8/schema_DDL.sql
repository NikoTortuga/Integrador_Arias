drop database if exists DB_integrador_8;
create database DB_integrador_8;
use DB_integrador_8;

CREATE TABLE empleados (
    codigo_empleado VARCHAR(10)  KEY,
    nombre VARCHAR(100),
    salario DECIMAL(10,2)
);

INSERT INTO empleados VALUES
('EMP001', 'Juan Pérez', 150000),
('EMP002', 'Ana Gómez', 180000);
