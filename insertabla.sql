-- Crear bse de datos
DROP DATABASE IF EXISTS evaluacion_db;
CREATE DATABASE evaluacion_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE evaluacion_db;


-- Tabla Categoria
CREATE TABLE Categoria (
Id INT AUTO_INCREMENT PRIMARY KEY,
Nombre VARCHAR(100) NOT NULL,
Descripcion VARCHAR(255),
UNIQUE (Nombre)
) ENGINE=InnoDB;


-- Tabla Producto
CREATE TABLE Producto (
Id INT AUTO_INCREMENT PRIMARY KEY,
Nombre VARCHAR(150) NOT NULL,
CategoriaId INT NOT NULL,
Precio DECIMAL(10,2) NOT NULL DEFAULT 0,
FOREIGN KEY (CategoriaId) REFERENCES Categoria(Id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;


-- Tabla Venta cada fila representa la venta de un prodcto en una fecha
CREATE TABLE Venta (
Id INT AUTO_INCREMENT PRIMARY KEY,
ProductoId INT NOT NULL,
Fecha DATETIME NOT NULL,
Cantidad INT NOT NULL DEFAULT 1,
PrecioUnitario DECIMAL(10,2) NOT NULL,
FOREIGN KEY (ProductoId) REFERENCES Producto(Id) ON DELETE RESTRICT ON UPDATE CASCADE,
INDEX idx_fecha (Fecha),
INDEX idx_producto (ProductoId)
) ENGINE=InnoDB; -- sirve de como un almacenamiento