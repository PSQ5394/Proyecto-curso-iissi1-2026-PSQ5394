# Supermercado La Guadaíra

## Miembros del grupo

1. López Molina, Eva
2. Cerezo Berruezo, María
3. Martín Luna, Fernando
4. Delgado Gómez, Samuel

## 1. Introducción al problema

### 1.1 Descripción general

Supermercado La Guadaíra es un establecimiento de alimentación local. Actualmente, la gestión del inventario físico se realiza a papel y manualmente a ordenador en hojas de cálculo básicas, lo que provoca descuadres entre el stock real y el registrado, pérdida económica por productos caducados que no se detectan a tiempo y falta de agilidad en la reposición.

El objetivo del proyecto es diseñar un sistema de información centrado en la gestión del inventario que permita registrar entradas y salidas, manejar los distintos productos y facilitar la reposición y compra.

Alcance: Gestión de inventario físico, pedidos a proveedores, recepción de mercancía, ventas en caja y ajustes de mermas. No se incluye integración con tienda online.

### 1.2 Actores del sistema

- Internos (usuarios y roles):
    - Empleado: registra compras a proveedores, ventas en caja, y ajustes de inventario (mermas/caducidad).
- Externos:
    - Proveedor: suministra la mercancía (frescos, envasados, limpieza).
    - Cliente: realiza las compras en el establecimiento.

### 1.3 Localizaciones

Tienda física con mostrados y estanterías, y un pequeño almacén en el mismo local.

## 2. Glosario de términos

| Término | Definición |
|:--|:--|
| Ajuste por recuento | Movimiento de inventario que corrige el stock registrado cuando no coincide con el stock real contado en tienda o almacén. |
| Base imponible | Importe de una venta antes de aplicar el IVA. |
| Beneficio | Diferencia entre el importe obtenido por las ventas de un producto y su coste de compra. |
| Categoría | Agrupación de productos de la misma familia (por ejemplo, Lácteos o Frutas y verduras) que permite clasificarlos y buscarlos. |
| Cliente | Usuario que compra productos en la tienda. Una venta puede asociarse como máximo a un cliente. |
| Código de barras | Identificador único estándar para productos envasados. Tiene al menos 6 caracteres y no se puede modificar. |
| Compra | Pedido a un proveedor que, al recibirse, registra la entrada de mercancía en el inventario. |
| Empleado | Usuario que trabaja en la tienda, tiene salario y es el único que puede registrar ventas, compras y mermas. |
| IVA | Impuesto sobre el valor añadido que se aplica a cada producto (0 %, 4 %, 10 % o 21 %) y se desglosa en tickets y facturas. |
| Línea de compra | Cada producto incluido en una compra, con la cantidad o peso recibido y su precio de coste. |
| Línea de venta | Cada producto incluido en una venta, con la cantidad o peso vendido y su precio unitario. |
| Merma | Ajuste negativo de inventario provocado por caducidad, deterioro (fruta/verdura) o rotura. |
| Movimiento de inventario | Registro de cualquier cambio en el stock que no sea una venta o una compra: mermas y ajustes por recuento. |
| Perecedero | Producto con fecha de caducidad o que se deteriora con el tiempo, por lo que requiere control para evitar mermas. |
| Precio de coste | Precio unitario que paga el supermercado al proveedor por un producto. |
| Precio de venta | Precio unitario al que el supermercado vende un producto. Debe ser mayor que el precio de coste. |
| Producto | Artículo de venta. Puede ser perecedero o no, y venderse por unidades o a granel (peso). |
| Proveedor | Usuario externo que suministra mercancía al supermercado. No puede ser empleado a la vez. |
| Stock actual | Cantidad de un producto disponible en ese momento. No se puede vender ni mermar más de este valor. |
| Stock mínimo | Cantidad umbral que dispara una alerta para reponer un producto antes de que se agote. |
| Ticket | Justificante de una venta en caja con sus líneas, el desglose de IVA y el importe total. |
| Usuario | Persona registrada en el sistema con sus datos personales, email y contraseña. Puede ser cliente, empleado o proveedor. |
| Venta | Operación de cobro en caja realizada por un empleado, formada por una o varias líneas de venta. |
| Venta a granel | Producto cuyo stock y venta se cuantifica en kilogramos (decimales) en lugar de unidades enteras. |
| Venta por unidad | Producto que se vende en unidades enteras; no admite cantidades decimales. |

## 3. Objetivos (Requisitos generales)

