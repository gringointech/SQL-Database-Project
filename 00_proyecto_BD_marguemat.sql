-- Eliminar la base de datos si existe
DROP DATABASE IF EXISTS CrucerosDB;

-- Crear la base de datos y usarla
CREATE DATABASE IF NOT EXISTS CrucerosDB;
USE CrucerosDB;

-- Tabla de Cruceros
CREATE TABLE Cruceros (
    ID_Crucero INT AUTO_INCREMENT PRIMARY KEY,
    Nombre VARCHAR(50),
    Capacidad INT,
    Año_Fabricacion INT,
    Tipo ENUM('Lujo', 'Económico', 'Mixto')
);

-- Tabla de Clientes
CREATE TABLE Clientes (
    ID_Cliente INT AUTO_INCREMENT PRIMARY KEY,
    Nombre VARCHAR(50),
    Apellido VARCHAR(50),
    Fecha_Nacimiento DATE,
    Nacionalidad VARCHAR(50)
);

-- Tabla de Reservas
CREATE TABLE Reservas (
    ID_Reserva INT AUTO_INCREMENT PRIMARY KEY,
    ID_Cliente INT,
    ID_Crucero INT,
    Fecha_Reserva DATE,
    FOREIGN KEY (ID_Cliente) REFERENCES Clientes(ID_Cliente),
    FOREIGN KEY (ID_Crucero) REFERENCES Cruceros(ID_Crucero)
);

-- Tabla de Itinerarios
CREATE TABLE Itinerarios (
    ID_Itinerario INT AUTO_INCREMENT PRIMARY KEY,
    ID_Crucero INT,
    Destino VARCHAR(100),
    Fecha_Salida DATE,
    Fecha_Llegada DATE,
    Incluye_Comida BOOLEAN,
    FOREIGN KEY (ID_Crucero) REFERENCES Cruceros(ID_Crucero)
);

-- Insertar datos en las tablas
INSERT INTO Cruceros (Nombre, Capacidad, Año_Fabricacion, Tipo) VALUES
('Mar Azul', 300, 2015, 'Lujo'),
('Sol del Caribe', 500, 2010, 'Mixto'),
('Ocean Dream', 400, 2018, 'Lujo'),
('Island Adventure', 350, 2012, 'Económico'),
('Sea Explorer', 450, 2020, 'Mixto'),
('Sunrise Voyager', 600, 2019, 'Lujo'),
('Moonlight Odyssey', 320, 2011, 'Económico'),
('Caribbean Pearl', 550, 2016, 'Mixto'),
('Arctic Star', 300, 2014, 'Económico'),
('Tropical Breeze', 400, 2021, 'Lujo');

INSERT INTO Clientes (Nombre, Apellido, Fecha_Nacimiento, Nacionalidad) VALUES
('Carlos', 'Pérez', '1985-03-12', 'Española'),
('Ana', 'Gómez', '1990-06-25', 'Mexicana'),
('Luis', 'Martínez', '1982-09-15', 'Argentina'),
('María', 'Fernández', '1995-12-01', 'Chilena'),
('Pedro', 'López', '1978-02-18', 'Peruana'),
('Elena', 'Hernández', '1992-07-10', 'Colombiana'),
('Miguel', 'Rodríguez', '1987-04-22', 'Española'),
('Laura', 'Sánchez', '1980-11-05', 'Mexicana'),
('José', 'Ramírez', '1975-05-30', 'Argentina'),
('Lucía', 'Castro', '1993-01-20', 'Chilena');

INSERT INTO Reservas (ID_Cliente, ID_Crucero, Fecha_Reserva) VALUES
(1, 1, '2024-12-01'),
(2, 2, '2024-12-02'),
(3, 3, '2024-12-03'),
(4, 4, '2024-12-04'),
(5, 5, '2024-12-05'),
(6, 6, '2024-12-06'),
(7, 7, '2024-12-07'),
(8, 8, '2024-12-08'),
(9, 9, '2024-12-09'),
(10, 10, '2024-12-10');

INSERT INTO Itinerarios (ID_Crucero, Destino, Fecha_Salida, Fecha_Llegada, Incluye_Comida) VALUES
(1, 'Bahamas', '2024-12-01', '2024-12-05', TRUE),
(2, 'Cuba', '2024-12-06', '2024-12-10', FALSE),
(3, 'Islas Canarias', '2024-12-11', '2024-12-15', TRUE),
(4, 'Mediterráneo', '2024-12-16', '2024-12-20', FALSE),
(5, 'Alaska', '2024-12-21', '2024-12-25', TRUE),
(6, 'Caribe', '2024-12-26', '2024-12-30', FALSE),
(7, 'Hawái', '2025-01-01', '2025-01-05', TRUE),
(8, 'Australia', '2025-01-06', '2025-01-10', FALSE),
(9, 'Grecia', '2025-01-11', '2025-01-15', TRUE),
(10, 'Japón', '2025-01-16', '2025-01-20', FALSE);

-- Crear vistas (opcional, si es necesario)
CREATE VIEW VistaReservasClientes AS
SELECT r.ID_Reserva, c.Nombre AS Cliente, c.Apellido, cr.Nombre AS Crucero, r.Fecha_Reserva
FROM Reservas r
JOIN Clientes c ON r.ID_Cliente = c.ID_Cliente
JOIN Cruceros cr ON r.ID_Crucero = cr.ID_Crucero;

CREATE VIEW VistaItinerariosCruceros AS
SELECT it.ID_Itinerario, it.Destino, it.Fecha_Salida, it.Fecha_Llegada, cr.Nombre AS Crucero
FROM Itinerarios it
JOIN Cruceros cr ON it.ID_Crucero = cr.ID_Crucero;

-- Crear usuarios y asignar permisos
CREATE USER 'admin'@'localhost' IDENTIFIED BY 'admin123';
CREATE USER 'operador'@'localhost' IDENTIFIED BY 'operador123';
CREATE USER 'consulta'@'localhost' IDENTIFIED BY 'consulta123';

GRANT ALL PRIVILEGES ON CrucerosDB.* TO 'admin'@'localhost';  -- Admin tiene todos los privilegios
GRANT SELECT, INSERT ON CrucerosDB.Reservas TO 'operador'@'localhost';  -- Operador puede seleccionar e insertar en la tabla Reservas
GRANT SELECT ON CrucerosDB.VistaReservasClientes TO 'consulta'@'localhost';  -- Consulta puede solo seleccionar de la vista

-- Revocar permisos (si es necesario)
-- REVOKE ALL PRIVILEGES ON CrucerosDB.* FROM 'operador'@'localhost';

FLUSH PRIVILEGES;

-- Índices
CREATE INDEX idx_destino_itinerarios ON Itinerarios (Destino);  -- Índice sobre 'Destino' en la tabla 'Itinerarios' para mejorar la búsqueda
CREATE INDEX idx_ano_fabricacion ON Cruceros (Año_Fabricacion);  -- Índice sobre 'Año_Fabricacion' en la tabla 'Cruceros' para mejorar las consultas por año

-- Eliminación de la base de datos (si es necesario)
-- DROP DATABASE IF EXISTS CrucerosDB;
