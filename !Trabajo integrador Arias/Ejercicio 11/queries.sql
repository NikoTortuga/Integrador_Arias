use DB_integrador_11;

-- Información de los componentes
SELECT 
    id_componente,
    nombre,
    tipo,
    CASE 
        WHEN es_importado = TRUE THEN 'Importado'
        ELSE 'Fabricado en planta'
    END AS origen
FROM Componente;

-- Empleados y los componentes que producen
SELECT 
    e.nombre,
    e.apellido,
    c.nombre AS componente
FROM HojaTrabajo h
JOIN Empleado e ON h.id_empleado = e.id_empleado
JOIN Componente c ON h.id_componente = c.id_componente;

