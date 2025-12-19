drop database if exists DB_integrador_1;
create database DB_integrador_1;
use DB_integrador_1;

CREATE TABLE ventas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    fecha DATE NOT NULL,
    total DECIMAL(10,2) NOT NULL
);

INSERT INTO ventas (fecha, total) VALUES
('2024-01-05', 1500.00),
('2024-01-15', 2300.50),
('2024-01-28', 1200.00),
('2024-02-03', 1800.00),
('2024-02-18', 2750.75),
('2024-03-10', 3100.00),
('2024-03-25', 900.00),
('2023-01-12', 2000.00);