- RG1 — Control de inventario y caducidades: Como empleado, quiero mantener actualizada la cantidad disponible de cada producto y saber si son perecederos, para evitar roturas de stock y controlar las mermas.
- RG2 — Registro de operaciones: Como empleado, quiero registrar compras a proveedores, ventas a clientes y ajustes, para tener la trazabilidad exacta de la mercancía.
- RG3 — Detección y gestión de alertas: Como empleado, quiero recibir listados de stock bajo, para planificar los pedidos a los proveedores.
- RG4 — Control de usuarios: Como empleado, quiero gestionar la información de todos los clientes, empleados y proveedores.

## 4. Catálogo de requisitos

### 4.1. Requisitos funcionales

#### R.F.01. Gestión de catálogo de productos

Como empleado del supermercado
quiero registrar el alta, baja y modificación de productos indicando si son perecederos y su tipo de venta (unidad o granel).
para mantener el catálogo del supermercado actualizado.

**Prueba de aceptación**
- Se comprueba que el nuevo producto queda registrado con su código de barras, nombre, precio, categoría, stock mínimo, stock actual, indicador de perecedero y tipo de venta.
- Se verifica que el sistema no permite modificar el código de barras de un producto una vez dado de alta.

#### R.F.02. Registro de compras y entradas de mercancía

Como empleado del supermercado
quiero registrar compras a proveedores, sus líneas de compra y que al confirmar el albarán el sistema sume automáticamente las unidades o kilos al stock actual
para aumentar el inventario disponible al recibir mercancía en el almacén.

**Prueba de aceptación**
- Se comprueba que al confirmar una línea de compra, el `stockActual` del producto se incrementa exactamente en la cantidad o peso recibido.
- Se verifica que la compra queda asociada a un empleado registrado y a un proveedor válido con su fecha y hora.

#### R.F.03. Paso por caja y registro de ventas

Como empleado del supermercado
quiero registrar ventas y líneas de venta introduciendo las unidades o el peso en kilos, y que al confirmar la operación el sistema descuente automáticamente dicha cantidad del stock actual
para reflejar las salidas reales de mercancía en el momento del cobro.

**Prueba de aceptación**
- Se comprueba que al confirmar la venta, el `stockActual` de cada artículo incluido en el ticket disminuye en la cantidad o peso vendido.
- Se verifica que el sistema permite introducir decimales si el producto es de tipo "Granel" y exige números enteros si es de tipo "Unidad".

#### R.F.04. Registro de mermas y ajustes de inventario

Como empleado del supermercado
quiero registrar ajustes de inventario (productos caducados, envases rotos, frescos deteriorados o descuadres de recuento) indicando el motivo y la cantidad
para descontar las pérdidas y cuadrar el inventario físico con el registrado en el sistema.

**Prueba de aceptación**
- Se comprueba que el ajuste queda registrado con su fecha, tipo de merma, motivo, empleado responsable, producto y cantidad.
- Se verifica que el `stockActual` del producto se actualiza automáticamente tras registrar la merma o el recuento.

#### R.F.05. Listado de productos con stock bajo

Como empleado del supermercado
quiero generar automáticamente un listado de productos cuya cantidad o peso actual sea menor o igual que su stock mínimo
para detectar roturas de stock y planificar a tiempo los pedidos a los proveedores locales.

**Prueba de aceptación**
- Se comprueba que el listado muestra únicamente aquellos productos donde `stockActual` es menor o igual a `stockMinimo`.
- Se verifica que al reponer un producto mediante una compra y superar el umbral mínimo, dicho producto desaparece del listado de alertas.

#### R.F.06. Consulta de ventas y compras con filtros

Como empleado del supermercado
quiero consultar el historial de ventas de cada cliente y las compras realizadas a cada proveedor filtrando por fecha o empleado
para revisar las operaciones realizadas y detectar posibles errores o irregularidades en caja.

**Prueba de aceptación**
- Se comprueba que al filtrar por un cliente concreto se listan únicamente sus tickets de compra con su fecha, hora, importe y cajero.
- Se verifica que al filtrar por un proveedor se muestran todos los albaranes de entrada asociados a dicho distribuidor.

#### R.F.07. Consulta de importe de ventas y cálculo de beneficio

Como empleado del supermercado
quiero consultar el importe total de cada venta y calcular el beneficio unitario de cada producto (diferencia entre precio de venta y coste de compra)
para llevar un control financiero preciso y analizar la rentabilidad del negocio.

**Prueba de aceptación**
- Se comprueba que el importe total de una venta coincide con la suma de `cantidad * precioUnitario` de todas sus líneas de venta.
- Se verifica que el beneficio unitario mostrado equivale a la diferencia entre el precio de venta actual y el precio unitario de compra al proveedor.
- Se debe aplicar la regla de negocio R.N.09.

