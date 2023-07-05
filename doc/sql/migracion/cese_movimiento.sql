-- phpMyAdmin SQL Dump
-- version 4.9.5deb2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 12-06-2023 a las 12:25:04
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
-- Estructura de tabla para la tabla `cese_movimiento`
--

CREATE TABLE `cese_movimiento` (
  `idcese` int NOT NULL,
  `fecha_cese` date NOT NULL,
  `observacion` varchar(255) DEFAULT NULL,
  `movimiento_id_movimiento` int DEFAULT NULL COMMENT 'movimiento cese del bien',
  `movimiento_id_movimiento_cese` int DEFAULT NULL COMMENT 'movimiento al que cesa (el ultimo anterior al cese)',
  `movimiento_id_movimiento_new` int DEFAULT NULL COMMENT 'nuevo movimiento de asignacion o de baja de bien'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Disparadores `cese_movimiento`
--
DELIMITER $$
CREATE TRIGGER `cese_movimiento_delete` BEFORE DELETE ON `cese_movimiento` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cese_movimiento',
								campo = 'idcese',
								registro_id = OLD.idcese,
								val_old = OLD.idcese,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cese_movimiento',
								campo = 'fecha_cese',
								registro_id = OLD.idcese,
								val_old = OLD.fecha_cese,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cese_movimiento',
								campo = 'observacion',
								registro_id = OLD.idcese,
								val_old = OLD.observacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cese_movimiento',
								campo = 'movimiento_id_movimiento',
								registro_id = OLD.idcese,
								val_old = OLD.movimiento_id_movimiento,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cese_movimiento',
								campo = 'movimiento_id_movimiento_cese',
								registro_id = OLD.idcese,
								val_old = OLD.movimiento_id_movimiento_cese,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cese_movimiento',
								campo = 'movimiento_id_movimiento_new',
								registro_id = OLD.idcese,
								val_old = OLD.movimiento_id_movimiento_new,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `cese_movimiento_insert` AFTER INSERT ON `cese_movimiento` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cese_movimiento',
								campo = 'idcese',
								registro_id = NEW.idcese,
								val_old = NULL,
								val_new = NEW.idcese,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cese_movimiento',
								campo = 'fecha_cese',
								registro_id = NEW.idcese,
								val_old = NULL,
								val_new = NEW.fecha_cese,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cese_movimiento',
								campo = 'observacion',
								registro_id = NEW.idcese,
								val_old = NULL,
								val_new = NEW.observacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cese_movimiento',
								campo = 'movimiento_id_movimiento',
								registro_id = NEW.idcese,
								val_old = NULL,
								val_new = NEW.movimiento_id_movimiento,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cese_movimiento',
								campo = 'movimiento_id_movimiento_cese',
								registro_id = NEW.idcese,
								val_old = NULL,
								val_new = NEW.movimiento_id_movimiento_cese,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cese_movimiento',
								campo = 'movimiento_id_movimiento_new',
								registro_id = NEW.idcese,
								val_old = NULL,
								val_new = NEW.movimiento_id_movimiento_new,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `cese_movimiento_update` BEFORE UPDATE ON `cese_movimiento` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF NOT (OLD.idcese <=> NEW.idcese) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'cese_movimiento',
										campo = 'idcese',
										registro_id = NEW.idcese,
										val_old = OLD.idcese,
										val_new = NEW.idcese,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF NOT (OLD.fecha_cese <=> NEW.fecha_cese) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'cese_movimiento',
										campo = 'fecha_cese',
										registro_id = NEW.idcese,
										val_old = OLD.fecha_cese,
										val_new = NEW.fecha_cese,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF NOT (OLD.observacion <=> NEW.observacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'cese_movimiento',
										campo = 'observacion',
										registro_id = NEW.idcese,
										val_old = OLD.observacion,
										val_new = NEW.observacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF NOT (OLD.movimiento_id_movimiento <=> NEW.movimiento_id_movimiento) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'cese_movimiento',
										campo = 'movimiento_id_movimiento',
										registro_id = NEW.idcese,
										val_old = OLD.movimiento_id_movimiento,
										val_new = NEW.movimiento_id_movimiento,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF NOT (OLD.movimiento_id_movimiento_cese <=> NEW.movimiento_id_movimiento_cese) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'cese_movimiento',
										campo = 'movimiento_id_movimiento_cese',
										registro_id = NEW.idcese,
										val_old = OLD.movimiento_id_movimiento_cese,
										val_new = NEW.movimiento_id_movimiento_cese,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF NOT (OLD.movimiento_id_movimiento_new <=> NEW.movimiento_id_movimiento_new) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'cese_movimiento',
										campo = 'movimiento_id_movimiento_new',
										registro_id = NEW.idcese,
										val_old = OLD.movimiento_id_movimiento_new,
										val_new = NEW.movimiento_id_movimiento_new,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;
END
$$
DELIMITER ;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `cese_movimiento`
--
ALTER TABLE `cese_movimiento`
  ADD PRIMARY KEY (`idcese`),
  ADD KEY `fk_cese_asignacion_movimiento1_idx` (`movimiento_id_movimiento`),
  ADD KEY `fk_cese_asignacion_movimiento2_idx` (`movimiento_id_movimiento_cese`),
  ADD KEY `fk_cese_movimiento_movimiento3_idx` (`movimiento_id_movimiento_new`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `cese_movimiento`
--
ALTER TABLE `cese_movimiento`
  MODIFY `idcese` int NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `cese_movimiento`
--
ALTER TABLE `cese_movimiento`
  ADD CONSTRAINT `fk_cese_movimiento_movimiento1` FOREIGN KEY (`movimiento_id_movimiento`) REFERENCES `movimiento` (`id_movimiento`),
  ADD CONSTRAINT `fk_cese_movimiento_movimiento2` FOREIGN KEY (`movimiento_id_movimiento_cese`) REFERENCES `movimiento` (`id_movimiento`),
  ADD CONSTRAINT `fk_cese_movimiento_movimiento3` FOREIGN KEY (`movimiento_id_movimiento_new`) REFERENCES `movimiento` (`id_movimiento`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
