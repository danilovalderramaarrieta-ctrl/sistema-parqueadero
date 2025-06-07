CREATE DATABASE IF NOT EXISTS AutosColombia;
USE AutosColombia;

-- Tabla Administrador
CREATE TABLE IF NOT EXISTS Administrador (
    tipoIdentificacion VARCHAR(20),
    identificacion INT PRIMARY KEY,
    nombre VARCHAR(100),
    placaVehiculo VARCHAR(10),
    celular VARCHAR(15),
    email VARCHAR(100),
    contraseña VARCHAR(100),
    turno VARCHAR(50)
);

-- Tabla Usuario
CREATE TABLE IF NOT EXISTS Usuario (
    tipoIdentificacion VARCHAR(20),
    identificacion INT PRIMARY KEY,
    nombre VARCHAR(100),
    placaVehiculo VARCHAR(10),
    celular VARCHAR(15),
    email VARCHAR(100),
    contraseña VARCHAR(100)
);

-- Tabla Punto_atencion
CREATE TABLE IF NOT EXISTS Punto_atencion (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100)
);

-- Tabla Celda
CREATE TABLE IF NOT EXISTS Celda (
    id INT PRIMARY KEY AUTO_INCREMENT,
    estado BOOLEAN
);

-- Tabla Registro_celda
CREATE TABLE IF NOT EXISTS Registro_celda (
    id INT PRIMARY KEY AUTO_INCREMENT,
    celda_id INT,
    placa VARCHAR(10),
    FOREIGN KEY (celda_id) REFERENCES Celda(id),
    FOREIGN KEY (placa) REFERENCES Vehiculo(placa)
);

-- Tabla Vehiculo
CREATE TABLE IF NOT EXISTS Vehiculo (
    placa VARCHAR(10) PRIMARY KEY,
    color VARCHAR(50),
    tipo VARCHAR(50),
    modelo VARCHAR(50),
    marca VARCHAR(50),
    id_usuario INT,
    FOREIGN KEY (id_usuario) REFERENCES Usuario(identificacion)
);

-- Tabla Mensualidad
CREATE TABLE IF NOT EXISTS Mensualidad (
    id_factura INT PRIMARY KEY AUTO_INCREMENT,
    valor DOUBLE,
    estado BOOLEAN
);
