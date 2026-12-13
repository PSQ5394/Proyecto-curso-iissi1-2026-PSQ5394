CREATE DATABASE IF NOT EXISTS supermercado
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE supermercado;

DROP TABLE IF EXISTS MovimientosInventario;
DROP TABLE IF EXISTS LineasCompra;
DROP TABLE IF EXISTS Compras;
DROP TABLE IF EXISTS LineasVenta;
DROP TABLE IF EXISTS Ventas;
DROP TABLE IF EXISTS AlertasStock;
DROP TABLE IF EXISTS HistorialPrecios;
DROP TABLE IF EXISTS Productos;
DROP TABLE IF EXISTS Categorias;
DROP TABLE IF EXISTS Proveedores;
DROP TABLE IF EXISTS Clientes;
DROP TABLE IF EXISTS Empleados;
DROP TABLE IF EXISTS Usuarios;

-- R.N.03
CREATE TABLE Usuarios (
    id               INT PRIMARY KEY AUTO_INCREMENT,
    nombre           VARCHAR(50)  NOT NULL,
    apellidos        VARCHAR(100) NOT NULL,
    fechaNacimiento  DATE         NOT NULL,
    telefono         VARCHAR(15),
    email            VARCHAR(100) UNIQUE NOT NULL,
    contrasena       VARCHAR(50)  NOT NULL,
    CONSTRAINT rn03_contrasena CHECK (CHAR_LENGTH(contrasena) <= 10),
    CONSTRAINT ck_usuarios_email CHECK (email LIKE '%_@_%._%')
);

-- R.N.01, R.N.02, R.N.12
CREATE TABLE Empleados (
    id         INT PRIMARY KEY AUTO_INCREMENT,
    salario    DECIMAL(10,2) NOT NULL,
    fechaAlta  DATE NOT NULL,
    usuarioId  INT UNIQUE NOT NULL,
    CONSTRAINT ck_empleados_salario CHECK (salario > 0),
    CONSTRAINT fk_empleados_usuario FOREIGN KEY (usuarioId) REFERENCES Usuarios(id)
       ON DELETE CASCADE
       ON UPDATE CASCADE
);

CREATE TABLE Clientes (
    id         INT PRIMARY KEY AUTO_INCREMENT,
    usuarioId  INT UNIQUE NOT NULL,
    CONSTRAINT fk_clientes_usuario FOREIGN KEY (usuarioId) REFERENCES Usuarios(id)
       ON DELETE CASCADE
       ON UPDATE CASCADE
);

-- R.N.01
CREATE TABLE Proveedores (
    id             INT PRIMARY KEY AUTO_INCREMENT,
    nombreEmpresa  VARCHAR(100) NOT NULL,
    cif            VARCHAR(9) UNIQUE NOT NULL,
    usuarioId      INT UNIQUE NOT NULL,
    CONSTRAINT fk_proveedores_usuario FOREIGN KEY (usuarioId) REFERENCES Usuarios(id)
       ON DELETE CASCADE
       ON UPDATE CASCADE
);

CREATE TABLE Categorias (
    id      INT PRIMARY KEY AUTO_INCREMENT,
    nombre  VARCHAR(50) UNIQUE NOT NULL
);

-- R.N.04, R.N.05, R.N.08, R.N.09
CREATE TABLE Productos (
    id            INT PRIMARY KEY AUTO_INCREMENT,
    codigoBarras  VARCHAR(20) UNIQUE NOT NULL,
    nombre        VARCHAR(100)  NOT NULL,
    precio        DECIMAL(10,2) NOT NULL,
    IVA           DECIMAL(4,2)  NOT NULL DEFAULT 21.00,
    stockMinimo   DECIMAL(10,3) NOT NULL DEFAULT 0,
    stockActual   DECIMAL(10,3) NOT NULL DEFAULT 0,
    perecedero    BOOLEAN       NOT NULL DEFAULT FALSE,
    tipoVenta     ENUM('UNIDAD','GRANEL') NOT NULL DEFAULT 'UNIDAD',
    categoriaId   INT NOT NULL,
    CONSTRAINT rn04_codigo_longitud   CHECK (CHAR_LENGTH(codigoBarras) >= 6),
    CONSTRAINT rn05_precio_venta      CHECK (precio > 0),
    CONSTRAINT ck_productos_iva       CHECK (iva IN (0, 4, 10, 21)),
    CONSTRAINT ck_productos_stockmin  CHECK (stockMinimo >= 0),
    CONSTRAINT rn08_stock_no_negativo CHECK (stockActual >= 0),
    CONSTRAINT fk_productos_categoria FOREIGN KEY (categoriaId) REFERENCES Categorias(id)
       ON DELETE RESTRICT
       ON UPDATE CASCADE
);

