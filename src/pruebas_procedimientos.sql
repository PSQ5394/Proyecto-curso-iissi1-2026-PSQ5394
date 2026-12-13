USE supermercado;

-- R.F.07: F_CalcularTotalVenta
SELECT F_CalcularTotalVenta(1) AS totalVenta1;

-- R.F.07: F_CalcularBeneficioUnitario
SELECT F_CalcularBeneficioUnitario(15) AS beneficioAceite;

-- R.F.03: P_RegistrarVenta
SELECT stockActual FROM Productos WHERE id = 9;
CALL P_RegistrarVenta(1, 1,
    '[{"productoId":9,"cantidad":5},{"productoId":10,"cantidad":1}]', @venta);
SELECT @venta AS ventaCreada, F_CalcularTotalVenta(@venta) AS total;
SELECT * FROM LineasVenta WHERE ventaId = @venta;
SELECT COUNT(*) AS lineasVentaCreada FROM LineasVenta WHERE ventaId = @venta;
SELECT stockActual FROM Productos WHERE id = 9;
SELECT COUNT(*) AS ventas FROM Ventas;

-- R.N.08: P_RegistrarVenta (tr_lineaventa_validar_bi)
CALL P_RegistrarVenta(1, 1, '[{"productoId":16,"cantidad":20}]', @venta2);
SELECT COUNT(*) AS ventas FROM Ventas;

-- R.N.07: P_RegistrarVenta (tr_lineaventa_validar_bi)
CALL P_RegistrarVenta(1, 1, '[{"productoId":6,"cantidad":1.5}]', @venta3);

-- R.F.11: P_AltaEmpleado
CALL P_AltaEmpleado('Sergio', 'Prieto Ruiz', '1999-04-10', '622111333',
                    'sergio.prieto@laguadaira.es', 'Sp1999', 1300.00,
                    '2026-12-01', @empleado);
SELECT e.id AS empleadoId, u.nombre, u.apellidos, e.salario, e.fechaAlta
FROM Empleados e
JOIN Usuarios u ON e.usuarioId = u.id
WHERE e.id = @empleado;
SELECT COUNT(*) AS usuarios FROM Usuarios;

-- R.N.12: P_AltaEmpleado (tr_empleado_no_proveedor_bi)
CALL P_AltaEmpleado('Hugo', 'Menor Edad', '2011-03-01', NULL,
                    'hugo.menor@laguadaira.es', 'Hm2011', 900.00,
                    '2026-12-01', @empleado2);
SELECT COUNT(*) AS usuarios FROM Usuarios;

-- R.F.04: P_RegistrarMerma
CALL P_RegistrarMerma(2, 15, 'MERMA_ROTURA', 2, 'Caída de una caja en almacén');

-- R.N.08: P_RegistrarMerma (tr_movimiento_validar_bi)
CALL P_RegistrarMerma(2, 7, 'MERMA_CADUCIDAD', 50, 'Prueba de stock insuficiente');

-- R.F.10: P_ActualizarPrecioProducto
CALL P_ActualizarPrecioProducto(1, 2.99);
SELECT * FROM HistorialPrecios WHERE productoId = 1;

-- R.N.09: P_ActualizarPrecioProducto (tr_producto_validar_bu)
CALL P_ActualizarPrecioProducto(1, 0.50);