#### R.F.08. Clasificación y búsqueda de productos

Como empleado del supermercado
quiero consultar cada producto filtrando por su nombre, categoría y si es perecedero o no
para saber en todo momento de qué variedad disponemos en tienda y priorizar la salida de productos frescos.

**Prueba de aceptación**
- Se comprueba que al filtrar por una categoría (ej. Lácteos, Frutería, Limpieza) solo se devuelven productos pertenecientes a ella.
- Se verifica que el filtro de productos perecederos muestra exclusivamente aquellos artículos con el atributo `perecedero` activo.

#### R.F.09. Generación de facturas y tickets con desglose de IVA

Como empleado del supermercado
quiero obtener el desglose final de una venta con el precio base imponible y el precio total con el IVA incluido
para entregar el ticket detallado e informar al cliente del importe total que debe abonar.

**Prueba de aceptación**
- Se comprueba que el sistema calcula y muestra por separado la base imponible, el porcentaje de IVA aplicado y el total final del ticket.
- Se verifica que los importes mostrados están redondeados correctamente a dos decimales.

#### R.F.10. Actualización de precio de productos

Como empleado del supermercado
quiero actualizar el precio de venta unitario de un producto por un nuevo valor dado
para mantener actualizados los precios del catálogo frente a variaciones del mercado.

**Prueba de aceptación**
- Se comprueba que el nuevo precio queda guardado en la ficha del producto y se aplica a las ventas posteriores sin alterar el precio histórico de ventas pasadas.
- Se debe aplicar la regla de negocio R.N.05.
- Se debe aplicar la regla de negocio R.N.09.

#### R.F.11. Gestión y control de usuarios

Como empleado del supermercado
quiero dar de alta y gestionar la información de empleados, clientes y proveedores
para mantener controlados los accesos al sistema y los actores vinculados a las operaciones de la tienda.

**Prueba de aceptación**
- Se comprueba que el usuario se registra con sus datos personales y el rol asignado correctamente.

---

#### 4.1.1. Requisitos de información

##### RG1-RI-01 — Información de artículos

Como empleado del supermercado,
quiero que el sistema almacene por producto:
- código de barras (o referencia interna)
- nombre
- precio de venta
- IVA aplicable (0 %, 4 %, 10 % o 21 %)
- categoría (Lácteos, Frutas y verduras, Bebidas…)
- stockMínimo
- stockActual
- perecedero (booleano)
- tipoVenta (Unidad o Granel)
para poder identificar, clasificar y controlar el stock y la caducidad de cada artículo.

##### RG2-RI-02 — Movimientos de inventario (Mermas y ajustes)

Como empleado del supermercado,
quiero registrar cada movimiento de ajuste con:
- fecha
- tipo de movimiento (Merma por caducidad, merma por rotura, deterioro de frescos o ajuste por recuento)
- cantidad (aceptando decimales para productos al peso)
- motivo
- empleado que registra el movimiento
- producto
para tener historial de pérdidas y auditoría del inventario físico.

##### RG2-RI-03 — Ventas y líneas de venta

Como empleado del supermercado,
quiero que el sistema guarde las ventas con:
- fecha y hora
- empleado que cobra la venta
- cliente al que se le realiza la venta (opcional: si el cliente no se identifica, la venta queda sin cliente asociado)
y las líneas de venta con:
- producto vendido
- cantidad o peso vendido
- precio unitario
para actualizar el stock en tiempo real y vincular tickets o devoluciones.

##### RG2-RI-04 — Compras

Como empleado del supermercado,
quiero que el sistema guarde las compras con:
- fecha y hora
- empleado que realiza la recepción de la compra
- proveedor al que se le realiza la compra
y las líneas de compra con:
- producto comprado
- cantidad o peso comprado
- precio unitario de coste
para llevar el control de las entradas de mercancía y los costes de aprovisionamiento.

##### RG4-RI-05 — Usuarios

Como empleado del supermercado,
quiero que el sistema almacene información sobre cada persona vinculada a la tienda:
- nombre
- apellidos
- fecha de nacimiento
- teléfono
- email
- contraseña

Cada usuario puede ser cliente, empleado y/o proveedor (nunca empleado y proveedor a la vez), y según su tipo almacena además la información de los requisitos RG4-RI-06 a RG4-RI-08,
para controlar quién puede acceder al sistema y gestionar sus datos.

##### RG4-RI-06 — Clientes

