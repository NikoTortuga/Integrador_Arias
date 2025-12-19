use DB_integrador_7;

DELIMITER $$
CREATE TRIGGER trg_empleado_a_jubilado
AFTER INSERT ON empleados
FOR EACH ROW
BEGIN
    IF NEW.antiguedad >= 30 AND NEW.edad >= 65 THEN
        INSERT INTO jubilados (nombre, edad, antiguedad)
        VALUES (NEW.nombre, NEW.edad, NEW.antiguedad);
    END IF;
END$$
DELIMITER ;

INSERT INTO empleados (nombre, edad, antiguedad)
VALUES ('Juan Pérez', 66, 32);

SELECT * FROM empleados;
SELECT * FROM jubilados;