--Actividad SQL DML DDL

--Realice scripts para realizar las siguientes tareas:


--1. Crear las tablas del diagrama

DROP TABLE IF EXISTS facturas;
DROP TABLE IF EXISTS detalle_facturas;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS existencias;

-- Tabla 1: facturas 
CREATE TABLE facturas ( 
id SERIAL PRIMARY KEY,
rut_comprador VARCHAR(12) NOT NULL, 
rut_vendedor VARCHAR(12) NOT NULL
); 

--4. Insertar 5 facturas
INSERT INTO facturas (rut_comprador, rut_vendedor) VALUES --SE INSERTAN 5 RUT COMPRADOR DISTINTOS
('12333444-6', '77567765-6'),
('13455654-7', '77567765-6'),
('15678876-8', '77567765-6'),
('11876543-2', '78987654-3'),
('17865123-4', '78987654-3')

-- Tabla 2: detalle_facturas -- 
CREATE TABLE detalle_facturas ( 
id SERIAL PRIMARY KEY,
id_producto INTEGER NOT NULL, 
id_factura INTEGER NOT NULL
);


--FACTURA 1--
INSERT INTO detalle_facturas (id_producto, id_factura) VALUES
(1, 100),
(3, 100),
(5, 100),
(6, 100),
(8, 100)

-- FACTURA 2--
INSERT INTO detalle_facturas (id_producto, id_factura) VALUES
(2, 101),
(4, 101),
(7, 101)

-- FACTURA 3--
INSERT INTO detalle_facturas (id_producto, id_factura) VALUES
(10, 102),
(9, 102),
(6, 102)

--FACTURA 4--
INSERT INTO detalle_facturas (id_producto, id_factura) VALUES
(2, 103),
(4, 103),
(9, 103),
(7, 103),
(10, 103)

--FACTURA 5--
INSERT INTO detalle_facturas (id_producto, id_factura) VALUES
(3, 104),
(4, 104),
(6, 104)


-- Tabla 3: productos -- 
CREATE TABLE productos ( 
id SERIAL PRIMARY KEY,
nombre VARCHAR(255) NOT NULL,
descripcion VARCHAR(255) NOT NULL
);


--2. Insertar 10 productos
INSERT INTO productos (nombre, descripcion) VALUES
('MacBook Air de 15 pulgadas', 'Pantalla Liquid Retina, Chip M4, 16GB RAM, 2TB'),
('iPad Air', 'Pantalla Liquid Retina, Chip M3, Cámara gran angular de 12 MP'),
('iPhone 17 Pro', '6,9 pulgadas, Pantalla Super Retina XDR, Chip A19 Pro'),
('Watch Ultra 3', 'Caja de titanio de 49 mm, Chip S10, App ECG16'),
('AirPods Max', 'Cancelación Activa de Ruido nivel pro, Smart Case'),
('AirPods Pro 3', 'Audio Adaptativo, modo Ambiente16'),
('iMac Chip M4', 'Pantalla Retina 4.5K, Chip M4, 6 puertos'),
('Mac Pro', 'Chip M4, CPU de 10 a 14 núcleos, De 16 GB a 64 GB'),
('Mac mini', 'Chip M4 , 3 Thunderbolt, 2 USB-C, HDMI, Gigabit Ethernet, entrada para audífonos'),
('MacBook Pro', 'Chip M4 de Apple, 18 horas de batería, 2 Thunderbolt, 4 (USB-C), MagSafe')


-- Tabla 4: existencias -- 
CREATE TABLE existencias ( 
id SERIAL PRIMARY KEY,
id_producto INTEGER NOT NULL UNIQUE,
cantidad INTEGER NOT NULL DEFAULT 0,
precio INTEGER NOT NULL,
pesoKg NUMERIC(10,2),
FOREIGN KEY (id_producto) REFERENCES productos(id) ON DELETE CASCADE
);

--3. Insertar existencias para todos los productos
INSERT INTO existencias (id_producto, cantidad, precio, pesoKg) VALUES
(1, 10, 99990, 1.24),
(2, 15, 69990, 0.462),
(3, 10, 89990, 0.177),
(4, 15, 39990, 0.062),
(5, 10, 29990, 0.384),
(6, 8,  15990, 0.045),
(7, 15, 159990, 4.42),
(8, 20, 129990, 16.80),
(9, 25, 59990, 0.67),
(10, 20, 69990, 1.37)


--Creando consultas--

--6. Actualizar todas las existencias con cantidad 10
UPDATE exitencias SET cantidad = 10;

7. Agregar la columna fecha a facturas
ALTER TABLE facturas ADD fecha DATE;


8. Actualizar el nuevo campo fecha con diferentes datos para cada
factura
UPDATE facturas SET fecha = '2026-02-05' WHERE id = 1;
UPDATE facturas SET fecha = '2026-02-06' WHERE id = 2;
UPDATE facturas SET fecha = '2026-02-07' WHERE id = 3;
UPDATE facturas SET fecha = '2026-02-08' WHERE id = 4;
UPDATE facturas SET fecha = '2026-02-10' WHERE id = 5;

9. Eliminar la columna pesoKg de existencias
ALTER TABLE existencias DROP COLUMN pesoKg;

10. Consultar una factura en particular junto a su detalle, el nombre de
cada producto y su precio
SELECT 
    f.id AS id_factura,
    f.rut_comprador,
    p.nombre AS productos,
    e.precio
FROM facturas f
INNER JOIN detalle_facturas df ON f.id = df.id_factura
INNER JOIN productos p ON df.id_producto = p.id
INNER JOIN existencias e ON p.id = e.id_producto
WHERE f.id = 3; 

11. Consultar el valor final de una factura
SELECT 
    f.id AS nro_factura,
    f.rut_comprador,
    SUM(e.precio) AS valor_total
FROM facturas f
INNER JOIN detalle_facturas df ON f.id = df.id_factura
INNER JOIN productos p ON df.id_producto = p.id
INNER JOIN existencias e ON p.id = e.id_producto
WHERE f.id = 2
GROUP BY f.id, f.rut_comprador;

12. Eliminar todos los productos
DELETE FROM productos

