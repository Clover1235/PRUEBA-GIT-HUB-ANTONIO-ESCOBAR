-- la consulta nos ayuda a obtner el NOMBRE de la CATEGORIA del producto de la última venta (por fecha)
-- (use ORDER BY Fecha DESC y LIMIT 1)
SELECT c.Nombre AS CategoriaDelUltimoProductoVendido
FROM Venta v
JOIN Producto p ON v.ProductoId = p.Id
JOIN Categoria c ON p.CategoriaId = c.Id
ORDER BY v.Fecha DESC
LIMIT 1;