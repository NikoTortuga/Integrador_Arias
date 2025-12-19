use DB_integrador_2;

DELIMITER $$
CREATE FUNCTION obtener_nombre_empleado(p_id INT)
RETURNS VARCHAR(120)
DETERMINISTIC
BEGIN
    DECLARE nombre_completo VARCHAR(120);

    SELECT CONCAT(nombre, ' ', apellido)
    INTO nombre_completo
    FROM empleados
    WHERE id_empleado = p_id;

    RETURN nombre_completo;
END$$
DELIMITER ;

SELECT obtener_nombre_empleado(1) AS Nombre_Empleado;
