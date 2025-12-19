use DB_integrador_3;

DROP PROCEDURE IF EXISTS obtener_promedio;
DELIMITER $$
CREATE PROCEDURE obtener_promedio(IN nombre_curso VARCHAR(50))
BEGIN
    SELECT 
        c.nombre AS curso,
        AVG(cl.calificacion) AS promedio
    FROM curso c
    JOIN clasificaciones cl 
        ON c.id_curso = cl.id_curso
    WHERE c.nombre = nombre_curso
    GROUP BY c.nombre;
END$$
DELIMITER ;

CALL obtener_promedio('Matemática');

CALL obtener_promedio('Biologia');

CALL obtener_promedio('Historia');

