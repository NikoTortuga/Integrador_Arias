use DB_integrador_8;

DELIMITER $$

CREATE PROCEDURE ActualizarEmpleados (
    IN p_codigo_empleado VARCHAR(10),
    IN p_salario_actualizado DECIMAL(10,2)
)
BEGIN
    DECLARE salario_actual DECIMAL(10,2);
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Error inesperado. Operación cancelada.' AS mensaje;
    END;
    START TRANSACTION;
    SELECT salario
    INTO salario_actual
    FROM empleados
    WHERE codigo_empleado = p_codigo_empleado
    FOR UPDATE;
    IF salario_actual IS NULL THEN
        ROLLBACK;
        SELECT 'Empleado no encontrado. Operación cancelada.' AS mensaje;
    ELSEIF p_salario_actualizado < salario_actual THEN
        ROLLBACK;
        SELECT CONCAT(
            'El salario actualizado (', p_salario_actualizado,
            ') es menor que el salario actual (', salario_actual,
            '). Operación cancelada.'
        ) AS mensaje;
    ELSE
        UPDATE empleados
        SET salario = p_salario_actualizado
        WHERE codigo_empleado = p_codigo_empleado;
        COMMIT;
        SELECT 'Salario actualizado correctamente.' AS mensaje;
    END IF;
END$$

DELIMITER ;

CALL ActualizarEmpleados('EMP001', 170000);

