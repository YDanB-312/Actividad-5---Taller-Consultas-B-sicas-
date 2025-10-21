CREATE DATABASE IF NOT EXISTS Gestion_Talento_Humano;
USE Gestion_Talento_Humano;

CREATE TABLE Departamento (
id_Departamento INT PRIMARY KEY AUTO_INCREMENT,
Nombre VARCHAR(50) NOT NULL,
Pais VARCHAR(50)
);

CREATE TABLE Cargo (
id_Cargo INT PRIMARY KEY AUTO_INCREMENT,
Nombre VARCHAR(50) NOT NULL,
Salario_Base DECIMAL(10,2) NOT NULL
);

CREATE TABLE Empleado (
id_Empleado INT PRIMARY KEY AUTO_INCREMENT,
Nombre VARCHAR(50) NOT NULL,
Apellido VARCHAR(50) NOT NULL,
Correo VARCHAR(100) UNIQUE NOT NULL,
Fecha_Nacimiento DATE NOT NULL,
Fecha_Contratacion DATE NOT NULL,
id_Departamento INT NOT NULL,
id_Cargo INT NOT NULL,

CONSTRAINT fk_departamento FOREIGN KEY (id_Departamento) REFERENCES Departamento(id_Departamento),
CONSTRAINT fk_cargo FOREIGN KEY (id_Cargo) REFERENCES Cargo(id_Cargo)
);

CREATE TABLE Proyecto (
id_Proyecto INT PRIMARY KEY AUTO_INCREMENT,
Nombre VARCHAR(100) NOT NULL,
Fecha_inicio DATE NOT NULL,
fecha_fin DATE,
presupuesto DECIMAL(12,2)
);

CREATE TABLE Empleado_Proyecto (
id_Empleado_Proyecto INT PRIMARY KEY AUTO_INCREMENT,
id_Empleado INT NOT NULL,
id_Proyecto INT NOT NULL,
Fecha_Asignacion DATE NOT NULL,
Rol VARCHAR(100),

CONSTRAINT fk_empleado FOREIGN KEY (id_Empleado) REFERENCES Empleado(id_Empleado),
CONSTRAINT fk_proyecto FOREIGN KEY (id_Proyecto) REFERENCES Proyecto(id_Proyecto)
);