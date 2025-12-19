use DB_integrador_6;

-- Ejercicio a 
CREATE INDEX idx_productos_id_fabricante_nombre
ON productos (id_fabricante, nombre_producto);

show index from productos;

-- Ejercicio b
CREATE UNIQUE INDEX idx_productos_id
ON productos (id_producto);

show index from productos;

-- Ejercicio c 

CREATE UNIQUE INDEX idx_productos_id_fabricante
ON productos (id_fabricante);
DROP INDEX idx_productos_id_fabricante_nombre ON productos;

show index from productos;

-- Ejercicio d 
CREATE UNIQUE INDEX idx_productos_id_fabricante_unico
ON productos (id_fabricante);

-- Ejercicio e 
DROP INDEX idx_productos_id_fabricante ON productos;

