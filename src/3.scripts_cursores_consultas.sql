USE supermercado;

-- R.F.05
CREATE OR REPLACE VIEW V_ProductosStockBajo AS
SELECT
    p.id AS productoId,
    p.codigoBarras,
    p.nombre AS producto,
    c.nombre AS categoria,
    p.stockActual,
    p.stockMinimo,
    (p.stockMinimo - p.stockActual) AS deficitReposicion,
    p.tipoVenta
FROM Productos p
JOIN Categorias c ON p.categoriaId = c.id
WHERE p.stockActual <= p.stockMinimo
ORDER BY deficitReposicion DESC;

-- R.F.07
CREATE OR REPLACE VIEW V_ImporteVentas AS
SELECT
    v.id AS ventaId,
    v.fechaHora,
    CONCAT(ue.nombre, ' ', ue.apellidos) AS empleado,
    COALESCE(CONCAT(uc.nombre, ' ', uc.apellidos), 'Cliente anónimo') AS cliente,
    F_CalcularTotalVenta(v.id) AS importeTotal
FROM Ventas v
JOIN Empleados e ON v.empleadoId = e.id
JOIN Usuarios ue ON e.usuarioId = ue.id
LEFT JOIN Clientes cl ON v.clienteId = cl.id
LEFT JOIN Usuarios uc ON cl.usuarioId = uc.id;

-- R.F.07
CREATE OR REPLACE VIEW V_BeneficioProductos AS
SELECT
    p.id AS productoId,
    p.codigoBarras,
    p.nombre AS producto,
    c.nombre AS categoria,
    p.precio AS precioVentaActual,
    F_CalcularBeneficioUnitario(p.id) AS beneficioUnitario
FROM Productos p
JOIN Categorias c ON p.categoriaId = c.id;

-- R.F.09. Se considera que precioUnitario incluye el IVA.
CREATE OR REPLACE VIEW V_TicketsDesgloseIVA AS
SELECT porTipo.ventaId,
       porTipo.porcentajeIVA,
       porTipo.baseImponible,
       porTipo.importeIVA,
       porTipo.totalConIVA,
       total.totalTicketConIVA
FROM (
    SELECT lv.ventaId,
           p.IVA AS porcentajeIVA,
           ROUND(SUM(ROUND(
               lv.cantidad * lv.precioUnitario / (1 + p.IVA / 100), 2
           )), 2) AS baseImponible,
           ROUND(
               SUM(ROUND(lv.cantidad * lv.precioUnitario, 2))
               - SUM(ROUND(
                   lv.cantidad * lv.precioUnitario / (1 + p.IVA / 100), 2
               )),
               2
           ) AS importeIVA,
           ROUND(SUM(ROUND(lv.cantidad * lv.precioUnitario, 2)), 2) AS totalConIVA
    FROM LineasVenta lv
    JOIN Productos p ON p.id = lv.productoId
    GROUP BY lv.ventaId, p.IVA
) porTipo
JOIN (
    SELECT ventaId,
           ROUND(SUM(ROUND(cantidad * precioUnitario, 2)), 2) AS totalTicketConIVA
    FROM LineasVenta
    GROUP BY ventaId
) total ON total.ventaId = porTipo.ventaId;

-- R.F.05
SELECT * FROM V_ProductosStockBajo;

-- R.F.07
SELECT * FROM V_ImporteVentas ORDER BY fechaHora DESC;

-- R.F.07
SELECT * FROM V_BeneficioProductos ORDER BY beneficioUnitario DESC;

-- R.F.06
-- Asigna NULL a un filtro para ignorarlo.
SET @clienteId = 1;
SET @empleadoId = NULL;
SET @fechaDesde = NULL;
SET @fechaHasta = NULL;

SELECT v.id AS ventaId,
       v.fechaHora,
       CONCAT(ue.nombre, ' ', ue.apellidos) AS cajero,
       F_CalcularTotalVenta(v.id) AS importeTotal
FROM Ventas v
JOIN Empleados e ON v.empleadoId = e.id
JOIN Usuarios ue ON e.usuarioId = ue.id
WHERE (@clienteId IS NULL OR v.clienteId = @clienteId)
  AND (@empleadoId IS NULL OR v.empleadoId = @empleadoId)
  AND (@fechaDesde IS NULL OR v.fechaHora >= @fechaDesde)
  AND (@fechaHasta IS NULL OR v.fechaHora < DATE_ADD(@fechaHasta, INTERVAL 1 DAY))
ORDER BY v.fechaHora DESC;

