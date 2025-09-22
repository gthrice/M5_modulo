## Crear tablas

-- Tabla de productos
CREATE TABLE Productos
(
  ID_producto                  INT          NOT NULL COMMENT 'PK',
  nombre_producto              VARCHAR (20) NOT NULL,
  descripcion_producto         TEXT         NOT NULL,
  precio_producto              DECIMAL      NOT NULL,
  cantidad_inventario_producto INT          NOT NULL,
  ID_transaccion               INT          NOT NULL COMMENT 'PK',
  ID_transaccion               INT          NOT NULL COMMENT 'PK',
  PRIMARY KEY (ID_producto)
);

-- Tabla de proveedores
CREATE TABLE Proveedores
(
  ID_proveedor        INT     NOT NULL COMMENT 'PK',
  nombre_proveedor    VARCHAR NOT NULL,
  direccion_proveedor VARCHAR NOT NULL,
  telefono_proveedor  VARCHAR NOT NULL,
  email_proveedor     VARCHAR NOT NULL,
  PRIMARY KEY (ID_proveedor)
);

-- Tabla de transacciones
CREATE TABLE Transacciones
(
  ID_transaccion       INT     NOT NULL COMMENT 'PK',
  tipo_transaccion     VARCHAR NOT NULL,
  fecha_transaccion    DATE    NOT NULL,
  cantidad_transaccion INT     NOT NULL,
  ID_producto          INT     NOT NULL COMMENT 'PK',
  ID_proveedor         INT     NOT NULL COMMENT 'PK',
  PRIMARY KEY (ID_transaccion)
);

-- Claves foráneas
ALTER TABLE Transacciones
  ADD CONSTRAINT FK_Productos_TO_Transacciones
    FOREIGN KEY (ID_producto)
    REFERENCES Productos (ID_producto);

ALTER TABLE Transacciones
  ADD CONSTRAINT FK_Proveedores_TO_Transacciones
    FOREIGN KEY (ID_proveedor)
    REFERENCES Proveedores (ID_proveedor);

## Insertar datos de ejemplo

-- Datos de productos
INSERT INTO Productos (ID_producto, nombre_producto, descripcion_producto, precio_producto, cantidad_inventario_producto, ID_transaccion) VALUES
(1, 'Laptop', 'Laptop de alta gama', 1500.00, 10, 1),
(2, 'Smartphone', 'Smartphone con pantalla OLED', 800.00, 20, 2),
(3, 'Tablet', 'Tablet para uso educativo', 300.00, 15, 3),
(4, 'Monitor', 'Monitor 4K de 27 pulgadas', 400.00, 8, 4),
(5, 'Teclado', 'Teclado mecánico RGB', 100.00, 25, 5);

-- Datos de proveedores
INSERT INTO Proveedores (ID_proveedor, nombre_proveedor, direccion_proveedor, telefono_proveedor, email_proveedor) VALUES
(1, 'Tech Supplies Co.', '123 Tech St, Silicon Valley, CA', '555-1234', 'contact@techsupplies.com'),
(2, 'Gadgets R Us', '456 Gadget Ave, Tech City, CA', '555-5678', 'info@gadgetsareus.com'),
(3, 'Office Solutions Inc.', '789 Office Blvd, Business Park, CA', '555-9012', 'sales@officesolutions.com'),
(4, 'ElectroWorld', '321 Electro Rd, Innovation Hub, CA', '555-3456', 'support@electroworld.com'),
(5, 'Digital Depot', '654 Digital Ln, Startup Village, CA', '555-7890', 'info@digitaldepot.com');

-- Datos de transacciones
INSERT INTO Transacciones (ID_transaccion, tipo_transaccion, fecha_transaccion, cantidad_transaccion, ID_producto, ID_proveedor) VALUES
(1, 'venta', '2023-01-15', 5, 1, 1),
(2, 'compra', '2023-01-16', 10, 2, 2),
(3, 'venta', '2023-01-17', 3, 3, 3),
(4, 'compra', '2023-01-18', 2, 4, 4),
(5, 'venta', '2023-01-19', 8, 5, 5);


### 3. Consultas Básicas


--todos los productos disponibles en el inventario
SELECT * FROM Productos;

-- Recupera todos los proveedores que suministran productos específicos.
SELECT * FROM Proveedores WHERE ID_proveedor = 2;

--Consulta las transacciones realizadas en una fecha específica.
SELECT * FROM Transacciones WHERE fecha_transaccion = '2023-01-16';

-- Realiza consultas de selección con funciones de agrupación, como `COUNT()` y `SUM()`, para calcular el número total de productos vendidos o el valor total de las compras.

-- Total de productos vendidos
SELECT COUNT(*) FROM Transacciones WHERE tipo_transaccion = 'venta';

-- Valor total de las compras
SELECT SUM(cantidad_transaccion) FROM Transacciones WHERE tipo_transaccion = 'compra';







### 4. Manipulación de Datos (DML)