Como empleado del supermercado,
quiero distinguir a los clientes como el tipo específico de persona que realiza compras en el establecimiento,
para poder registrar las ventas asociadas a ellos y gestionar correctamente su historial de tickets.

##### RG4-RI-07 — Empleados

Como empleado del supermercado,
quiero identificar a los empleados como las personas que realizan operaciones internas (ventas en caja, compras a proveedores y ajustes de mermas), almacenando de cada uno:
- salario
- fecha de alta en la empresa
para controlar qué trabajador ejecuta cada acción y garantizar la trazabilidad de los movimientos.

##### RG4-RI-08 — Proveedores

Como empleado del supermercado,
quiero reconocer a los proveedores como usuarios que suministran productos de alimentación y limpieza, almacenando de cada uno:
- nombre de la empresa
- CIF
para poder registrar las compras, asociarlas a un distribuidor concreto y mantener el control del inventario.

---

#### 4.1.2. Reglas de negocio

##### R.N.01. Incompatibilidad de roles

Una persona registrada en el sistema puede ser empleado, cliente o proveedor, pero no puede tener asignados los roles de empleado y proveedor simultáneamente para evitar conflictos de intereses.
- **Casos positivos:** Se registra un nuevo usuario con un único rol (ej. empleado), o un empleado que también es cliente, y el sistema acepta la operación.
- **Casos negativos:** Se intenta registrar un usuario asignándole a la vez los roles de proveedor y empleado, y el sistema rechaza la operación.

##### R.N.02. Salario solo si es empleado

Si una persona registrada no tiene el rol de empleado, no puede tener asignado un salario, diferenciando así entre trabajadores internos y actores externos (clientes o proveedores).
- **Casos positivos:** A un nuevo empleado se le asigna un salario mensual y el sistema lo registra correctamente.
- **Casos negativos:** Se intenta asignar un salario a un cliente o a un proveedor y el sistema impide la operación.

##### R.N.03. Caracteres de la contraseña de usuario

La contraseña establecida para cualquier usuario del sistema no puede tener una longitud superior a 10 caracteres.
- **Casos positivos:** Un usuario establece su contraseña con 8 caracteres y el sistema lo permite.
- **Casos negativos:** Un usuario intenta crear una contraseña con 11 caracteres y el sistema rechaza la operación.

##### R.N.04. Código de barras de al menos 6 caracteres e inmutable

El código de barras o referencia interna de cada producto debe tener al menos 6 caracteres y no se puede modificar una vez creado el artículo para evitar confusiones de identificación y trazabilidad.
- **Casos positivos:** El sistema acepta y fija permanentemente el código de barras de un producto compuesto por 8 caracteres en el momento de su creación.
- **Casos negativos:** Se intenta registrar un producto con un código de 5 caracteres o menos, o se intenta modificar el código de un producto ya existente, y el sistema rechaza la acción.

##### R.N.05. Precio unitario de producto mayor que 0

El precio unitario de un producto (tanto de venta al público como de compra a proveedor) debe ser estrictamente mayor que 0.
- **Casos positivos:** Se registra un producto con un precio unitario de 1.50 euros y el sistema acepta la operación.
- **Casos negativos:** Se intenta registrar un producto con un precio igual a 0 o negativo y el sistema rechaza la operación.

##### R.N.06. Cantidad en un movimiento de inventario mayor que 0

La cantidad o peso introducido al registrar una merma o ajuste de inventario debe ser estrictamente mayor que 0 para evitar movimientos vacíos o incoherentes.
- **Casos positivos:** Se registra un ajuste de merma por caducidad con una cantidad de 10 unidades (o 2.5 kilos) y el sistema permite la operación.
- **Casos negativos:** Se intenta realizar un ajuste de inventario con una cantidad igual a 0 o negativa y el sistema no lo permite.

##### R.N.07. Control de venta a granel frente a unidades y límite de cantidad

En cada línea de venta, la cantidad comprada de un mismo producto debe ser mayor que 0 y no puede superar las 100 unidades o kilos (para evitar compras masivas destinadas a reventa). Además, solo se permiten cantidades decimales si el producto tiene `tipoVenta` igual a "Granel", exigiendo valores enteros si es de tipo "Unidad".
- **Casos positivos:** El sistema valida una venta de 1.25 kilos de un producto a granel (ej. manzanas) o de 4 unidades exactas de un producto por unidad (ej. leche) habiendo stock suficiente.
- **Casos negativos:** Se intenta vender 1.5 unidades de un producto de tipo "Unidad", o se intentan vender 120 unidades de un mismo artículo, y el sistema rechaza automáticamente la operación.

