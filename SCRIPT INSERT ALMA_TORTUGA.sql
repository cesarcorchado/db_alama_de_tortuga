-- ========================== --
--  BASE DE DATOS: ALMA TORTUGA
-- ========================== --

CREATE DATABASE IF NOT EXISTS ALMA_TORTUGA
  DEFAULT CHARACTER SET utf8mb4 
  COLLATE utf8mb4_0900_ai_ci;

USE ALMA_TORTUGA;

  -- ----------------------
  -- CREACION DE TABLAS ---
  -- -----------------------

-- ============= --
-- TABLA: USURAIO
-- ============= --

  CREATE TABLE `USUARIO` (
  id_usuario INT auto_increment primary KEY,
  nombre_usuario varchar(100) not null,
  apellido_usuario varchar(100) not null,
  email_usuario varchar(50) unique not null,
  contraseña_usuario varchar(50) not null,
  direccion_usuario varchar(200) not null,
  ciudad_usuario varchar(50) not null,
  fecha_registro datetime not null,
  id_rol int not null
);

-- ================== --
-- TABLA: roles_usuarios
-- ================== --

create table `roles_usuario` (
id_rol int auto_increment primary key,
nombre_rol varchar(100) 
);

-- ============= --
-- TABLA: carrito
-- ============= --



create table `carrito` (
id_carrito int auto_increment  unique primary key,
estado enum('activo', 'comprado', 'cancelado') default 'activo',
id_producto int not null,
id_usuario int not null
);

-- ============= --
-- TABLA: producto
-- ============= --

create table `producto` (

id_producto int auto_increment primary key,
nombre_producto varchar (100) not null,
descripcion_producto text (1000) not null,
precio decimal (10, 2) not null,
stock int,
categoria enum('clasicas', 'personalizada', 'coleccion')
);

-- ============= --
-- TABLA: pedido
-- ============= --

create table `pedido` (
id_pedido int auto_increment primary key,
fecha_pedido datetime not null,
total decimal(5, 2),
estado ENUM('pendiente', 'pagado', 'enviado', 'entregado', 'cancelado') not null,
id_pago int not null,
id_envio int not null,
id_usuario int not null
);

-- ============= --
-- TABLA: envio
-- ============= --
 create table `envio`  (
  id_envio int auto_increment primary key,
  direccion_envio varchar (50) not null,
  numero_guia varchar (50) not null, 
  fecha_envio datetime not null,
  fecha_entrega_estimada datetime not null,
  esatdo enum ('pendiente', 'en tránsito', 'entregado')
);

-- =========== --
-- TABLA: pago
-- =========== --

create table `pago` (
id_pago int auto_increment primary key,
metodo enum ('tarjeta', 'transferencia', 'paypal', 'efectivo') not null,
monto decimal (5, 2) not null,
fecha_pago datetime not null,
estado enum ('tarjeta', 'transferencia', 'paypal', 'efectivo') not null
);


-- =========== --
-- FOREIGN KEYS --
-- =========== --



alter table `USUARIO`
add constraint fk_usuario_rol
foreign key (id_rol) references roles_usuario(id_rol);

alter table `pedido`
add constraint fk_pedido_envio
foreign key (id_envio) references envio(id_envio);

alter table `pedido`
add constraint fk_pedido_usuario
foreign key (id_usuario) references usuario(id_usuario);

alter table `carrito`
add constraint fk_carrito_producto
foreign key (id_producto) references producto(id_producto);

alter table `carrito`
add constraint fk_carrito_usuario
foreign key (id_usuario) references usuario(id_usuario);



-- ======================== --
-- MODIFICACIÓN DE COLUMNAS
-- ======================== --

alter table `roles_usuario` 
modify column nombre_rol varchar (100) not null;

alter table `carrito` 
modify column id_carrito int auto_increment not null,
modify column estado enum('activo', 'comprado', 'cancelado') not null;

alter table `pago`
modify column estado enum ('pendiente', 'completado', 'fallido') not null;