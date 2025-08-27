-- Datos de ejemplo
INSERT INTO Categoria (Nombre, Descripcion) VALUES
('Lentes de Sol', 'Colección de lentes solares'),
('Lentes Graduados', 'Lentes para prescripción'),
('Accesorios', 'Fundas, paños, cordones');


INSERT INTO Producto (Nombre, CategoriaId, Precio) VALUES
('Aviator Classic', 1, 120.00),
('Round Vision', 1, 95.00),
('Optima 200', 2, 180.00),
('Lente Infantil', 2, 75.00),
('Funda Negra', 3, 10.00);


-- Ventas sobre el año 2019 y otras en diferentes años
INSERT INTO Venta (ProductoId, Fecha, Cantidad, PrecioUnitario) VALUES
(1, '2019-05-10 10:15:00', 1, 120.00),
(3, '2019-11-20 15:30:00', 1, 180.00),
(4, '2020-02-14 09:00:00', 2, 75.00),
(2, '2018-12-31 23:59:59', 1, 95.00),
(5, '2019-07-03 12:00:00', 3, 10.00),
(1, '2021-01-05 11:00:00', 1, 120.00);