##### R.N.08. Evitar salidas de productos sin stock disponible

No se permite confirmar una venta ni registrar una merma de salida si la cantidad o peso solicitado supera el `stockActual` disponible de ese producto.
- **Casos positivos:** El sistema valida una venta de 10 unidades de un producto cuyo stock actual es de 50 unidades.
- **Casos negativos:** La venta de 60 unidades de un producto se rechaza automáticamente porque excede su stock actual de 50 unidades.

##### R.N.09. Evitar pérdidas económicas

Los productos deben venderse al público a un precio unitario mayor que el precio al que se compraron al proveedor para garantizar el margen comercial y evitar pérdidas económicas.
- **Casos positivos:** Un producto se compra al proveedor por 2.00 euros la unidad y se vende en el supermercado por 2.60 euros.
- **Casos negativos:** El sistema bloquea la operación si el empleado intenta establecer un precio de venta de 1.80 euros para un producto que se ha comprado al proveedor por 2.00 euros.

##### R.N.10. Solo empleados registran operaciones internas

Las ventas, compras a proveedores y ajustes de mermas solo pueden ser registrados por un usuario que posea el rol de empleado para evitar modificaciones de actores externos en el sistema.
- **Casos positivos:** Un empleado crea una venta o registra una merma y el sistema guarda la operación correctamente.
- **Casos negativos:** Un proveedor o un cliente intenta registrar una venta o un ajuste de inventario y el sistema deniega la operación.

##### R.N.11. Ventas exclusivas a clientes

Una venta en caja solo se le puede asociar a una persona que tenga asignado el rol de cliente, y como máximo a uno. Si el cliente no se identifica, la venta se registra sin cliente asociado.
- **Casos positivos:** Un cliente realiza una compra en el supermercado y el sistema registra la venta a su nombre correctamente.
- **Casos negativos:** El sistema impide que se asigne una venta a una persona registrada únicamente con el rol de proveedor.

##### R.N.12. Contratación solo a mayores de 16 años

Ningún empleado puede ser contratado ni dado de alta como trabajador en el sistema si su edad es menor a 16 años en su fecha de alta, cumpliendo así con los requisitos legales laborales.
- **Casos positivos:** Se inserta un nuevo registro de un empleado con una edad mayor o igual a 16 años y el sistema lo registra correctamente.
- **Casos negativos:** Se intenta registrar un nuevo empleado con una edad menor a 16 años y el sistema rechaza la acción mostrando un mensaje de error.

---

### 4.2. Mapa de historias de usuario (opcional)

| Actividad (Épica) | Gestión de Catálogo (RG1) | Movimientos de Stock (RG2) | Alertas y Consultas (RG3) | Gestión de Usuarios (RG4) |
| :--- | :--- | :--- | :--- | :--- |
| **Release 1 (MVP)** | R.F.01. Gestión de catálogo<br>RG1-RI-01. Info artículos | R.F.02. Registro compras<br>R.F.03. Paso por caja (Ventas)<br>RG2-RI-03 / RG2-RI-04 | R.F.05. Listado stock bajo | R.F.11. Gestión de usuarios<br>RG4-RI-05 a RG4-RI-08 |
| **Release 2** | R.F.10. Actualizar precios<br>R.F.08. Clasificación y filtros | R.F.04. Registro de mermas<br>RG2-RI-02. Movimientos | R.F.06. Consulta y filtros<br>R.F.09. Desglose IVA tickets | R.N.F.01. Control de acceso |
| **Release 3** | | | R.F.07. Cálculo de beneficio y rentabilidad | |

---

### 4.3. Requisitos no funcionales (opcional)

**R.N.F. 01. Control de acceso y seguridad**
Como empleado del supermercado
quiero que el acceso al sistema se realice mediante usuario (email) y contraseña
para garantizar que solo los empleados con permisos puedan dar de alta productos, cobrar en caja o registrar mermas.


## 5. Modelo conceptual

### 5.1. Diagramas de clases UML

<img width="1000" alt="Diagrama de clases UML" src="modeladoConceptualUltimo.jpg" />

Los datos específicos de los subtipos se completan con la información de requisitos: `Empleado` almacena salario y fecha de alta, y `Proveedor` almacena nombre de empresa y CIF.

### 5.2. Escenarios de prueba

<img width="900" alt="Escenario 1" src="img/escenario1.png" />

#### Escenario 1 (positivo): venta en caja de un producto por unidad y otro a granel

