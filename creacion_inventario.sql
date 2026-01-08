create table categorias(
	codigo_cat serial not null,
	nombre varchar(100) not null,
	codigo_padre int,
	constraint categorias_pk primary key(codigo_cat),
	constraint categorias_fk foreign key(codigo_padre) references categorias(codigo_cat)
);

create table categorias_udm(
	codigo_cat_udm char(1) not null,
	nombre varchar(80) not null,
	constraint categorias_udm_pk primary key(codigo_cat_udm)
);

create table unidades_medida(
	codigo_udm varchar(5) not null,
	descripcion varchar(80) not null,
	categoria_udm char(1) not null,
	constraint unidades_medidad_pk primary key(codigo_udm),
	constraint categorias_udm_fk foreign key(categoria_udm) references categorias_udm(codigo_cat_udm)
);

create table productos(
	codigo_producto serial not null,
	nombre varchar(100) not null,
	unidad_medida varchar(5) not null,
	precio_venta money not null,
	tiene_iva boolean not null,
	consto money not null,
	categoria int not null,
	stock int not null,
	constraint productos_pk primary key(codigo_producto),
	constraint unidad_medida_fk foreign key(unidad_medida) references unidades_medida(codigo_udm),
	constraint categoria_fk foreign key(categoria) references categorias(codigo_cat)
);

create table tipo_documento(
	codigo char(1) not null,
	descripcion varchar(20) not null,
	constraint tipo_documento_pk primary key(codigo)
);

create table proveedores(
	identificacion char(13) not null,
	tipo_documento char(1) not null,
	nombre varchar(50) not null,
	telefono char(10) not null,
	correco varchar(100) not null,
	direccion varchar(100) not null,
	constraint proveedores_pk primary key(identificacion)
);

create table estado_pedido(
	codigo char(1) not null,
	descripcion varchar(20) not null,
	constraint estado_pedido_pk primary key(codigo)
);

create table cabecera_pedido(
	codigo serial not null,
	proveedor char(13) not null,
	fecha date not null,
	estado char(1) not null,
	constraint cabecera_pedido_pk primary key(codigo),
	constraint proveedores_fk foreign key(proveedor) references proveedores(identificacion),
	constraint estado_fk foreign key(estado) references estado_pedido(codigo)
);

create table detalle_pedido(
	codigo serial not null,
	cabecera_pedido_cod int not null,
	producto int not null,
	cantidad int not null,
	subtotal money not null,
	cantidad_recibida int not null,
	constraint detalle_pedido_pk primary key(codigo),
	constraint cabecera_pedido_fk foreign key(cabecera_pedido_cod) references cabecera_pedido(codigo),
	constraint producto_fk foreign key(producto) references productos(codigo_producto)
);

create table cabecera_venta(
	codigo serial not null,
	fecha TIMESTAMP WITHOUT TIME ZONE not null,
	total_sin_iva money not null,
	iva money not null,
	total money not null,
	constraint cabecera_venta_pk primary key(codigo)
);

create table detalle_venta(
	codigo serial not null,
	cabecera_venta_cod int not null,
	producto int not null,
	cantidad int not null,
	precio_venta money not null,
	subtotal money not null, 
	subtotal_iva money not null,
	constraint detale_venta_pk primary key(codigo),
	constraint cabecera_venta_fk foreign key(cabecera_venta_cod) references cabecera_venta(codigo),
	constraint producto_dv_fk foreign key(producto) references productos(codigo_producto)
);

create table historial_stock(
	codigo serial not null,
	fecha TIMESTAMP WITHOUT TIME ZONE not null,
	referencia varchar(100) not null,
	producto int not null,
	cantidad int not null,
	constraint historial_stock_pk primary key(codigo),
	constraint producto_stock_fk foreign key(producto) references productos(codigo_producto)
);

insert into categorias (nombre, codigo_padre) values
('Alimentos', null),
('Bebidas', null),
('Granos', 1),
('Snacks', 1),
('Gaseosas', 2);

