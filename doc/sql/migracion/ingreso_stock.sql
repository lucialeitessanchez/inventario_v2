-- phpMyAdmin SQL Dump
-- version 4.9.5deb2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 12-06-2023 a las 12:29:18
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
-- Estructura de tabla para la tabla `ingreso_stock`
--

CREATE TABLE `ingreso_stock` (
  `id_ingreso_stock` int NOT NULL,
  `fecha_ingreso` date NOT NULL,
  `cantidad_ingreso` double NOT NULL,
  `observacion` varchar(255) DEFAULT NULL,
  `fecha_alta` datetime NOT NULL,
  `usuario_alta` varchar(100) NOT NULL,
  `fecha_baja` datetime DEFAULT NULL COMMENT 'solo por error de carga',
  `rama_id_rama` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Disparadores `ingreso_stock`
--
DELIMITER $$
CREATE TRIGGER `ingreso_stock_delete` BEFORE DELETE ON `ingreso_stock` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ingreso_stock',
								campo = 'fecha_ingreso',
								registro_id = OLD.id_ingreso_stock,
								val_old = OLD.fecha_ingreso,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ingreso_stock',
								campo = 'cantidad_ingreso',
								registro_id = OLD.id_ingreso_stock,
								val_old = OLD.cantidad_ingreso,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ingreso_stock',
								campo = 'observacion',
								registro_id = OLD.id_ingreso_stock,
								val_old = OLD.observacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ingreso_stock',
								campo = 'fecha_alta',
								registro_id = OLD.id_ingreso_stock,
								val_old = OLD.fecha_alta,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ingreso_stock',
								campo = 'usuario_alta',
								registro_id = OLD.id_ingreso_stock,
								val_old = OLD.usuario_alta,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ingreso_stock',
								campo = 'fecha_baja',
								registro_id = OLD.id_ingreso_stock,
								val_old = OLD.fecha_baja,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ingreso_stock',
								campo = 'rama_id_rama',
								registro_id = OLD.id_ingreso_stock,
								val_old = OLD.rama_id_rama,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `ingreso_stock_insert` AFTER INSERT ON `ingreso_stock` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ingreso_stock',
								campo = 'fecha_ingreso',
								registro_id = NEW.id_ingreso_stock,
								val_old = NULL,
								val_new = NEW.fecha_ingreso,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ingreso_stock',
								campo = 'cantidad_ingreso',
								registro_id = NEW.id_ingreso_stock,
								val_old = NULL,
								val_new = NEW.cantidad_ingreso,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ingreso_stock',
								campo = 'observacion',
								registro_id = NEW.id_ingreso_stock,
								val_old = NULL,
								val_new = NEW.observacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ingreso_stock',
								campo = 'fecha_alta',
								registro_id = NEW.id_ingreso_stock,
								val_old = NULL,
								val_new = NEW.fecha_alta,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ingreso_stock',
								campo = 'usuario_alta',
								registro_id = NEW.id_ingreso_stock,
								val_old = NULL,
								val_new = NEW.usuario_alta,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ingreso_stock',
								campo = 'fecha_baja',
								registro_id = NEW.id_ingreso_stock,
								val_old = NULL,
								val_new = NEW.fecha_baja,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ingreso_stock',
								campo = 'rama_id_rama',
								registro_id = NEW.id_ingreso_stock,
								val_old = NULL,
								val_new = NEW.rama_id_rama,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `ingreso_stock_update` BEFORE UPDATE ON `ingreso_stock` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.fecha_ingreso <=> NEW.fecha_ingreso) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'ingreso_stock',
										campo = 'fecha_ingreso',
										registro_id = NEW.id_ingreso_stock,
										val_old = OLD.fecha_ingreso,
										val_new = NEW.fecha_ingreso,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.cantidad_ingreso <=> NEW.cantidad_ingreso) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'ingreso_stock',
										campo = 'cantidad_ingreso',
										registro_id = NEW.id_ingreso_stock,
										val_old = OLD.cantidad_ingreso,
										val_new = NEW.cantidad_ingreso,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.observacion <=> NEW.observacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'ingreso_stock',
										campo = 'observacion',
										registro_id = NEW.id_ingreso_stock,
										val_old = OLD.observacion,
										val_new = NEW.observacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_alta <=> NEW.fecha_alta) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'ingreso_stock',
										campo = 'fecha_alta',
										registro_id = NEW.id_ingreso_stock,
										val_old = OLD.fecha_alta,
										val_new = NEW.fecha_alta,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.usuario_alta <=> NEW.usuario_alta) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'ingreso_stock',
										campo = 'usuario_alta',
										registro_id = NEW.id_ingreso_stock,
										val_old = OLD.usuario_alta,
										val_new = NEW.usuario_alta,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_baja <=> NEW.fecha_baja) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'ingreso_stock',
										campo = 'fecha_baja',
										registro_id = NEW.id_ingreso_stock,
										val_old = OLD.fecha_baja,
										val_new = NEW.fecha_baja,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.rama_id_rama <=> NEW.rama_id_rama) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'ingreso_stock',
										campo = 'rama_id_rama',
										registro_id = NEW.id_ingreso_stock,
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
-- Indices de la tabla `ingreso_stock`
--
ALTER TABLE `ingreso_stock`
  ADD PRIMARY KEY (`id_ingreso_stock`),
  ADD KEY `fk_ingreso_stock_rama1_idx` (`rama_id_rama`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `ingreso_stock`
--
ALTER TABLE `ingreso_stock`
  MODIFY `id_ingreso_stock` int NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `ingreso_stock`
--
ALTER TABLE `ingreso_stock`
  ADD CONSTRAINT `fk_ingreso_stock_rama1` FOREIGN KEY (`rama_id_rama`) REFERENCES `rama` (`id_rama`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