La empleada e1 cobra al cliente c1 4 briks de leche (tipo unidad, 1.10 €) y 1.25 kg de manzanas (tipo granel, 2.40 €/kg). Hay stock suficiente de los dos productos, así que la venta se registra con un importe total de 7.40 €. El stock de la leche baja de 50 a 46 y el de las manzanas de 35.5 a 34.25.
Se cumplen R.N.05, R.N.07, R.N.08, R.N.10 y R.N.11.

<img width="900" alt="Escenario 2" src="img/escenario2.png" />

#### Escenario 2 (negativo): venta que incumple R.N.07, R.N.08 y R.N.11

Se intenta registrar una venta asociada al proveedor pr1 en lugar de a un cliente, lo que incumple R.N.11. Además, una línea vende 1.5 unidades de leche, que es de tipo unidad (R.N.07), y otra pide 60 botellas de agua cuando solo quedan 50 en stock (R.N.08). El sistema rechaza la venta.

## 6. Matrices de trazabilidad

<img width="1100" alt="Matriz de trazabilidad" src="img/matriz_trazabilidad.png" />

## 7. Modelo relacional en 3FN

El modelo relacional se ha obtenido transformando las clases y asociaciones del modelo conceptual. Las claves ajenas representan las asociaciones entre tablas. Las claves alternativas se indican como UNIQUE.

Usuarios(id, nombre, apellidos, fechaNacimiento, telefono, email, contrasena).
PK: id. Clave alternativa: email.

Empleados(id, salario, fechaAlta, usuarioId).
PK: id. Clave alternativa: usuarioId. FK: usuarioId → Usuarios(id).

Clientes(id, usuarioId).
PK: id. Clave alternativa: usuarioId. FK: usuarioId → Usuarios(id).

Proveedores(id, nombreEmpresa, cif, usuarioId).
PK: id. Claves alternativas: cif y usuarioId. FK: usuarioId → Usuarios(id).

Categorias(id, nombre).
PK: id. Clave alternativa: nombre.

Productos(id, codigoBarras, nombre, precio, IVA, stockMinimo, stockActual, perecedero, tipoVenta, categoriaId).
PK: id. Clave alternativa: codigoBarras. FK: categoriaId → Categorias(id).

Ventas(id, fechaHora, empleadoId, clienteId).
PK: id. FK: empleadoId → Empleados(id). FK opcional: clienteId → Clientes(id), que puede ser NULL cuando la venta es anónima.

LineasVenta(id, cantidad, precioUnitario, ventaId, productoId).
PK: id. Clave alternativa: (ventaId, productoId). FKs: ventaId → Ventas(id) y productoId → Productos(id).

Para el desglose de R.F.09 se considera que `precioUnitario` incluye el IVA. La base imponible se obtiene dividiendo el importe de la línea entre `1 + IVA/100`, y el IVA como diferencia entre el importe total y la base imponible.

Compras(id, fechaHora, empleadoId, proveedorId).
PK: id. FKs: empleadoId → Empleados(id) y proveedorId → Proveedores(id).

LineasCompra(id, cantidad, precioCoste, compraId, productoId).
PK: id. Clave alternativa: (compraId, productoId). FKs: compraId → Compras(id) y productoId → Productos(id).

MovimientosInventario(id, fecha, tipo, cantidad, motivo, empleadoId, productoId).
PK: id. FKs: empleadoId → Empleados(id) y productoId → Productos(id).

Las dos relaciones siguientes son auxiliares y se utilizan para guardar información generada por los triggers:

HistorialPrecios(id, productoId, precioAnterior, precioNuevo, fecha).
PK: id. FK: productoId → Productos(id).

AlertasStock(id, productoId, stockDetectado, fecha).
PK: id. FK: productoId → Productos(id).

El atributo `categoria` del modelo conceptual se representa mediante la relación `Categorias`, que centraliza los nombres de las categorías. Los importes derivados, como el total de una venta y el beneficio unitario, se calculan mediante funciones y no se almacenan como datos redundantes.

Las relaciones están diseñadas en tercera forma normal.

### 7.1.  Justificación de la estrategia de transformación de jerarquías

La jerarquía de Usuario se ha transformado mediante una tabla para la superclase y una tabla para cada subtipo. Los datos comunes se guardan en Usuarios, mientras que los datos específicos se almacenan en Empleados, Clientes o Proveedores.

Cada tabla de subtipo tiene su propia clave primaria (id) y un atributo usuarioId único que referencia a Usuarios(id). Así, cada registro de un subtipo corresponde a un único usuario y un usuario no puede aparecer más de una vez en la misma tabla de subtipo.

