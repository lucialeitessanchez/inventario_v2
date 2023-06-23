-- phpMyAdmin SQL Dump
-- version 4.9.5deb2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 12-06-2023 a las 12:27:58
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
-- Estructura de tabla para la tabla `egreso_stock`
--

CREATE TABLE `egreso_stock` (
  `id_egreso_stock` int NOT NULL,
  `fecha_egreso` date NOT NULL,
  `motivo` enum('Entrega','Vencido','Roto','Otro') NOT NULL,
  `cantidad_egreso` double NOT NULL,
  `observacion` varchar(255) DEFAULT NULL,
  `fecha_alta` datetime NOT NULL,
  `usuario_alta` datetime NOT NULL,
  `fecha_baja` datetime DEFAULT NULL COMMENT 'solo por error de carga',
  `responsable_id_responsable` int NOT NULL,
  `rama_id_rama` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Disparadores `egreso_stock`
--
DELIMITER $$
CREATE TRIGGER `egreso_stock_delete` BEFORE DELETE ON `egreso_stock` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'fecha_egreso',
								registro_id = OLD.id_egreso_stock,
								val_old = OLD.fecha_egreso,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'motivo',
								registro_id = OLD.id_egreso_stock,
								val_old = OLD.motivo,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'cantidad_egreso',
								registro_id = OLD.id_egreso_stock,
								val_old = OLD.cantidad_egreso,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'observacion',
								registro_id = OLD.id_egreso_stock,
								val_old = OLD.observacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'fecha_alta',
								registro_id = OLD.id_egreso_stock,
								val_old = OLD.fecha_alta,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'usuario_alta',
								registro_id = OLD.id_egreso_stock,
								val_old = OLD.usuario_alta,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'fecha_baja',
								registro_id = OLD.id_egreso_stock,
								val_old = OLD.fecha_baja,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'responsable_id_responsable',
								registro_id = OLD.id_egreso_stock,
								val_old = OLD.responsable_id_responsable,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'rama_id_rama',
								registro_id = OLD.id_egreso_stock,
								val_old = OLD.rama_id_rama,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `egreso_stock_insert` AFTER INSERT ON `egreso_stock` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'fecha_egreso',
								registro_id = NEW.id_egreso_stock,
								val_old = NULL,
								val_new = NEW.fecha_egreso,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'motivo',
								registro_id = NEW.id_egreso_stock,
								val_old = NULL,
								val_new = NEW.motivo,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'cantidad_egreso',
								registro_id = NEW.id_egreso_stock,
								val_old = NULL,
								val_new = NEW.cantidad_egreso,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'observacion',
								registro_id = NEW.id_egreso_stock,
								val_old = NULL,
								val_new = NEW.observacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'fecha_alta',
								registro_id = NEW.id_egreso_stock,
								val_old = NULL,
								val_new = NEW.fecha_alta,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'usuario_alta',
								registro_id = NEW.id_egreso_stock,
								val_old = NULL,
								val_new = NEW.usuario_alta,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'fecha_baja',
								registro_id = NEW.id_egreso_stock,
								val_old = NULL,
								val_new = NEW.fecha_baja,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'responsable_id_responsable',
								registro_id = NEW.id_egreso_stock,
								val_old = NULL,
								val_new = NEW.responsable_id_responsable,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'rama_id_rama',
								registro_id = NEW.id_egreso_stock,
								val_old = NULL,
								val_new = NEW.rama_id_rama,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `egreso_stock_update` BEFORE UPDATE ON `egreso_stock` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.fecha_egreso <=> NEW.fecha_egreso) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'egreso_stock',
										campo = 'fecha_egreso',
										registro_id = NEW.id_egreso_stock,
										val_old = OLD.fecha_egreso,
										val_new = NEW.fecha_egreso,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.motivo <=> NEW.motivo) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'egreso_stock',
										campo = 'motivo',
										registro_id = NEW.id_egreso_stock,
										val_old = OLD.motivo,
										val_new = NEW.motivo,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.cantidad_egreso <=> NEW.cantidad_egreso) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'egreso_stock',
										campo = 'cantidad_egreso',
										registro_id = NEW.id_egreso_stock,
										val_old = OLD.cantidad_egreso,
										val_new = NEW.cantidad_egreso,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.observacion <=> NEW.observacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'egreso_stock',
										campo = 'observacion',
										registro_id = NEW.id_egreso_stock,
										val_old = OLD.observacion,
										val_new = NEW.observacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_alta <=> NEW.fecha_alta) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'egreso_stock',
										campo = 'fecha_alta',
										registro_id = NEW.id_egreso_stock,
										val_old = OLD.fecha_alta,
										val_new = NEW.fecha_alta,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.usuario_alta <=> NEW.usuario_alta) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'egreso_stock',
										campo = 'usuario_alta',
										registro_id = NEW.id_egreso_stock,
										val_old = OLD.usuario_alta,
										val_new = NEW.usuario_alta,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_baja <=> NEW.fecha_baja) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'egreso_stock',
										campo = 'fecha_baja',
										registro_id = NEW.id_egreso_stock,
										val_old = OLD.fecha_baja,
										val_new = NEW.fecha_baja,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.responsable_id_responsable <=> NEW.responsable_id_responsable) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'egreso_stock',
										campo = 'responsable_id_responsable',
										registro_id = NEW.id_egreso_stock,
										val_old = OLD.responsable_id_responsable,
										val_new = NEW.responsable_id_responsable,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.rama_id_rama <=> NEW.rama_id_rama) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'egreso_stock',
										campo = 'rama_id_rama',
										registro_id = NEW.id_egreso_stock,
										val_old = OLD.rama_id_rama,
										val_new = NEW.rama_id_rama,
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
-- Indices de la tabla `egreso_stock`
--
ALTER TABLE `egreso_stock`
  ADD PRIMARY KEY (`id_egreso_stock`),
  ADD KEY `fk_egreso_stock_responsable1_idx` (`responsable_id_responsable`),
  ADD KEY `fk_egreso_stock_rama1_idx` (`rama_id_rama`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `egreso_stock`
--
ALTER TABLE `egreso_stock`
  MODIFY `id_egreso_stock` int NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `egreso_stock`
--
ALTER TABLE `egreso_stock`
  ADD CONSTRAINT `fk_egreso_stock_rama1` FOREIGN KEY (`rama_id_rama`) REFERENCES `rama` (`id_rama`),
  ADD CONSTRAINT `fk_egreso_stock_responsable1` FOREIGN KEY (`responsable_id_responsable`) REFERENCES `responsable` (`id_responsable`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
