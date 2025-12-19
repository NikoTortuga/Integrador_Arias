use DB_integrador_1;

DELIMITER $$
CREATE FUNCTION calcular_total_ventas(p_mes INT, p_anio INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE total_mes DECIMAL(10,2);

    SELECT IFNULL(SUM(total), 0)
    INTO total_mes
    FROM ventas
    WHERE MONTH(fecha) = p_mes
      AND YEAR(fecha) = p_anio;

    RETURN total_mes;
END $$
DELIMITER ;

SELECT calcular_total_ventas(1, 2024) AS total_enero_2024;