-- R.N.10, R.N.11
CREATE TABLE Ventas (
    id          INT PRIMARY KEY AUTO_INCREMENT,
    fechaHora   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    empleadoId  INT NOT NULL,
    clienteId   INT,
    CONSTRAINT fk_ventas_empleado FOREIGN KEY (empleadoId) REFERENCES Empleados(id)
       ON DELETE RESTRICT
       ON UPDATE CASCADE,
    CONSTRAINT fk_ventas_cliente FOREIGN KEY (clienteId) REFERENCES Clientes(id)
       ON DELETE SET NULL
       ON UPDATE CASCADE
);

-- R.N.05, R.N.07, R.N.08
CREATE TABLE LineasVenta (
    id              INT PRIMARY KEY AUTO_INCREMENT,
    cantidad        DECIMAL(6,3)  NOT NULL,
    precioUnitario  DECIMAL(10,2) NOT NULL DEFAULT 0,
    ventaId         INT NOT NULL,
    productoId      INT NOT NULL,
    CONSTRAINT uq_lineaventa UNIQUE (ventaId, productoId),
    CONSTRAINT rn07_cantidad CHECK (cantidad > 0 AND cantidad <= 100),
    CONSTRAINT rn05_precio_lineaventa CHECK (precioUnitario > 0),
    CONSTRAINT fk_lineaventa_venta FOREIGN KEY (ventaId) REFERENCES Ventas(id)
       ON DELETE CASCADE
       ON UPDATE CASCADE,
    CONSTRAINT fk_lineaventa_producto FOREIGN KEY (productoId) REFERENCES Productos(id)
       ON DELETE RESTRICT
       ON UPDATE CASCADE
);

-- R.N.10
CREATE TABLE Compras (
    id           INT PRIMARY KEY AUTO_INCREMENT,
    fechaHora    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    empleadoId   INT NOT NULL,
    proveedorId  INT NOT NULL,
    CONSTRAINT fk_compras_empleado FOREIGN KEY (empleadoId) REFERENCES Empleados(id)
       ON DELETE RESTRICT
       ON UPDATE CASCADE,
    CONSTRAINT fk_compras_proveedor FOREIGN KEY (proveedorId) REFERENCES Proveedores(id)
       ON DELETE RESTRICT
       ON UPDATE CASCADE
);

-- R.N.05, R.N.09
CREATE TABLE LineasCompra (
    id           INT PRIMARY KEY AUTO_INCREMENT,
    cantidad     DECIMAL(10,3) NOT NULL,
    precioCoste  DECIMAL(10,2) NOT NULL,
    compraId     INT NOT NULL,
    productoId   INT NOT NULL,
    CONSTRAINT uq_lineacompra UNIQUE (compraId, productoId),
    CONSTRAINT ck_lineacompra_cantidad CHECK (cantidad > 0),
    CONSTRAINT rn05_precio_coste CHECK (precioCoste > 0),
    CONSTRAINT fk_lineacompra_compra FOREIGN KEY (compraId) REFERENCES Compras(id)
       ON DELETE CASCADE
       ON UPDATE CASCADE,
    CONSTRAINT fk_lineacompra_producto FOREIGN KEY (productoId) REFERENCES Productos(id)
       ON DELETE RESTRICT
       ON UPDATE CASCADE
);

-- R.N.06, R.N.08, R.N.10
CREATE TABLE MovimientosInventario (
    id          INT PRIMARY KEY AUTO_INCREMENT,
    fecha       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    tipo        ENUM('MERMA_CADUCIDAD','MERMA_ROTURA','DETERIORO_FRESCOS','AJUSTE_RECUENTO') NOT NULL,
    cantidad    DECIMAL(10,3) NOT NULL,
    motivo      VARCHAR(255),
    empleadoId  INT NOT NULL,
    productoId  INT NOT NULL,
    CONSTRAINT rn06_cantidad_movimiento CHECK (cantidad > 0),
    CONSTRAINT fk_movimientos_empleado FOREIGN KEY (empleadoId) REFERENCES Empleados(id)
       ON DELETE RESTRICT
       ON UPDATE CASCADE,
    CONSTRAINT fk_movimientos_producto FOREIGN KEY (productoId) REFERENCES Productos(id)
       ON DELETE RESTRICT
       ON UPDATE CASCADE
);

-- R.F.10
CREATE TABLE HistorialPrecios (
    id              INT PRIMARY KEY AUTO_INCREMENT,
    productoId      INT NOT NULL,
    precioAnterior  DECIMAL(10,2) NOT NULL,
    precioNuevo     DECIMAL(10,2) NOT NULL,
    fecha           DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_historial_producto FOREIGN KEY (productoId) REFERENCES Productos(id)
       ON DELETE RESTRICT
       ON UPDATE CASCADE
);

-- R.F.05
CREATE TABLE AlertasStock (
    id              INT PRIMARY KEY AUTO_INCREMENT,
    productoId      INT NOT NULL,
    stockDetectado  DECIMAL(10,3) NOT NULL,
    fecha           DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_alertas_producto FOREIGN KEY (productoId) REFERENCES Productos(id)
       ON DELETE RESTRICT
       ON UPDATE CASCADE
);
