drop database if exists DB_integrador_4;
create database DB_integrador_4;
use DB_integrador_4;

CREATE TABLE producto (
    codigo INT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    stock INT NOT NULL
);

INSERT INTO producto (codigo, nombre, stock) VALUES
(1001, 'Mouse', 10),
(1002, 'Teclado', 5),
(1003, 'Monitor', 2);

