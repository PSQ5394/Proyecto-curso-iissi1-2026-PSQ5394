USE supermercado;
SET SESSION sql_mode = CONCAT(@@sql_mode, ',STRICT_ALL_TABLES');

-- R.N.01: tr_proveedor_no_empleado_bi
INSERT INTO Proveedores (nombreEmpresa, cif, usuarioId)
VALUES ('Proveedor incompatible de prueba', 'Z99999999', 1);

-- R.N.01: tr_empleado_no_proveedor_bi
INSERT INTO Empleados (salario, fechaAlta, usuarioId)
VALUES (1200.00, '2026-11-01', 9);

-- R.N.03: CHECK rn03_contrasena
INSERT INTO Usuarios (nombre, apellidos, fechaNacimiento, email, contrasena)
VALUES ('Prueba', 'Clave larga', '2000-01-01', 'clave.larga@example.com', '12345678901');

-- RG4-RI-05: CHECK ck_usuarios_email
INSERT INTO Usuarios (nombre, apellidos, fechaNacimiento, email, contrasena)
VALUES ('Prueba', 'Email', '2000-01-01', 'correo-sin-arroba', 'clave123');

-- R.N.12: tr_empleado_no_proveedor_bi
INSERT INTO Usuarios (nombre, apellidos, fechaNacimiento, email, contrasena)
VALUES ('Prueba', 'Menor', '2010-11-22', 'prueba.menor.iissi@example.com', 'clave123');
SET @usuario_menor = LAST_INSERT_ID();

INSERT INTO Empleados (salario, fechaAlta, usuarioId)
VALUES (1200.00, '2026-11-21', @usuario_menor);

DELETE FROM Usuarios WHERE id = @usuario_menor;

-- R.N.02, RG4-RI-07: CHECK ck_empleados_salario
INSERT INTO Empleados (salario, fechaAlta, usuarioId)
VALUES (0, '2026-11-01', 4);

-- R.N.04: CHECK rn04_codigo_longitud
INSERT INTO Productos (codigoBarras, nombre, precio, categoriaId)
VALUES ('12345', 'Producto código corto', 1.50, 7);

-- R.N.04: tr_producto_validar_bu
UPDATE Productos SET codigoBarras = '9999999999999' WHERE id = 1;

-- R.N.05: CHECK rn05_precio_venta
INSERT INTO Productos (codigoBarras, nombre, precio, categoriaId)
VALUES ('9990000000001', 'Producto precio cero', 0, 7);

INSERT INTO Productos (codigoBarras, nombre, precio, categoriaId)
VALUES ('9990000000002', 'Producto precio negativo', -2.00, 7);

-- RG1-RI-01: CHECK ck_productos_iva
INSERT INTO Productos (codigoBarras, nombre, precio, IVA, categoriaId)
VALUES ('9990000000003', 'Producto IVA no válido', 3.00, 7, 7);

-- RG1-RI-01: CHECK ck_productos_stockmin
INSERT INTO Productos (codigoBarras, nombre, precio, stockMinimo, categoriaId)
VALUES ('9990000000004', 'Producto stock mínimo negativo', 3.00, -1, 7);

-- R.N.08: CHECK rn08_stock_no_negativo
INSERT INTO Productos (codigoBarras, nombre, precio, stockActual, categoriaId)
VALUES ('9990000000005', 'Producto stock negativo', 3.00, -5, 7);

-- R.N.08: CHECK rn08_stock_no_negativo
UPDATE Productos SET stockActual = -1 WHERE id = 1;

-- R.N.09: tr_lineacompra_validar_bi
INSERT INTO LineasCompra (cantidad, precioCoste, compraId, productoId)
VALUES (1, 3.00, 1, 1);

-- R.N.09: tr_producto_validar_bu
UPDATE Productos SET precio = 1.00 WHERE id = 1;

-- R.N.07: tr_lineaventa_validar_bi
INSERT INTO LineasVenta (cantidad, precioUnitario, ventaId, productoId)
VALUES (1.5, 0.99, 2, 6);

-- R.N.07: CHECK rn07_cantidad
INSERT INTO LineasVenta (cantidad, precioUnitario, ventaId, productoId)
VALUES (0, 0.45, 1, 9);

INSERT INTO LineasVenta (cantidad, precioUnitario, ventaId, productoId)
VALUES (-3, 0.45, 1, 9);

-- R.N.07: CHECK rn07_cantidad
INSERT INTO LineasVenta (cantidad, precioUnitario, ventaId, productoId)
VALUES (101, 0.45, 1, 9);

-- R.N.08: tr_lineaventa_validar_bi
INSERT INTO LineasVenta (cantidad, precioUnitario, ventaId, productoId)
VALUES (9, 4.50, 2, 13);

-- R.N.05: CHECK rn05_precio_lineaventa
INSERT INTO LineasVenta (cantidad, precioUnitario, ventaId, productoId)
VALUES (1, -0.45, 1, 9);

-- RG2-RI-04: CHECK ck_lineacompra_cantidad
INSERT INTO LineasCompra (cantidad, precioCoste, compraId, productoId)
VALUES (0, 4.00, 1, 4);

-- R.N.05: CHECK rn05_precio_coste
INSERT INTO LineasCompra (cantidad, precioCoste, compraId, productoId)
VALUES (5, 0, 1, 4);

INSERT INTO LineasCompra (cantidad, precioCoste, compraId, productoId)
VALUES (5, -1.00, 1, 4);

-- R.N.06: CHECK rn06_cantidad_movimiento
INSERT INTO MovimientosInventario (tipo, cantidad, motivo, empleadoId, productoId)
VALUES ('MERMA_ROTURA', 0, 'Prueba negativa cantidad cero', 1, 1);

INSERT INTO MovimientosInventario (tipo, cantidad, motivo, empleadoId, productoId)
VALUES ('AJUSTE_RECUENTO', -2, 'Prueba negativa cantidad negativa', 1, 1);

-- R.N.08: tr_movimiento_validar_bi
INSERT INTO MovimientosInventario (tipo, cantidad, motivo, empleadoId, productoId)
VALUES ('MERMA_ROTURA', 9, 'Prueba negativa de stock', 1, 13);

-- R.N.10: FOREIGN KEY fk_ventas_empleado
INSERT INTO Ventas (empleadoId) VALUES (999999);

-- R.N.11: FOREIGN KEY fk_ventas_cliente
INSERT INTO Ventas (empleadoId, clienteId) VALUES (1, 999999);