insert into categorias_udm (codigo_cat_udm, nombre) values
('P', 'Peso'),
('U', 'Unidad');

insert into unidades_medida (codigo_udm, descripcion, categoria_udm) values
('KG', 'Kilogramo', 'P'),
('GR', 'Gramos', 'P'),
('UND', 'Unidad', 'U'),
('BOT', 'Botella', 'U'),
('CJ', 'Caja', 'U');

insert into productos (nombre, unidad_medida, precio_venta, tiene_iva, consto, categoria, stock) values
('Arroz', 'KG', 1.20, true, 0.90, 3, 100),
('Azúcar', 'KG', 1.10, true, 0.85, 3, 90),
('Papas fritas', 'UND', 0.75, true, 0.50, 4, 80),
('Cola 1L', 'BOT', 1.50, true, 1.00, 5, 60),
('Jugo naranja', 'BOT', 1.20, true, 0.95, 2, 40);

insert into tipo_documento (codigo, descripcion) values
('R', 'RUC'),
('C', 'Cedula');

insert into proveedores (identificacion, tipo_documento, nombre, telefono, correco, direccion) values
('1790012345001', 'R', 'Distribuidora Andina', '0991111111', 'andina@mail.com', 'Quito'),
('1790012345002', 'R', 'Proveedor Central', '0992222222', 'central@mail.com', 'Guayaquil'),
('1790012345003', 'R', 'Comercial Sierra', '0993333333', 'sierra@mail.com', 'Cuenca'),
('1790012345004', 'R', 'Abastecedora Costa', '0994444444', 'costa@mail.com', 'Manta'),
('1790012345005', 'R', 'Mayorista Nacional', '0995555555', 'nacional@mail.com', 'Ambato');

insert into estado_pedido (codigo, descripcion) values
('P', 'Pendiente'),
('R', 'Recibido');

insert into cabecera_pedido (proveedor, fecha, estado) values
('1790012345001', '2025-01-05', 'R'),
('1790012345002', '2025-01-10', 'R'),
('1790012345003', '2025-01-15', 'P');

insert into detalle_pedido (cabecera_pedido_cod, producto, cantidad, subtotal, cantidad_recibida) values
(1, 1, 50, 45.00, 50),
(1, 2, 40, 34.00, 40),
(2, 3, 30, 15.00, 30),
(2, 4, 20, 20.00, 20),
(3, 5, 25, 23.75, 0);

insert into cabecera_venta (fecha, total_sin_iva, iva, total) values
('2025-01-20 09:15:00', 12.00, 1.44, 13.44),
('2025-01-20 10:30:00', 8.50, 1.02, 9.52);

insert into detalle_venta (cabecera_venta_cod, producto, cantidad, precio_venta, subtotal, subtotal_iva) values
(1, 1, 5, 1.20, 6.00, 0.72),
(1, 3, 4, 0.75, 3.00, 0.36),
(2, 2, 3, 1.10, 3.30, 0.40),
(2, 4, 2, 1.50, 3.00, 0.36),
(2, 5, 1, 1.20, 1.20, 0.14);

insert into historial_stock (fecha, referencia, producto, cantidad) values
('2025-01-05 09:00:00', 'Pedido 1', 1, 50),
('2025-01-05 09:00:00', 'Pedido 1', 2, 40),
('2025-01-10 11:15:00', 'Pedido 2', 3, 30),
('2025-01-20 09:20:00', 'Venta 1', 1, -5),
('2025-01-20 11:35:00', 'Venta 2', 3, -4),
('2025-01-20 11:35:00', 'Venta 2', 4, -2);

select * from categorias;
select * from categorias_udm;
select * from unidades_medida;
select * from productos;
select * from tipo_documento;
select * from proveedores;
select * from estado_pedido;
select * from cabecera_pedido;
select * from detalle_pedido;
select * from cabecera_venta;
select * from detalle_venta;
select * from historial_stock;