La jerarquía es solapada: una misma persona puede ser, por ejemplo, cliente y empleado. La regla de negocio R.N.01 impide que una persona sea empleado y proveedor simultáneamente; esta incompatibilidad se comprueba mediante triggers.

El modelo conceptual considera que la jerarquía es completa, es decir, que todo usuario debe pertenecer al menos a un subtipo. El esquema SQL actual no garantiza por sí solo esta condición si se inserta directamente en Usuarios. El procedimiento P_AltaEmpleado crea conjuntamente el usuario y el empleado, pero para garantizar la totalidad también habría que controlar de la misma manera las altas de clientes y proveedores, o modificar la restricción del modelo conceptual.

### 8. Matriz de trazabilidad MC/SQL:

La matriz relaciona los elementos del modelo conceptual con las tablas, consultas, rutinas y restricciones del modelo SQL. Se consideran también las restricciones declarativas definidas en `CREATE TABLE`.

#### 8.1. Elementos del modelo conceptual y su implementación SQL

| Elemento del modelo conceptual | Tablas SQL | Consultas, vistas o rutinas | Restricciones y triggers relacionados |
|:--|:--|:--|:--|
| Usuario y jerarquía Usuario–Empleado/Cliente/Proveedor | `Usuarios`, `Empleados`, `Clientes`, `Proveedores` | `P_AltaEmpleado` | FKs `fk_empleados_usuario`, `fk_clientes_usuario`, `fk_proveedores_usuario`; triggers de R.N.01 y R.N.12; salario almacenado solo en `Empleados` (R.N.02) |
| Categoría y Producto | `Categorias`, `Productos` | `V_ProductosStockBajo`, `V_BeneficioProductos`; consultas de búsqueda de productos | FK `fk_productos_categoria`; checks de R.N.04, R.N.05, IVA y stocks; triggers de precio e historial |
| Venta, asociación con Empleado y asociación opcional con Cliente | `Ventas` | `V_ImporteVentas`, `V_TicketsDesgloseIVA`; consultas de ventas por cliente; `P_RegistrarVenta`; `F_CalcularTotalVenta` | FKs `fk_ventas_empleado` y `fk_ventas_cliente`; esta última admite `NULL` para ventas anónimas (R.N.10 y R.N.11) |
| Asociación Venta–LíneaVenta y Producto–LíneaVenta | `LineasVenta` | Detalle de líneas de un ticket | FKs `fk_lineaventa_venta`, `fk_lineaventa_producto`; `uq_lineaventa`; check de cantidad y trigger de validación y descuento de stock (R.N.07 y R.N.08; R.F.03) |
| Compra, asociación con Empleado y asociación con Proveedor | `Compras` | Consulta de compras por proveedor | FKs `fk_compras_empleado`, `fk_compras_proveedor` (R.N.10) |
| Asociación Compra–LíneaCompra y Producto–LíneaCompra | `LineasCompra` | Consulta de coste de compras; `F_CalcularBeneficioUnitario` | FKs `fk_lineacompra_compra`, `fk_lineacompra_producto`; `uq_lineacompra`; check de cantidad y precio; trigger de R.N.09 y trigger que suma el stock (R.F.02) |
| Movimiento de inventario y asociaciones con Empleado y Producto | `MovimientosInventario` | Consulta del historial de movimientos; `P_RegistrarMerma` | FKs `fk_movimientos_empleado`, `fk_movimientos_producto`; check de cantidad; triggers que validan stock y descuentan la cantidad (R.N.06, R.N.08 y R.N.10; R.F.04) |
| Historial de precios (tabla auxiliar) | `HistorialPrecios` | Se consulta por producto | FK `fk_historial_producto`; `tr_producto_auditoria_alerta_au` registra cambios de precio (R.F.10) |
| Alertas de stock (tabla auxiliar) | `AlertasStock` | `V_ProductosStockBajo`; `P_ListaReposicion` | FK `fk_alertas_producto`; `tr_producto_auditoria_alerta_au` registra el cruce del umbral de stock (R.F.05) |

#### 8.2. Reglas de negocio y elementos SQL que las implementan

