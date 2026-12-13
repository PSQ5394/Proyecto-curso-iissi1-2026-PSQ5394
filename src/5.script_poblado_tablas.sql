USE supermercado;

DELETE FROM AlertasStock;
DELETE FROM HistorialPrecios;
DELETE FROM MovimientosInventario;
DELETE FROM LineasCompra;
DELETE FROM Compras;
DELETE FROM LineasVenta;
DELETE FROM Ventas;
DELETE FROM Productos;
DELETE FROM Categorias;
DELETE FROM Proveedores;
DELETE FROM Clientes;
DELETE FROM Empleados;
DELETE FROM Usuarios;

INSERT INTO Usuarios (id, nombre, apellidos, fechaNacimiento, telefono, email, contrasena) VALUES
 (1,  'Laura',   'García Pérez',     '1990-03-14', '600111222', 'laura.garcia@laguadaira.es',   'Lg2026!a'),
 (2,  'Javier',  'Ruiz Morales',     '1985-07-22', '600222333', 'javier.ruiz@laguadaira.es',    'Jr85pass'),
 (3,  'Marta',   'Sánchez León',     '2004-01-30', '600333444', 'marta.sanchez@laguadaira.es',  'Ms2004*'),
 (4,  'Antonio', 'López Díaz',       '1972-11-05', '611444555', 'antonio.lopez@gmail.com',      'alopez72'),
 (5,  'Carmen',  'Romero Gil',       '1998-05-17', '611555666', 'carmen.romero@hotmail.com',    'cRomero9'),
 (6,  'Pablo',   'Navarro Ortega',   '2001-09-09', '611666777', 'pablo.navarro@gmail.com',      'pn2001'),
 (7,  'Lucía',   'Moreno Castillo',  '1965-02-28', NULL,        'lucia.moreno@yahoo.es',        'lucia65'),
 (8,  'Diego',   'Jiménez Vega',     '1993-12-01', '611888999', 'diego.jimenez@outlook.com',    'dJv1993'),
 (9,  'Rocío',   'Fernández Ramos',  '1980-04-12', '955100200', 'pedidos@frutasdelsur.es',      'fsur2026'),
 (10, 'Manuel',  'Torres Blanco',    '1976-08-19', '955200300', 'comercial@lacteosaljarafe.es', 'laj2026'),
 (11, 'Isabel',  'Herrera Campos',   '1988-10-03', '955300400', 'ventas@distribuidoraher.es',   'dher2026');

INSERT INTO Empleados (id, salario, fechaAlta, usuarioId) VALUES
 (1, 1450.00, '2015-09-01', 1),
 (2, 1680.50, '2010-02-15', 2),
 (3, 1200.00, '2022-06-01', 3);

INSERT INTO Clientes (id, usuarioId) VALUES
 (1, 4),
 (2, 5),
 (3, 6),
 (4, 7),
 (5, 8),
 (6, 1),
 (7, 9);

INSERT INTO Proveedores (id, nombreEmpresa, cif, usuarioId) VALUES
 (1, 'Frutas del Sur S.L.',          'B41000001', 9),
 (2, 'Lácteos del Aljarafe S.A.',    'A41000002', 10),
 (3, 'Distribuciones Herrera S.L.',  'B41000003', 11);

INSERT INTO Categorias (id, nombre) VALUES
 (1, 'Frutas y verduras'),
 (2, 'Carnicería'),
 (3, 'Lácteos'),
 (4, 'Bebidas'),
 (5, 'Droguería'),
 (6, 'Panadería'),
 (7, 'Alimentación');

