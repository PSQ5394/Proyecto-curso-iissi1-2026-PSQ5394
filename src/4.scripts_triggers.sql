USE supermercado;

DROP TRIGGER IF EXISTS tr_empleado_no_proveedor_bi;
DROP TRIGGER IF EXISTS tr_empleado_no_proveedor_bu;
DROP TRIGGER IF EXISTS tr_proveedor_no_empleado_bi;
DROP TRIGGER IF EXISTS tr_proveedor_no_empleado_bu;
DROP TRIGGER IF EXISTS tr_producto_validar_bu;
DROP TRIGGER IF EXISTS tr_producto_auditoria_alerta_au;
DROP TRIGGER IF EXISTS tr_lineaventa_validar_bi;
DROP TRIGGER IF EXISTS tr_lineaventa_descontar_stock_ai;
DROP TRIGGER IF EXISTS tr_lineacompra_validar_bi;
DROP TRIGGER IF EXISTS tr_lineacompra_sumar_stock_ai;
DROP TRIGGER IF EXISTS tr_movimiento_validar_bi;
DROP TRIGGER IF EXISTS tr_movimiento_descontar_stock_ai;

-- R.N.01, R.N.12
DELIMITER //
CREATE TRIGGER tr_empleado_no_proveedor_bi
BEFORE INSERT ON Empleados
FOR EACH ROW
BEGIN
    IF EXISTS (SELECT 1 FROM Proveedores WHERE usuarioId = NEW.usuarioId) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'R.N.01: un proveedor no puede ser empleado';
    END IF;
    IF TIMESTAMPDIFF(YEAR,
        (SELECT fechaNacimiento FROM Usuarios WHERE id = NEW.usuarioId),
        NEW.fechaAlta) < 16 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'R.N.12: el empleado debe tener al menos 16 años en su alta';
    END IF;
END//

-- R.N.01, R.N.12
CREATE TRIGGER tr_empleado_no_proveedor_bu
BEFORE UPDATE ON Empleados FOR EACH ROW
BEGIN
    IF EXISTS (SELECT 1 FROM Proveedores WHERE usuarioId = NEW.usuarioId) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'R.N.01: un proveedor no puede ser empleado';
    END IF;
    IF TIMESTAMPDIFF(YEAR,
        (SELECT fechaNacimiento FROM Usuarios WHERE id = NEW.usuarioId),
        NEW.fechaAlta) < 16 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'R.N.12: el empleado debe tener al menos 16 años en su alta';
    END IF;
END//

-- R.N.01
CREATE TRIGGER tr_proveedor_no_empleado_bi
BEFORE INSERT ON Proveedores FOR EACH ROW
BEGIN
    IF EXISTS (SELECT 1 FROM Empleados WHERE usuarioId = NEW.usuarioId) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'R.N.01: un empleado no puede ser proveedor';
    END IF;
END//

-- R.N.01
CREATE TRIGGER tr_proveedor_no_empleado_bu
BEFORE UPDATE ON Proveedores FOR EACH ROW
BEGIN
    IF EXISTS (SELECT 1 FROM Empleados WHERE usuarioId = NEW.usuarioId) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'R.N.01: un empleado no puede ser proveedor';
    END IF;
END//

-- R.N.04, R.N.09
CREATE TRIGGER tr_producto_validar_bu
BEFORE UPDATE ON Productos FOR EACH ROW
BEGIN
    DECLARE v_coste_max DECIMAL(10,2) DEFAULT 0;
    IF NEW.codigoBarras <> OLD.codigoBarras THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'R.N.04: el código de barras no se puede modificar';
    END IF;
    SELECT COALESCE(MAX(precioCoste), 0) INTO v_coste_max
      FROM LineasCompra WHERE productoId = OLD.id;
    IF NEW.precio <= v_coste_max THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'R.N.09: el precio de venta debe superar el coste registrado';
    END IF;
END//

-- R.F.05, R.F.10
CREATE TRIGGER tr_producto_auditoria_alerta_au
AFTER UPDATE ON Productos FOR EACH ROW
BEGIN
    IF NEW.precio <> OLD.precio THEN
        INSERT INTO HistorialPrecios (productoId, precioAnterior, precioNuevo)
        VALUES (NEW.id, OLD.precio, NEW.precio);
    END IF;
    IF OLD.stockActual > OLD.stockMinimo AND NEW.stockActual <= NEW.stockMinimo THEN
        INSERT INTO AlertasStock (productoId, stockDetectado)
        VALUES (NEW.id, NEW.stockActual);
    END IF;
END//

-- R.N.07, R.N.08
CREATE TRIGGER tr_lineaventa_validar_bi
BEFORE INSERT ON LineasVenta FOR EACH ROW
BEGIN
    DECLARE v_tipo VARCHAR(10);
    DECLARE v_stock DECIMAL(10,3);
    DECLARE v_precio DECIMAL(10,2);
    SELECT tipoVenta, stockActual, precio INTO v_tipo, v_stock, v_precio
      FROM Productos WHERE id = NEW.productoId FOR UPDATE;
    IF v_tipo = 'UNIDAD' AND NEW.cantidad <> FLOOR(NEW.cantidad) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'R.N.07: un producto por unidad requiere cantidad entera';
    END IF;
    IF v_stock < NEW.cantidad THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'R.N.08: stock insuficiente para la venta';
    END IF;
    IF NEW.precioUnitario IS NULL OR NEW.precioUnitario = 0 THEN
        SET NEW.precioUnitario = v_precio;
    END IF;
END//

-- R.F.03
CREATE TRIGGER tr_lineaventa_descontar_stock_ai
AFTER INSERT ON LineasVenta FOR EACH ROW
BEGIN
    UPDATE Productos SET stockActual = stockActual - NEW.cantidad WHERE id = NEW.productoId;
END//

-- R.N.09
CREATE TRIGGER tr_lineacompra_validar_bi
BEFORE INSERT ON LineasCompra FOR EACH ROW
BEGIN
    DECLARE v_precio DECIMAL(10,2);
    SELECT precio INTO v_precio FROM Productos WHERE id = NEW.productoId;
    IF NEW.precioCoste >= v_precio THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'R.N.09: el coste de compra debe ser menor que el precio de venta';
    END IF;
END//

-- R.F.02
CREATE TRIGGER tr_lineacompra_sumar_stock_ai
AFTER INSERT ON LineasCompra FOR EACH ROW
BEGIN
    UPDATE Productos SET stockActual = stockActual + NEW.cantidad WHERE id = NEW.productoId;
END//

-- R.N.08
CREATE TRIGGER tr_movimiento_validar_bi
BEFORE INSERT ON MovimientosInventario FOR EACH ROW
BEGIN
    DECLARE v_stock DECIMAL(10,3);
    SELECT stockActual INTO v_stock FROM Productos WHERE id = NEW.productoId FOR UPDATE;
    IF v_stock < NEW.cantidad THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'R.N.08: stock insuficiente para la merma o ajuste';
    END IF;
END//

-- R.F.04
CREATE TRIGGER tr_movimiento_descontar_stock_ai
AFTER INSERT ON MovimientosInventario FOR EACH ROW
BEGIN
    UPDATE Productos SET stockActual = stockActual - NEW.cantidad WHERE id = NEW.productoId;
END//
DELIMITER ;