| Regla de negocio | Implementación SQL |
|:--|:--|
| R.N.01. Incompatibilidad Empleado–Proveedor | `tr_empleado_no_proveedor_bi`, `tr_empleado_no_proveedor_bu`, `tr_proveedor_no_empleado_bi` y `tr_proveedor_no_empleado_bu`. |
| R.N.02. Salario solo si es empleado | El atributo `salario` solo existe en `Empleados`; `ck_empleados_salario` exige además un valor mayor que cero. |
| R.N.03. Longitud de contraseña | `rn03_contrasena`, `CHECK` de `Usuarios`. |
| R.N.04. Código de barras mínimo e inmutable | `rn04_codigo_longitud`, `CHECK` de `Productos`, y `tr_producto_validar_bu` para impedir su modificación. |
| R.N.05. Precio unitario mayor que cero | `rn05_precio_venta`, `rn05_precio_lineaventa` y `rn05_precio_coste`. |
| R.N.06. Cantidad de movimiento mayor que cero | `rn06_cantidad_movimiento`, `CHECK` de `MovimientosInventario`. |
| R.N.07. Cantidad de venta válida y unidades enteras | `rn07_cantidad`, `CHECK` de `LineasVenta`, y `tr_lineaventa_validar_bi`, que exige cantidades enteras para productos `UNIDAD`. |
| R.N.08. No vender ni mermar más stock del disponible | `rn08_stock_no_negativo` y los triggers `tr_lineaventa_validar_bi` y `tr_movimiento_validar_bi`; los triggers posteriores descuentan las cantidades aceptadas. |
| R.N.09. Precio de venta superior al coste | `tr_lineacompra_validar_bi` comprueba el coste de cada compra; `tr_producto_validar_bu` comprueba el precio al modificar el producto. |
| R.N.10. Operaciones internas registradas por empleados | Las FKs de `Ventas`, `Compras` y `MovimientosInventario` apuntan a `Empleados`. |
| R.N.11. Venta asociada solo a clientes | `fk_ventas_cliente` referencia `Clientes(id)` y permite `NULL` cuando el cliente no se identifica. |
| R.N.12. Contratación a partir de los 16 años | `tr_empleado_no_proveedor_bi` y `tr_empleado_no_proveedor_bu` comprueban la edad en la fecha de alta. |

#### 8.3. Requisitos funcionales y consultas o rutinas SQL

| Requisito funcional | Elementos SQL relacionados |
|:--|:--|
| R.F.01. Gestión del catálogo | Tabla `Productos`, tabla `Categorias` y restricciones de producto. |
| R.F.02. Registro de compras | `Compras`, `LineasCompra` y `tr_lineacompra_sumar_stock_ai`. |
| R.F.03. Registro de ventas | `Ventas`, `LineasVenta`, `P_RegistrarVenta` y triggers de validación y descuento de stock. El procedimiento recibe las líneas de la venta en un JSON y registra todas en una única transacción. |
| R.F.04. Mermas y ajustes | `MovimientosInventario`, `P_RegistrarMerma` y triggers de validación y descuento de stock. |
| R.F.05. Productos con stock bajo | `V_ProductosStockBajo`, `AlertasStock` y `P_ListaReposicion`, que utiliza un cursor. |
| R.F.06. Consultas de ventas y compras | Consultas de ejemplo parametrizables mediante variables de sesión para cliente/proveedor, empleado y fechas en `src/3.scripts_cursores_consultas.sql`. |
| R.F.07. Importe y beneficio | `F_CalcularTotalVenta`, `F_CalcularBeneficioUnitario`, `V_ImporteVentas` y `V_BeneficioProductos`. |
| R.F.08. Clasificación y búsqueda | Consultas de ejemplo por categoría, productos perecederos y nombre. |
| R.F.09. Ticket con desglose de IVA | `V_TicketsDesgloseIVA` y consulta del ticket, con base imponible, porcentaje e importe de IVA, total por tipo impositivo y total de la venta. |
| R.F.10. Actualización del precio | `P_ActualizarPrecioProducto`, `HistorialPrecios` y `tr_producto_auditoria_alerta_au`. |
| R.F.11. Alta de usuarios y empleados | `P_AltaEmpleado` inserta el usuario y el empleado en una transacción. No hay procedimientos equivalentes para dar de alta clientes o proveedores. |

## 9. Scripts

Los scripts de creación y poblado se encuentran en `src/` y se ejecutan en este orden:

1. [Creación de tablas y restricciones](src/1.scripts_tablas_restricciones.sql)
2. [Creación de funciones y procedimientos](src/2.scripts_funciones_procedimientos.sql)
3. [Cursores, vistas y consultas](src/3.scripts_cursores_consultas.sql)
4. [Creación de triggers](src/4.scripts_triggers.sql)
5. [Inserción de datos de prueba](src/5.script_poblado_tablas.sql)

Los ficheros [pruebas negativas](src/pruebas_negativas.sql) y [pruebas de procedimientos](src/pruebas_procedimientos.sql) son auxiliares y se ejecutan sentencia por sentencia, ya que algunas operaciones deben producir errores.