INSERT INTO Productos (id, codigoBarras, nombre, precio, IVA, stockMinimo, stockActual, perecedero, tipoVenta, categoriaId) VALUES
 (1,  '8410000000011', 'Manzana Golden (kg)',              2.49,  4, 10.000, 0, TRUE,  'GRANEL', 1),
 (2,  '8410000000028', 'Plátano de Canarias (kg)',         2.19,  4, 10.000, 0, TRUE,  'GRANEL', 1),
 (3,  '8410000000035', 'Tomate pera (kg)',                 1.89,  4,  8.000, 0, TRUE,  'GRANEL', 1),
 (4,  '8410000000042', 'Pechuga de pollo (kg)',            7.95, 10,  5.000, 0, TRUE,  'GRANEL', 2),
 (5,  '8410000000059', 'Carne picada mixta (kg)',          6.50, 10,  5.000, 0, TRUE,  'GRANEL', 2),
 (6,  '8410000000066', 'Leche entera 1 L',                 0.99,  4, 24.000, 0, TRUE,  'UNIDAD', 3),
 (7,  '8410000000073', 'Yogur natural pack 4',             1.35, 10, 12.000, 0, TRUE,  'UNIDAD', 3),
 (8,  '8410000000080', 'Queso curado 250 g',               4.20,  4,  6.000, 0, TRUE,  'UNIDAD', 3),
 (9,  '8410000000097', 'Agua mineral 1,5 L',               0.45, 10, 30.000, 0, FALSE, 'UNIDAD', 4),
 (10, '8410000000103', 'Refresco de cola 2 L',             1.79, 10, 12.000, 0, FALSE, 'UNIDAD', 4),
 (11, '8410000000110', 'Cerveza lata 33 cl',               0.75, 21, 24.000, 0, FALSE, 'UNIDAD', 4),
 (12, '8410000000127', 'Detergente líquido 3 L',           6.99, 21,  4.000, 0, FALSE, 'UNIDAD', 5),
 (13, '8410000000134', 'Papel higiénico 12 rollos',        4.50, 21,  6.000, 0, FALSE, 'UNIDAD', 5),
 (14, '8410000000141', 'Pan de barra',                     0.60,  4, 20.000, 0, TRUE,  'UNIDAD', 6),
 (15, '8410000000158', 'Aceite de oliva virgen extra 1 L', 8.95,  4,  6.000, 0, FALSE, 'UNIDAD', 7),
 (16, '8410000000165', 'Lejía 2 L',                        1.25, 21,  6.000, 0, FALSE, 'UNIDAD', 5);

INSERT INTO Compras (id, fechaHora, empleadoId, proveedorId) VALUES
 (1, '2026-11-02 09:00:00', 2, 1),
 (2, '2026-11-03 10:30:00', 2, 2),
 (3, '2026-11-05 08:45:00', 3, 3);

INSERT INTO LineasCompra (id, cantidad, precioCoste, compraId, productoId) VALUES
 (1,  60.000, 1.20, 1, 1),
 (2,  50.000, 1.10, 1, 2),
 (3,  40.000, 0.90, 1, 3),
 (4,  72.000, 0.55, 2, 6),
 (5,  14.000, 0.70, 2, 7),
 (6, 120.000, 0.18, 2, 9),
 (7,  48.000, 0.40, 2, 11),
 (8,  12.000, 3.80, 3, 12),
 (9,   6.000, 2.40, 3, 13),
 (10, 24.000, 5.50, 3, 15),
 (11, 25.000, 4.60, 3, 4),
 (12,  3.500, 3.90, 3, 5),
 (13, 15.000, 2.50, 2, 8),
 (14, 30.000, 0.95, 3, 10),
 (15, 30.000, 0.25, 3, 14);

INSERT INTO Ventas (id, fechaHora, empleadoId, clienteId) VALUES
 (1, '2026-11-10 10:15:00', 1, 1),
 (2, '2026-11-10 12:40:00', 1, NULL),
 (3, '2026-11-11 18:05:00', 3, 2),
 (4, '2026-11-12 11:20:00', 3, 6),
 (5, '2026-11-14 19:30:00', 1, 3),
 (6, '2026-11-15 09:50:00', 2, 7);

INSERT INTO LineasVenta (id, cantidad, precioUnitario, ventaId, productoId) VALUES
 (1,  1.250, 2.49, 1, 1),
 (2,  2.000, 0.99, 1, 6),
 (3,  1.000, 0.60, 1, 14),
 (4,  6.000, 0.75, 2, 11),
 (5,  1.000, 1.79, 2, 10),
 (6,  0.850, 7.95, 3, 4),
 (7,  0.600, 1.89, 3, 3),
 (8,  1.000, 4.20, 3, 8),
 (9,  1.000, 6.99, 4, 12),
 (10, 6.000, 0.45, 4, 9),
 (11, 1.100, 2.19, 5, 2),
 (12, 2.000, 1.35, 5, 7),
 (13, 1.000, 8.95, 5, 15),
 (14, 2.000, 4.50, 6, 13);

INSERT INTO MovimientosInventario (id, fecha, tipo, cantidad, motivo, empleadoId, productoId) VALUES
 (1, '2026-11-13 09:10:00', 'MERMA_CADUCIDAD',   3.000, 'Yogures caducados en lineal',      2, 7),
 (2, '2026-11-15 17:45:00', 'MERMA_ROTURA',      1.000, 'Botella rota en almacén',          2, 15),
 (3, '2026-11-16 08:30:00', 'DETERIORO_FRESCOS', 2.300, 'Tomates en mal estado',            3, 3),
 (4, '2026-11-17 21:00:00', 'AJUSTE_RECUENTO',   1.000, 'Descuadre en el recuento semanal', 1, 13);

UPDATE Productos SET precio = 1.05 WHERE id = 6;
