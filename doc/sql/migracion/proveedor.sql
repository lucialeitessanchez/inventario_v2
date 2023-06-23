-- phpMyAdmin SQL Dump
-- version 4.9.5deb2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 12-06-2023 a las 12:35:22
-- Versión del servidor: 8.0.33-0ubuntu0.20.04.2
-- Versión de PHP: 7.2.34-38+ubuntu20.04.1+deb.sury.org+1

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `inventario_bienesv2`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `proveedor`
--

CREATE TABLE `proveedor` (
  `id_proveedor` int NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `cuil` varchar(45) DEFAULT NULL,
  `direccion` varchar(255) DEFAULT NULL,
  `telefono` varchar(45) DEFAULT NULL,
  `email` varchar(45) DEFAULT NULL,
  `organismo_publico` varchar(45) NOT NULL,
  `localidad_id` int NOT NULL,
  `fecha_baja` date DEFAULT NULL COMMENT 'baja por error de carga'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Disparadores `proveedor`
--
DELIMITER $$
CREATE TRIGGER `proveedor_delete` BEFORE DELETE ON `proveedor` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'proveedor',
								campo = 'nombre',
								registro_id = OLD.id_proveedor,
								val_old = OLD.nombre,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'proveedor',
								campo = 'cuil',
								registro_id = OLD.id_proveedor,
								val_old = OLD.cuil,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'proveedor',
								campo = 'direccion',
								registro_id = OLD.id_proveedor,
								val_old = OLD.direccion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'proveedor',
								campo = 'telefono',
								registro_id = OLD.id_proveedor,
								val_old = OLD.telefono,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'proveedor',
								campo = 'email',
								registro_id = OLD.id_proveedor,
								val_old = OLD.email,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'proveedor',
								campo = 'organismo_publico',
								registro_id = OLD.id_proveedor,
								val_old = OLD.organismo_publico,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'proveedor',
								campo = 'localidad_id',
								registro_id = OLD.id_proveedor,
								val_old = OLD.localidad_id,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'proveedor',
								campo = 'fecha_baja',
								registro_id = OLD.id_proveedor,
								val_old = OLD.fecha_baja,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `proveedor_insert` AFTER INSERT ON `proveedor` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'proveedor',
								campo = 'nombre',
								registro_id = NEW.id_proveedor,
								val_old = NULL,
								val_new = NEW.nombre,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'proveedor',
								campo = 'cuil',
								registro_id = NEW.id_proveedor,
								val_old = NULL,
								val_new = NEW.cuil,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'proveedor',
								campo = 'direccion',
								registro_id = NEW.id_proveedor,
								val_old = NULL,
								val_new = NEW.direccion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'proveedor',
								campo = 'telefono',
								registro_id = NEW.id_proveedor,
								val_old = NULL,
								val_new = NEW.telefono,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'proveedor',
								campo = 'email',
								registro_id = NEW.id_proveedor,
								val_old = NULL,
								val_new = NEW.email,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'proveedor',
								campo = 'organismo_publico',
								registro_id = NEW.id_proveedor,
								val_old = NULL,
								val_new = NEW.organismo_publico,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'proveedor',
								campo = 'localidad_id',
								registro_id = NEW.id_proveedor,
								val_old = NULL,
								val_new = NEW.localidad_id,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'proveedor',
								campo = 'fecha_baja',
								registro_id = NEW.id_proveedor,
								val_old = NULL,
								val_new = NEW.fecha_baja,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `proveedor_update` BEFORE UPDATE ON `proveedor` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.nombre <=> NEW.nombre) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'proveedor',
										campo = 'nombre',
										registro_id = NEW.id_proveedor,
										val_old = OLD.nombre,
										val_new = NEW.nombre,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.cuil <=> NEW.cuil) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'proveedor',
										campo = 'cuil',
										registro_id = NEW.id_proveedor,
										val_old = OLD.cuil,
										val_new = NEW.cuil,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.direccion <=> NEW.direccion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'proveedor',
										campo = 'direccion',
										registro_id = NEW.id_proveedor,
										val_old = OLD.direccion,
										val_new = NEW.direccion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.telefono <=> NEW.telefono) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'proveedor',
										campo = 'telefono',
										registro_id = NEW.id_proveedor,
										val_old = OLD.telefono,
										val_new = NEW.telefono,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.email <=> NEW.email) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'proveedor',
										campo = 'email',
										registro_id = NEW.id_proveedor,
										val_old = OLD.email,
										val_new = NEW.email,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.organismo_publico <=> NEW.organismo_publico) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'proveedor',
										campo = 'organismo_publico',
										registro_id = NEW.id_proveedor,
										val_old = OLD.organismo_publico,
										val_new = NEW.organismo_publico,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.localidad_id <=> NEW.localidad_id) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'proveedor',
										campo = 'localidad_id',
										registro_id = NEW.id_proveedor,
										val_old = OLD.localidad_id,
										val_new = NEW.localidad_id,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_baja <=> NEW.fecha_baja) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'proveedor',
										campo = 'fecha_baja',
										registro_id = NEW.id_proveedor,
										val_old = OLD.fecha_baja,
										val_new = NEW.fecha_baja,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;END
$$
DELIMITER ;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `proveedor`
--
ALTER TABLE `proveedor`
  ADD PRIMARY KEY (`id_proveedor`),
  ADD KEY `fk_proveedor_localidad1_idx` (`localidad_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `proveedor`
--
ALTER TABLE `proveedor`
  MODIFY `id_proveedor` int NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `proveedor`
--
ALTER TABLE `proveedor`
  ADD CONSTRAINT `fk_proveedor_localidad1` FOREIGN KEY (`localidad_id`) REFERENCES `localidad` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
