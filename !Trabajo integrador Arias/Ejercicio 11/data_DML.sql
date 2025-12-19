use DB_integrador_11;

INSERT INTO Empleado (nombre, apellido, tipo_componente_especializado)
VALUES ('Li', 'Wang', 'Placa Madre'),
       ('Chen', 'Zhao', 'Pantalla');

INSERT INTO Componente (nombre, tipo, es_importado)
VALUES ('Placa Madre X', 'Electrónico', FALSE),
       ('Pantalla OLED', 'Pantalla', TRUE);

INSERT INTO Importador (nombre, pais)
VALUES ('Asia Components Ltd', 'Corea del Sur');

INSERT INTO OrdenCompra (fecha, id_importador)
VALUES ('2025-05-10', 1);

INSERT INTO DetalleOrdenCompra
VALUES (1, 2, 500);

INSERT INTO HojaTrabajo (id_empleado, id_componente, cantidad_fabricada, fecha)
VALUES (1, 1, 120, '2025-05-12');

INSERT INTO ModeloTV (nombre_modelo, tamanio_pantalla, total_componentes)
VALUES ('SmartVision X55', 55, 300);

INSERT INTO MapaArmado
VALUES (1, 1, 'Centro', 1),
       (1, 2, 'Frontal', 2);

