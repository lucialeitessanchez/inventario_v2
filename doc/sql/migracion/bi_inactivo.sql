-- phpMyAdmin SQL Dump
-- version 4.9.5deb2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 12-06-2023 a las 12:23:40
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
-- Estructura de tabla para la tabla `bi_inactivo`
--

CREATE TABLE `bi_inactivo` (
  `id_bi_inactivo` int NOT NULL,
  `motivo` varchar(255) NOT NULL,
  `responsable_indica_cambio` varchar(255) NOT NULL,
  `responsable_superior_firmante` varchar(255) DEFAULT NULL,
  `observacion` varchar(255) DEFAULT NULL,
  `movimiento_id_movimiento` int NOT NULL,
  `fecha_baja` datetime DEFAULT NULL COMMENT 'solo por error de carga'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Disparadores `bi_inactivo`
--
DELIMITER $$
CREATE TRIGGER `bi_inactivo_delete` BEFORE DELETE ON `bi_inactivo` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_inactivo',
								campo = 'motivo',
								registro_id = OLD.id_bi_inactivo,
								val_old = OLD.motivo,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_inactivo',
								campo = 'responsable_indica_cambio',
								registro_id = OLD.id_bi_inactivo,
								val_old = OLD.responsable_indica_cambio,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_inactivo',
								campo = 'responsable_superior_firmante',
								registro_id = OLD.id_bi_inactivo,
								val_old = OLD.responsable_superior_firmante,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_inactivo',
								campo = 'observacion',
								registro_id = OLD.id_bi_inactivo,
								val_old = OLD.observacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_inactivo',
								campo = 'movimiento_id_movimiento',
								registro_id = OLD.id_bi_inactivo,
								val_old = OLD.movimiento_id_movimiento,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_inactivo',
								campo = 'fecha_baja',
								registro_id = OLD.id_bi_inactivo,
								val_old = OLD.fecha_baja,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `bi_inactivo_insert` AFTER INSERT ON `bi_inactivo` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_inactivo',
								campo = 'motivo',
								registro_id = NEW.id_bi_inactivo,
								val_old = NULL,
								val_new = NEW.motivo,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_inactivo',
								campo = 'responsable_indica_cambio',
								registro_id = NEW.id_bi_inactivo,
								val_old = NULL,
								val_new = NEW.responsable_indica_cambio,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_inactivo',
								campo = 'responsable_superior_firmante',
								registro_id = NEW.id_bi_inactivo,
								val_old = NULL,
								val_new = NEW.responsable_superior_firmante,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_inactivo',
								campo = 'observacion',
								registro_id = NEW.id_bi_inactivo,
								val_old = NULL,
								val_new = NEW.observacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_inactivo',
								campo = 'movimiento_id_movimiento',
								registro_id = NEW.id_bi_inactivo,
								val_old = NULL,
								val_new = NEW.movimiento_id_movimiento,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_inactivo',
								campo = 'fecha_baja',
								registro_id = NEW.id_bi_inactivo,
								val_old = NULL,
								val_new = NEW.fecha_baja,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `bi_inactivo_update` BEFORE UPDATE ON `bi_inactivo` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.motivo <=> NEW.motivo) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_inactivo',
										campo = 'motivo',
										registro_id = NEW.id_bi_inactivo,
										val_old = OLD.motivo,
										val_new = NEW.motivo,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.responsable_indica_cambio <=> NEW.responsable_indica_cambio) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_inactivo',
										campo = 'responsable_indica_cambio',
										registro_id = NEW.id_bi_inactivo,
										val_old = OLD.responsable_indica_cambio,
										val_new = NEW.responsable_indica_cambio,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.responsable_superior_firmante <=> NEW.responsable_superior_firmante) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_inactivo',
										campo = 'responsable_superior_firmante',
										registro_id = NEW.id_bi_inactivo,
										val_old = OLD.responsable_superior_firmante,
										val_new = NEW.responsable_superior_firmante,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.observacion <=> NEW.observacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_inactivo',
										campo = 'observacion',
										registro_id = NEW.id_bi_inactivo,
										val_old = OLD.observacion,
										val_new = NEW.observacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.movimiento_id_movimiento <=> NEW.movimiento_id_movimiento) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_inactivo',
										campo = 'movimiento_id_movimiento',
										registro_id = NEW.id_bi_inactivo,
										val_old = OLD.movimiento_id_movimiento,
										val_new = NEW.movimiento_id_movimiento,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_baja <=> NEW.fecha_baja) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_inactivo',
										campo = 'fecha_baja',
										registro_id = NEW.id_bi_inactivo,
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
-- Indices de la tabla `bi_inactivo`
--
ALTER TABLE `bi_inactivo`
  ADD PRIMARY KEY (`id_bi_inactivo`),
  ADD KEY `fk_bi_inactivo_movimiento1_idx` (`movimiento_id_movimiento`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `bi_inactivo`
--
ALTER TABLE `bi_inactivo`
  MODIFY `id_bi_inactivo` int NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `bi_inactivo`
--
ALTER TABLE `bi_inactivo`
  ADD CONSTRAINT `fk_bi_inactivo_movimiento1` FOREIGN KEY (`movimiento_id_movimiento`) REFERENCES `movimiento` (`id_movimiento`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
