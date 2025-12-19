drop database if exists DB_integrador_11;
create database DB_integrador_11;
use DB_integrador_11;

CREATE TABLE Empleado (
    id_empleado INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    apellido VARCHAR(100),
    tipo_componente_especializado VARCHAR(100)
);

CREATE TABLE Componente (
    id_componente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    tipo VARCHAR(100),
    es_importado BOOLEAN
);

CREATE TABLE Importador (
    id_importador INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    pais VARCHAR(100)
);

CREATE TABLE OrdenCompra (
    id_orden INT AUTO_INCREMENT PRIMARY KEY,
    fecha DATE,
    id_importador INT,
    FOREIGN KEY (id_importador) REFERENCES Importador(id_importador)
);

CREATE TABLE DetalleOrdenCompra (
    id_orden INT,
    id_componente INT,
    cantidad INT,
    PRIMARY KEY (id_orden, id_componente),
    FOREIGN KEY (id_orden) REFERENCES OrdenCompra(id_orden),
    FOREIGN KEY (id_componente) REFERENCES Componente(id_componente)
);

CREATE TABLE HojaTrabajo (
    id_hoja INT AUTO_INCREMENT PRIMARY KEY,
    id_empleado INT,
    id_componente INT,
    cantidad_fabricada INT,
    fecha DATE,
    FOREIGN KEY (id_empleado) REFERENCES Empleado(id_empleado),
    FOREIGN KEY (id_componente) REFERENCES Componente(id_componente)
);

CREATE TABLE ModeloTV (
    id_modelo INT AUTO_INCREMENT PRIMARY KEY,
    nombre_modelo VARCHAR(100),
    tamanio_pantalla INT,
    total_componentes INT CHECK (total_componentes BETWEEN 275 AND 430)
);

CREATE TABLE MapaArmado (
    id_modelo INT,
    id_componente INT,
    ubicacion VARCHAR(100),
    orden_montaje INT,
    PRIMARY KEY (id_modelo, id_componente),
    FOREIGN KEY (id_modelo) REFERENCES ModeloTV(id_modelo),
    FOREIGN KEY (id_componente) REFERENCES Componente(id_componente)
);
