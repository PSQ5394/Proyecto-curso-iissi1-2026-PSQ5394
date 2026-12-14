USE supermercado;

DROP FUNCTION IF EXISTS F_CalcularTotalVenta;
DROP FUNCTION IF EXISTS F_CalcularBeneficioUnitario;

DELIMITER //

-- R.F.07
CREATE FUNCTION F_CalcularTotalVenta(p_ventaId INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_total DECIMAL(10,2) DEFAULT 0.00;

    SELECT COALESCE(ROUND(SUM(cantidad * precioUnitario), 2), 0.00)
      INTO v_total
      FROM LineasVenta
     WHERE ventaId = p_ventaId;

    RETURN v_total;
END//

-- R.F.07
CREATE FUNCTION F_CalcularBeneficioUnitario(p_productoId INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_pvp DECIMAL(10,2) DEFAULT 0.00;
    DECLARE v_coste DECIMAL(10,2) DEFAULT 0.00;

    SELECT precio INTO v_pvp
      FROM Productos
     WHERE id = p_productoId;

    SELECT COALESCE(lc.precioCoste, 0.00) INTO v_coste
      FROM LineasCompra lc
      JOIN Compras c ON lc.compraId = c.id
     WHERE lc.productoId = p_productoId
     ORDER BY c.fechaHora DESC, lc.id DESC
     LIMIT 1;

    RETURN ROUND(v_pvp - v_coste, 2);
END//

DELIMITER ;

DROP PROCEDURE IF EXISTS P_ConsultarVentas;
DROP PROCEDURE IF EXISTS P_ConsultarCompras;
DROP PROCEDURE IF EXISTS P_BuscarProductos;
DROP PROCEDURE IF EXISTS P_ActualizarPrecioProducto;
DROP PROCEDURE IF EXISTS P_RegistrarVenta;
DROP PROCEDURE IF EXISTS P_AltaEmpleado;
DROP PROCEDURE IF EXISTS P_RegistrarMerma;

DELIMITER //

-- R.F.03
CREATE PROCEDURE P_RegistrarVenta(
    IN  p_empleadoId  INT,
    IN  p_clienteId   INT,
    IN  p_productoId  INT,
    IN  p_cantidad    DECIMAL(6,3),
    OUT p_ventaId     INT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    INSERT INTO Ventas (empleadoId, clienteId)
    VALUES (p_empleadoId, p_clienteId);
    SET p_ventaId = LAST_INSERT_ID();

    INSERT INTO LineasVenta (cantidad, precioUnitario, ventaId, productoId)
    VALUES (p_cantidad, 0, p_ventaId, p_productoId);

    COMMIT;
END//

-- R.F.11
CREATE PROCEDURE P_AltaEmpleado(
    IN  p_nombre           VARCHAR(50),
    IN  p_apellidos        VARCHAR(100),
    IN  p_fechaNacimiento  DATE,
    IN  p_telefono         VARCHAR(15),
    IN  p_email            VARCHAR(100),
    IN  p_contrasena       VARCHAR(50),
    IN  p_salario          DECIMAL(10,2),
    IN  p_fechaAlta        DATE,
    OUT p_empleadoId       INT
)
BEGIN
    DECLARE v_usuarioId INT;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    INSERT INTO Usuarios (nombre, apellidos, fechaNacimiento, telefono, email, contrasena)
    VALUES (p_nombre, p_apellidos, p_fechaNacimiento, p_telefono, p_email, p_contrasena);
    SET v_usuarioId = LAST_INSERT_ID();

    INSERT INTO Empleados (salario, fechaAlta, usuarioId)
    VALUES (p_salario, p_fechaAlta, v_usuarioId);
    SET p_empleadoId = LAST_INSERT_ID();

    COMMIT;
END//

-- R.F.04
CREATE PROCEDURE P_RegistrarMerma(
    IN p_empleadoId  INT,
    IN p_productoId  INT,
    IN p_tipo        VARCHAR(20),
    IN p_cantidad    DECIMAL(10,3),
    IN p_motivo      VARCHAR(255)
)
BEGIN
    INSERT INTO MovimientosInventario (tipo, cantidad, motivo, empleadoId, productoId)
    VALUES (p_tipo, p_cantidad, p_motivo, p_empleadoId, p_productoId);

    SELECT nombre AS producto, stockActual AS stockRestante
      FROM Productos
     WHERE id = p_productoId;
END//

-- R.F.10
CREATE PROCEDURE P_ActualizarPrecioProducto(
    IN p_productoId   INT,
    IN p_nuevoPrecio  DECIMAL(10,2)
)
BEGIN
    UPDATE Productos
       SET precio = p_nuevoPrecio
     WHERE id = p_productoId;
END//

DELIMITER ;
