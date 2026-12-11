--ESTRUCTURA DE LA BASE--

create database capstone_project;

create table clientes (
id_cliente serial primary key not null,
nombre varchar (50) not null,
apellido varchar (50) not null,
email varchar (100) unique not null check (email like '%@%'),
ciudad varchar (50),
telefono varchar (30)
);

create table productos (
id_producto serial primary key not null,
nombre varchar (100) not null,
categoria varchar (30) check (categoria in(
'monitores',
'perifericos',
'memorias',
'procesadores',
'fuentes de poder',
'tarjetas de video',
'Sin categorizar'
)),
precio numeric not null check (precio >0),
stock int not null check (stock >=0)
);

create table pedidos(
id_pedido serial primary key not null,
id_cliente int not null,
id_producto int not null,
cantidad int not null check (cantidad >0),
fecha_pedido date not null,
descuento numeric check (descuento >=0),
foreign key (id_cliente) references clientes (id_cliente),
foreign key (id_producto) references productos (id_producto)
);

--INSERTS--

-- Dentro de los inserts hay valores nulos a propósito para despues manejarlos con coalesce

INSERT INTO clientes (nombre, apellido, email, ciudad, telefono)
VALUES
('Juan', 'Perez', 'juan.perez@gmail.com', 'Buenos Aires', '1123456789'),
('Maria', 'Gomez', 'maria.gomez@gmail.com', 'Cordoba', '3514567890'),
('Lucas', 'Fernandez', 'lucas.fernandez@gmail.com', 'Rosario', NULL),
('Sofia', 'Martinez', 'sofia.martinez@gmail.com', 'Mendoza', '2611234567'),
('Martin', 'Lopez', 'martin.lopez@gmail.com', NULL, '3812345678'),
('Camila', 'Diaz', 'camila.diaz@gmail.com', 'Tucuman', NULL),
('Nicolas', 'Torres', 'nicolas.torres@gmail.com', 'Buenos Aires', '1145678901'),
('Valentina', 'Romero', 'valentina.romero@gmail.com', 'Cordoba', '3517894561'),
('Mateo', 'Alvarez', 'mateo.alvarez@gmail.com', NULL, NULL),
('Lucia', 'Ruiz', 'lucia.ruiz@gmail.com', 'Rosario', '3412345678'),
('Agustin', 'Sanchez', 'agustin.sanchez@gmail.com', 'Mendoza', '2617894561'),
('Julieta', 'Ramirez', 'julieta.ramirez@gmail.com', 'Tucuman', '3819876543'),
('Tomas', 'Acosta', 'tomas.acosta@gmail.com', 'Buenos Aires', NULL),
('Florencia', 'Benitez', 'florencia.benitez@gmail.com', 'Cordoba', '3511239876'),
('Benjamin', 'Herrera', 'benjamin.herrera@gmail.com', NULL, '3816543210'),
('Martina', 'Castro', 'martina.castro@gmail.com', 'Rosario', '3419876543'),
('Santiago', 'Ortiz', 'santiago.ortiz@gmail.com', 'Mendoza', NULL),
('Victoria', 'Medina', 'victoria.medina@gmail.com', 'Tucuman', '3814567890'),
('Joaquin', 'Suarez', 'joaquin.suarez@gmail.com', 'Buenos Aires', '1122223333'),
('Abril', 'Molina', 'abril.molina@gmail.com', 'Cordoba', NULL),
('Facundo', 'Silva', 'facundo.silva@gmail.com', 'Rosario', '3415556666'),
('Carolina', 'Rojas', 'carolina.rojas@gmail.com', NULL, '3817778888'),
('Franco', 'Vega', 'franco.vega@gmail.com', 'Mendoza', '2615554444'),
('Micaela', 'Cabrera', 'micaela.cabrera@gmail.com', 'Tucuman', NULL),
('Emiliano', 'Navarro', 'emiliano.navarro@gmail.com', 'Buenos Aires', '1144445555');


INSERT INTO productos (nombre, categoria, precio, stock)
VALUES
('Monitor Samsung 24', 'monitores', 220000, 15),
('Monitor LG 27', 'monitores', 310000, 10),
('Mouse Logitech G203', 'perifericos', 35000, 40),
('Teclado Redragon Kumara', 'perifericos', 65000, 25),
('Memoria RAM Kingston 16GB', 'memorias', 85000, 30),
('SSD Kingston 1TB', 'memorias', 110000, 20),
('Procesador Ryzen 5 5600', 'procesadores', 190000, 12),
('Procesador Ryzen 7 5700X', 'procesadores', 280000, 8),
('Fuente Corsair 650W', 'fuentes de poder', 125000, 14),
('Fuente Thermaltake 750W', 'fuentes de poder', 165000, 9),
('RTX 4060 8GB', 'tarjetas de video', 520000, 6),
('RX 7600 8GB', 'tarjetas de video', 480000, 5),
('Webcam Logitech C920', NULL, 95000, 18),
('Auriculares HyperX Cloud', NULL, 145000, 11),
('Disco SSD 500GB', NULL, 75000, 22);


INSERT INTO pedidos (id_cliente, id_producto, cantidad, fecha_pedido, descuento)
VALUES
(1, 1, 2, '2026-01-05', 10000),
(2, 3, 1, '2026-01-08', NULL),
(3, 7, 1, '2026-01-12', 5000),
(4, 11, 1, '2026-01-18', 20000),
(5, 2, 2, '2026-01-25', NULL),
(1, 4, 2, '2026-02-03', 5000),
(6, 5, 2, '2026-02-07', NULL),
(7, 8, 1, '2026-02-11', 15000),
(8, 10, 1, '2026-02-16', 10000),
(9, 3, 3, '2026-02-22', NULL),
(10, 6, 2, '2026-03-02', 10000),
(11, 12, 1, '2026-03-06', NULL),
(12, 1, 1, '2026-03-10', 5000),
(13, 7, 2, '2026-03-14', 15000),
(14, 11, 1, '2026-03-20', NULL),
(15, 9, 2, '2026-03-26', 10000),
(2, 2, 1, '2026-04-02', NULL),
(3, 4, 1, '2026-04-05', 3000),
(16, 5, 3, '2026-04-09', 10000),
(17, 8, 1, '2026-04-13', NULL),
(18, 10, 2, '2026-04-18', 15000),
(19, 12, 1, '2026-04-23', 5000),
(20, 6, 1, '2026-04-28', NULL),
(1, 11, 2, '2026-05-03', 30000),
(21, 13, 1, '2026-05-07', NULL),
(22, 14, 1, '2026-05-11', 5000),
(23, 1, 2, '2026-05-15', NULL),
(24, 3, 2, '2026-05-20', 2000),
(25, 7, 1, '2026-05-24', NULL),
(5, 9, 1, '2026-05-29', 5000);

--LIMPIEZA DE LOS DATOS--

--Reemplazo de valores nulos para identificar datos faltantes

update clientes
set ciudad = coalesce (ciudad, 'Desconocida')
where ciudad is null;

update clientes 
set telefono = coalesce (telefono, 'Sin telefono')
where telefono is null;

update productos 
set categoria = coalesce (categoria, 'Sin categorizar')
where categoria is null;

--Reemplazo de valores nulos por cero para evitar errores en el calculo del descuento

update pedidos 
set descuento = coalesce (descuento, 0)
where descuento is null;




