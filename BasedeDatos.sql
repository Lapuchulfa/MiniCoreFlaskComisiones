create database Minicore_Comisiones;

use Minicore_Comisiones;

create table vendedores(
	id int auto_increment Primary key,
    nombre varchar(100) NOt null,
    apellido varchar(100) Not null,
    correo varchar(120) not null unique,
    fecha_registro datetime default current_timestamp
);

create table ventas(
	id int auto_increment primary key,
    vendedor_id int not null,
    descripcion varchar(200) not null,
    monto decimal(10,2) not null,
    fecha_venta datetime default current_timestamp,
    constraint fk_venta_vendedor
	foreign key (vendedor_id) references vendedores(id)
);

create table reglas(
	id int auto_increment primary key,
    monto_minimo decimal(10,2) not null unique,
    porcentaje_comision decimal(5,2) not null
);


create table comisiones (
	id int auto_increment primary key,
    venta_id int not null unique,
    porcentaje_aplicado decimal(5,2) not null,
    monto_comision decimal(10,2) not null,
    estado enum('pendiente', 'pagada') not null default 'pendiente',
    constraint fk_comision_venta
		foreign key (venta_id) references ventas(id)
);

INSERT INTO reglas (id, monto_minimo, porcentaje_comision) VALUES
    (1, 600, 0.06),
    (2, 500, 0.08),
    (3, 800, 0.10),
    (4, 1000, 1.15);
    
INSERT INTO vendedores (id, nombre, apellido, correo) VALUES
    (1, 'Carlos', 'Carvajal', 'carlos@example.com'),
    (2, 'Ana', 'Torres', 'ana@example.com'),
    (3, 'Luis', 'Fernández', 'luis@example.com'),
    (4, 'María', 'López', 'maria@example.com'),
    (5, 'Jorge', 'Ramírez', 'jorge@example.com'),
    (6, 'Sofía', 'Mendoza', 'sofia@example.com'),
    (7, 'Diego', 'Salazar', 'diego@example.com'),
    (8, 'Valentina', 'Castro', 'valentina@example.com');
    

INSERT INTO ventas (id, vendedor_id, descripcion, monto, fecha_venta) VALUES
    (1, 1, 'Licencia software empresarial', 1200.00, '2026-12-12 09:15:00'),
    (2, 1, 'Consultoría mensual', 850.00, '2026-12-13 09:15:00'),
    (3, 2, 'Paquete de soporte', 650.00, '2026-12-14 09:15:00'),
    (4, 2, 'Renovación anual', 520.00, '2026-12-15 09:15:00'),
    (5, 1, 'Capacitación al equipo', 1000.00, '2026-12-16 09:15:00'),
    (6, 2, 'Venta minorista', 300.00, '2026-12-17 09:15:00'),
    (7, 3, 'Implementación ERP', 1500.00, '2026-12-18 09:15:00'),
    (8, 3, 'Servicio de mantenimiento', 780.00, '2026-12-19 09:15:00'),
    (9, 4, 'Venta de hardware', 950.00, '2026-12-12 11:30:00'),
    (10, 4, 'Capacitación básica', 500.00, '2026-12-13 11:30:00'),
    (11, 5, 'Paquete premium', 2000.00, '2026-12-14 11:30:00'),
    (12, 5, 'Soporte técnico', 600.00, '2026-12-15 11:30:00'),
    (13, 3, 'Venta pequeña', 450.00, '2026-12-16 11:30:00'),
    (14, 4, 'Consultoría express', 700.00, '2026-12-17 11:30:00'),
    (15, 5, 'Licencia básica', 800.00, '2026-12-18 11:30:00'),
    (16, 6, 'Desarrollo de sitio web', 1100.00, '2026-12-19 11:30:00'),
    (17, 6, 'Soporte remoto', 550.00, '2026-12-12 15:45:00'),
    (18, 7, 'Auditoría de seguridad', 890.00, '2026-12-13 15:45:00'),
    (19, 7, 'Configuración de red', 620.00, '2026-12-14 15:45:00'),
    (20, 8, 'Migración de datos', 1300.00, '2026-12-15 15:45:00'),
    (21, 8, 'Venta de accesorios', 350.00, '2026-12-16 15:45:00');

INSERT INTO comisiones (id, venta_id, porcentaje_aplicado, monto_comision, estado) VALUES
    (1, 1, 1.15, 1380.00, 'pagada'),
    (2, 2, 0.10, 85.00, 'pendiente'),
    (3, 3, 0.06, 39.00, 'pendiente'),
    (4, 4, 0.08, 41.60, 'pagada'),
    (5, 5, 1.15, 1150.00, 'pendiente'),
    (6, 7, 1.15, 1725.00, 'pendiente'),
    (7, 8, 0.06, 46.80, 'pagada'),
    (8, 9, 0.10, 95.00, 'pendiente'),
    (9, 10, 0.08, 40.00, 'pagada'),
    (10, 11, 1.15, 2300.00, 'pendiente'),
    (11, 12, 0.06, 36.00, 'pendiente'),
    (12, 14, 0.06, 42.00, 'pagada'),
    (13, 15, 0.10, 80.00, 'pendiente'),
    (14, 16, 1.15, 1265.00, 'pendiente'),
    (15, 17, 0.08, 44.00, 'pendiente'),
    (16, 18, 0.10, 89.00, 'pendiente'),
    (17, 19, 0.06, 37.20, 'pendiente'),
    (18, 20, 1.15, 1495.00, 'pendiente');
