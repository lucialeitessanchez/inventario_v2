-- phpMyAdmin SQL Dump
-- version 4.9.5deb2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 12-06-2023 a las 12:42:17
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
-- Estructura de tabla para la tabla `stock`
--

CREATE TABLE `stock` (
  `id_stock` int NOT NULL,
  `fecha_stock` datetime NOT NULL,
  `stock_administrativo` double NOT NULL,
  `stock_fisico` double NOT NULL,
  `stock_minimo` double NOT NULL,
  `fecha_actualizacion` datetime NOT NULL,
  `rama_id_rama` int NOT NULL,
  `stock_id_stock` int NOT NULL,
  `user_id` int NOT NULL,
  `responsable_id_responsable` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Disparadores `stock`
--
DELIMITER $$
CREATE TRIGGER `stock_delete` BEFORE DELETE ON `stock` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'fecha_stock',
								registro_id = OLD.id_stock,
								val_old = OLD.fecha_stock,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'stock_administrativo',
								registro_id = OLD.id_stock,
								val_old = OLD.stock_administrativo,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'stock_fisico',
								registro_id = OLD.id_stock,
								val_old = OLD.stock_fisico,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'stock_minimo',
								registro_id = OLD.id_stock,
								val_old = OLD.stock_minimo,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'fecha_actualizacion',
								registro_id = OLD.id_stock,
								val_old = OLD.fecha_actualizacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'rama_id_rama',
								registro_id = OLD.id_stock,
								val_old = OLD.rama_id_rama,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'stock_id_stock',
								registro_id = OLD.id_stock,
								val_old = OLD.stock_id_stock,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'user_id',
								registro_id = OLD.id_stock,
								val_old = OLD.user_id,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'responsable_id_responsable',
								registro_id = OLD.id_stock,
								val_old = OLD.responsable_id_responsable,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `stock_insert` AFTER INSERT ON `stock` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'fecha_stock',
								registro_id = NEW.id_stock,
								val_old = NULL,
								val_new = NEW.fecha_stock,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'stock_administrativo',
								registro_id = NEW.id_stock,
								val_old = NULL,
								val_new = NEW.stock_administrativo,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'stock_fisico',
								registro_id = NEW.id_stock,
								val_old = NULL,
								val_new = NEW.stock_fisico,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'stock_minimo',
								registro_id = NEW.id_stock,
								val_old = NULL,
								val_new = NEW.stock_minimo,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'fecha_actualizacion',
								registro_id = NEW.id_stock,
								val_old = NULL,
								val_new = NEW.fecha_actualizacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'rama_id_rama',
								registro_id = NEW.id_stock,
								val_old = NULL,
								val_new = NEW.rama_id_rama,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'stock_id_stock',
								registro_id = NEW.id_stock,
								val_old = NULL,
								val_new = NEW.stock_id_stock,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'user_id',
								registro_id = NEW.id_stock,
								val_old = NULL,
								val_new = NEW.user_id,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'responsable_id_responsable',
								registro_id = NEW.id_stock,
								val_old = NULL,
								val_new = NEW.responsable_id_responsable,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `stock_update` BEFORE UPDATE ON `stock` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.fecha_stock <=> NEW.fecha_stock) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'stock',
										campo = 'fecha_stock',
										registro_id = NEW.id_stock,
										val_old = OLD.fecha_stock,
										val_new = NEW.fecha_stock,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.stock_administrativo <=> NEW.stock_administrativo) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'stock',
										campo = 'stock_administrativo',
										registro_id = NEW.id_stock,
										val_old = OLD.stock_administrativo,
										val_new = NEW.stock_administrativo,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.stock_fisico <=> NEW.stock_fisico) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'stock',
										campo = 'stock_fisico',
										registro_id = NEW.id_stock,
										val_old = OLD.stock_fisico,
										val_new = NEW.stock_fisico,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.stock_minimo <=> NEW.stock_minimo) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'stock',
										campo = 'stock_minimo',
										registro_id = NEW.id_stock,
										val_old = OLD.stock_minimo,
										val_new = NEW.stock_minimo,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_actualizacion <=> NEW.fecha_actualizacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'stock',
										campo = 'fecha_actualizacion',
										registro_id = NEW.id_stock,
										val_old = OLD.fecha_actualizacion,
										val_new = NEW.fecha_actualizacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.rama_id_rama <=> NEW.rama_id_rama) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'stock',
										campo = 'rama_id_rama',
										registro_id = NEW.id_stock,
										val_old = OLD.rama_id_rama,
										val_new = NEW.rama_id_rama,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.stock_id_stock <=> NEW.stock_id_stock) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'stock',
										campo = 'stock_id_stock',
										registro_id = NEW.id_stock,
										val_old = OLD.stock_id_stock,
										val_new = NEW.stock_id_stock,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.user_id <=> NEW.user_id) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'stock',
										campo = 'user_id',
										registro_id = NEW.id_stock,
										val_old = OLD.user_id,
										val_new = NEW.user_id,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.responsable_id_responsable <=> NEW.responsable_id_responsable) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'stock',
										campo = 'responsable_id_responsable',
										registro_id = NEW.id_stock,
										val_old = OLD.responsable_id_responsable,
										val_new = NEW.responsable_id_responsable,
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
-- Indices de la tabla `stock`
--
ALTER TABLE `stock`
  ADD PRIMARY KEY (`id_stock`),
  ADD KEY `fk_stock_rama1_idx` (`rama_id_rama`),
  ADD KEY `fk_stock_stock1_idx` (`stock_id_stock`),
  ADD KEY `fk_stock_user1_idx` (`user_id`),
  ADD KEY `fk_stock_responsable1_idx` (`responsable_id_responsable`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `stock`
--
ALTER TABLE `stock`
  MODIFY `id_stock` int NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `stock`
--
ALTER TABLE `stock`
  ADD CONSTRAINT `fk_stock_rama1` FOREIGN KEY (`rama_id_rama`) REFERENCES `rama` (`id_rama`),
  ADD CONSTRAINT `fk_stock_responsable1` FOREIGN KEY (`responsable_id_responsable`) REFERENCES `responsable` (`id_responsable`),
  ADD CONSTRAINT `fk_stock_stock1` FOREIGN KEY (`stock_id_stock`) REFERENCES `stock` (`id_stock`),
  ADD CONSTRAINT `fk_stock_user1` FOREIGN KEY (`user_id`) REFERENCES `inventario_bienesv2_back`.`user` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