-- Actualiza la cantidad de inventario de un producto después de una venta o compra.
-
UPDATE Productos
SET cantidad_inventario_producto = cantidad_inventario_producto - 3
WHERE ID_producto = 2;

-- Elimina un producto del inventario si ya no está disponible.
DELETE FROM Productos WHERE ID_producto = 5;










### 5. Transacciones SQL



-- Ejemplo de transacción para registrar una compra de productos

START TRANSACTION;

-- Registrar la nueva transacción de compra
INSERT INTO Transacciones (ID_transaccion, tipo_transaccion, fecha_transaccion, cantidad_transaccion, ID_producto, ID_proveedor) 
VALUES (6, 'compra', '2023-01-20', 15, 1, 1);

-- Actualizar el inventario del producto (aumentar cantidad por compra)
UPDATE Productos 
SET cantidad_inventario_producto = cantidad_inventario_producto + 15 
WHERE ID_producto = 1;

-- Si todo está correcto, confirmar los cambios
COMMIT;

-- En caso de error, usar ROLLBACK para deshacer cambios
-- ROLLBACK;

-- Ejemplo con manejo de errores y AUTOCOMMIT
SET AUTOCOMMIT = 0; -- Desactivar AUTOCOMMIT para control manual

START TRANSACTION;

-- Intentar registrar otra compra
INSERT INTO Transacciones (ID_transaccion, tipo_transaccion, fecha_transaccion, cantidad_transaccion, ID_producto, ID_proveedor) 
VALUES (7, 'compra', '2023-01-21', 5, 2, 2);

-- Verificar si el producto existe antes de actualizar
UPDATE Productos 
SET cantidad_inventario_producto = cantidad_inventario_producto + 5 
WHERE ID_producto = 2 AND ID_producto IS NOT NULL;

-- Si la actualización afectó algún registro, confirmar
-- Si no, hacer ROLLBACK
COMMIT;

-- Reactivar AUTOCOMMIT
SET AUTOCOMMIT = 1;




### 6. Consultas Complejas

-- Total de ventas de un producto durante el mes anterior (enero 2023)
SELECT p.nombre_producto, SUM(t.cantidad_transaccion) as total_vendido
FROM Productos p
INNER JOIN Transacciones t ON p.ID_producto = t.ID_producto
WHERE t.tipo_transaccion = 'venta' 
  AND t.fecha_transaccion BETWEEN '2023-01-01' AND '2023-01-31'
GROUP BY p.ID_producto, p.nombre_producto;

-- Información relacionada entre productos, proveedores y transacciones usando INNER JOIN
SELECT p.nombre_producto, pr.nombre_proveedor, t.tipo_transaccion, t.cantidad_transaccion, t.fecha_transaccion
FROM Productos p
INNER JOIN Transacciones t ON p.ID_producto = t.ID_producto
INNER JOIN Proveedores pr ON t.ID_proveedor = pr.ID_proveedor
ORDER BY t.fecha_transaccion;

-- Información usando LEFT JOIN (incluye productos sin transacciones)
SELECT p.nombre_producto, t.tipo_transaccion, t.cantidad_transaccion
FROM Productos p
LEFT JOIN Transacciones t ON p.ID_producto = t.ID_producto;

-- Productos que NO se han vendido en enero 2023 (subconsulta)
SELECT nombre_producto, cantidad_inventario_producto
FROM Productos
WHERE ID_producto NOT IN (
    SELECT DISTINCT ID_producto
    FROM Transacciones
    WHERE tipo_transaccion = 'venta'
      AND fecha_transaccion BETWEEN '2023-01-01' AND '2023-01-31'
);

### 7. Normalización y Desnormalización

-- Las tablas están normalizadas hasta 3NF:
-- 1NF: Cada celda contiene un solo valor
-- 2NF: No hay dependencias parciales de la clave primaria
-- 3NF: No hay dependencias transitivas

-- Ejemplo de cómo podríamos desnormalizar para mejorar rendimiento:
-- Agregar columna nombre_proveedor en Transacciones para evitar JOINs frecuentes
-- ALTER TABLE Transacciones ADD COLUMN nombre_proveedor VARCHAR(100);

### 8. Manejo de Restricciones

-- Restricciones para garantizar datos válidos
ALTER TABLE Productos 
ADD CONSTRAINT chk_precio_positivo 
CHECK (precio_producto > 0);

ALTER TABLE Productos 
ADD CONSTRAINT chk_inventario_no_negativo 
CHECK (cantidad_inventario_producto >= 0);

ALTER TABLE Transacciones 
ADD CONSTRAINT chk_cantidad_positiva 
CHECK (cantidad_transaccion > 0);

ALTER TABLE Transacciones 
ADD CONSTRAINT chk_tipo_valido 
CHECK (tipo_transaccion IN ('compra', 'venta'));

-- Restricción de fecha (no puede ser futura)
ALTER TABLE Transacciones 
ADD CONSTRAINT chk_fecha_valida 
CHECK (fecha_transaccion <= CURDATE());
