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
    ID_Itinerario INT,  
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