-- phpMyAdmin SQL Dump
-- version 4.9.5deb2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 12-06-2023 a las 12:25:43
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
-- Estructura de tabla para la tabla `detalle_factura`
--

CREATE TABLE `detalle_factura` (
  `id_detalle_factura` int NOT NULL,
  `descripcion` varchar(255) NOT NULL,
  `importe_unitario` double NOT NULL,
  `cantidad` int NOT NULL,
  `observacion` varchar(255) DEFAULT NULL,
  `cabecera_factura_id_cabecera_factura` int NOT NULL,
  `fecha_baja` datetime DEFAULT NULL COMMENT 'baja por error de carga'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Disparadores `detalle_factura`
--
DELIMITER $$
CREATE TRIGGER `detalle_factura_delete` BEFORE DELETE ON `detalle_factura` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'detalle_factura',
								campo = 'descripcion',
								registro_id = OLD.id_detalle_factura,
								val_old = OLD.descripcion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'detalle_factura',
								campo = 'importe_unitario',
								registro_id = OLD.id_detalle_factura,
								val_old = OLD.importe_unitario,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'detalle_factura',
								campo = 'cantidad',
								registro_id = OLD.id_detalle_factura,
								val_old = OLD.cantidad,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'detalle_factura',
								campo = 'observacion',
								registro_id = OLD.id_detalle_factura,
								val_old = OLD.observacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'detalle_factura',
								campo = 'cabecera_factura_id_cabecera_factura',
								registro_id = OLD.id_detalle_factura,
								val_old = OLD.cabecera_factura_id_cabecera_factura,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'detalle_factura',
								campo = 'fecha_baja',
								registro_id = OLD.id_detalle_factura,
								val_old = OLD.fecha_baja,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `detalle_factura_insert` AFTER INSERT ON `detalle_factura` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'detalle_factura',
								campo = 'descripcion',
								registro_id = NEW.id_detalle_factura,
								val_old = NULL,
								val_new = NEW.descripcion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'detalle_factura',
								campo = 'importe_unitario',
								registro_id = NEW.id_detalle_factura,
								val_old = NULL,
								val_new = NEW.importe_unitario,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'detalle_factura',
								campo = 'cantidad',
								registro_id = NEW.id_detalle_factura,
								val_old = NULL,
								val_new = NEW.cantidad,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'detalle_factura',
								campo = 'observacion',
								registro_id = NEW.id_detalle_factura,
								val_old = NULL,
								val_new = NEW.observacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'detalle_factura',
								campo = 'cabecera_factura_id_cabecera_factura',
								registro_id = NEW.id_detalle_factura,
								val_old = NULL,
								val_new = NEW.cabecera_factura_id_cabecera_factura,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'detalle_factura',
								campo = 'fecha_baja',
								registro_id = NEW.id_detalle_factura,
								val_old = NULL,
								val_new = NEW.fecha_baja,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `detalle_factura_update` BEFORE UPDATE ON `detalle_factura` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.descripcion <=> NEW.descripcion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'detalle_factura',
										campo = 'descripcion',
										registro_id = NEW.id_detalle_factura,
										val_old = OLD.descripcion,
										val_new = NEW.descripcion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.importe_unitario <=> NEW.importe_unitario) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'detalle_factura',
										campo = 'importe_unitario',
										registro_id = NEW.id_detalle_factura,
										val_old = OLD.importe_unitario,
										val_new = NEW.importe_unitario,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.cantidad <=> NEW.cantidad) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'detalle_factura',
										campo = 'cantidad',
										registro_id = NEW.id_detalle_factura,
										val_old = OLD.cantidad,
										val_new = NEW.cantidad,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.observacion <=> NEW.observacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'detalle_factura',
										campo = 'observacion',
										registro_id = NEW.id_detalle_factura,
										val_old = OLD.observacion,
										val_new = NEW.observacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.cabecera_factura_id_cabecera_factura <=> NEW.cabecera_factura_id_cabecera_factura) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'detalle_factura',
										campo = 'cabecera_factura_id_cabecera_factura',
										registro_id = NEW.id_detalle_factura,
										val_old = OLD.cabecera_factura_id_cabecera_factura,
										val_new = NEW.cabecera_factura_id_cabecera_factura,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_baja <=> NEW.fecha_baja) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'detalle_factura',
										campo = 'fecha_baja',
										registro_id = NEW.id_detalle_factura,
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
-- Indices de la tabla `detalle_factura`
--
ALTER TABLE `detalle_factura`
  ADD PRIMARY KEY (`id_detalle_factura`),
  ADD KEY `fk_detalle_factura_cabecera_factura_idx` (`cabecera_factura_id_cabecera_factura`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `detalle_factura`
--
ALTER TABLE `detalle_factura`
  MODIFY `id_detalle_factura` int NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `detalle_factura`
--
ALTER TABLE `detalle_factura`
  ADD CONSTRAINT `fk_detalle_factura_cabecera_factura` FOREIGN KEY (`cabecera_factura_id_cabecera_factura`) REFERENCES `cabecera_factura` (`id_cabecera_factura`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
