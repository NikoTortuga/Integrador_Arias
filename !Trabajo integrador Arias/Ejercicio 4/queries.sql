use DB_integrador_4;

DROP PROCEDURE IF EXISTS actualizar_stock;
DELIMITER $$
CREATE PROCEDURE actualizar_stock(
    IN p_codigo INT,
    IN p_cantidad INT
)
BEGIN
    UPDATE producto
    SET stock = stock + p_cantidad
    WHERE codigo = p_codigo;
END$$
DELIMITER ;

SELECT * FROM producto;

CALL actualizar_stock(1002, 7);

SELECT * FROM producto;