-- R.F.06
-- Asigna NULL a un filtro para ignorarlo.
SET @proveedorId = 1;
SET @empleadoId = NULL;
SET @fechaDesde = NULL;
SET @fechaHasta = NULL;

SELECT co.id AS compraId,
       co.fechaHora,
       pr.nombreEmpresa AS proveedor,
       CONCAT(ue.nombre, ' ', ue.apellidos) AS empleadoReceptor,
       ROUND(SUM(lc.cantidad * lc.precioCoste), 2) AS costeTotal
FROM Compras co
JOIN Proveedores pr ON co.proveedorId = pr.id
JOIN Empleados e ON co.empleadoId = e.id
JOIN Usuarios ue ON e.usuarioId = ue.id
JOIN LineasCompra lc ON co.id = lc.compraId
WHERE (@proveedorId IS NULL OR co.proveedorId = @proveedorId)
  AND (@empleadoId IS NULL OR co.empleadoId = @empleadoId)
  AND (@fechaDesde IS NULL OR co.fechaHora >= @fechaDesde)
  AND (@fechaHasta IS NULL OR co.fechaHora < DATE_ADD(@fechaHasta, INTERVAL 1 DAY))
GROUP BY co.id, co.fechaHora, pr.nombreEmpresa, empleadoReceptor
ORDER BY co.fechaHora DESC;

-- R.F.08
SELECT p.id, p.nombre, c.nombre AS categoria, p.precio, p.stockActual
FROM Productos p
JOIN Categorias c ON p.categoriaId = c.id
WHERE p.categoriaId = 1
  AND p.perecedero = TRUE
ORDER BY p.nombre;

-- R.F.08
SELECT p.id, p.nombre, c.nombre AS categoria, p.precio
FROM Productos p
JOIN Categorias c ON p.categoriaId = c.id
WHERE p.nombre LIKE '%leche%';

-- R.F.09
SELECT ventaId,
       porcentajeIVA,
       baseImponible,
       importeIVA,
       totalConIVA,
       totalTicketConIVA
FROM V_TicketsDesgloseIVA
WHERE ventaId = 1
ORDER BY porcentajeIVA;

-- R.F.04
SELECT
    m.id,
    m.fecha,
    m.tipo,
    p.nombre AS producto,
    m.cantidad,
    m.motivo,
    CONCAT(u.nombre, ' ', u.apellidos) AS empleadoResponsable
FROM MovimientosInventario m
JOIN Productos p ON m.productoId = p.id
JOIN Empleados e ON m.empleadoId = e.id
JOIN Usuarios u ON e.usuarioId = u.id
ORDER BY m.fecha DESC;

-- R.F.05
DROP PROCEDURE IF EXISTS P_ListaReposicion;

DELIMITER //
CREATE PROCEDURE P_ListaReposicion()
BEGIN
    DECLARE v_fin        BOOLEAN DEFAULT FALSE;
    DECLARE v_id         INT;
    DECLARE v_nombre     VARCHAR(100);
    DECLARE v_stock      DECIMAL(10,3);
    DECLARE v_minimo     DECIMAL(10,3);
    DECLARE v_tipo       VARCHAR(10);
    DECLARE v_pedir      DECIMAL(10,3);

    DECLARE c_stock_bajo CURSOR FOR
        SELECT id, nombre, stockActual, stockMinimo, tipoVenta
          FROM Productos
         WHERE stockActual <= stockMinimo
         ORDER BY nombre;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_fin = TRUE;

    DROP TEMPORARY TABLE IF EXISTS tmp_reposicion;
    CREATE TEMPORARY TABLE tmp_reposicion (
        productoId     INT,
        producto       VARCHAR(100),
        stockActual    DECIMAL(10,3),
        stockMinimo    DECIMAL(10,3),
        cantidadPedir  DECIMAL(10,3)
    );

    OPEN c_stock_bajo;
    bucle: LOOP
        FETCH c_stock_bajo INTO v_id, v_nombre, v_stock, v_minimo, v_tipo;
        IF v_fin THEN
            LEAVE bucle;
        END IF;

        SET v_pedir = (v_minimo * 2) - v_stock;
        IF v_tipo = 'UNIDAD' THEN
            SET v_pedir = CEIL(v_pedir);
        END IF;

        INSERT INTO tmp_reposicion
        VALUES (v_id, v_nombre, v_stock, v_minimo, v_pedir);
    END LOOP;
    CLOSE c_stock_bajo;

    SELECT * FROM tmp_reposicion;
    DROP TEMPORARY TABLE tmp_reposicion;
END//
DELIMITER ;

-- R.F.05
CALL P_ListaReposicion();
