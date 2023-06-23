-- phpMyAdmin SQL Dump
-- version 4.9.5deb2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 12-06-2023 a las 12:26:27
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
-- Estructura de tabla para la tabla `devolucion`
--

CREATE TABLE `devolucion` (
  `iddevolucion` int NOT NULL COMMENT 'nro comprobante de devolucion',
  `fecha_devolucion` date NOT NULL,
  `condicion_bi_devuelto` varchar(255) DEFAULT NULL,
  `observacion` varchar(255) DEFAULT NULL,
  `apenom_quien_devuelve` varchar(255) DEFAULT NULL,
  `apenom_receptor_firmante` varchar(255) DEFAULT NULL,
  `movimiento_id_movimiento` int NOT NULL,
  `prestamo_id_prestamo` int NOT NULL,
  `fecha_baja` date DEFAULT NULL COMMENT 'solo por error de carga'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Disparadores `devolucion`
--
DELIMITER $$
CREATE TRIGGER `devolucion_delete` BEFORE DELETE ON `devolucion` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion',
								campo = 'fecha_devolucion',
								registro_id = OLD.iddevolucion,
								val_old = OLD.fecha_devolucion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion',
								campo = 'condicion_bi_devuelto',
								registro_id = OLD.iddevolucion,
								val_old = OLD.condicion_bi_devuelto,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion',
								campo = 'observacion',
								registro_id = OLD.iddevolucion,
								val_old = OLD.observacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion',
								campo = 'apenom_quien_devuelve',
								registro_id = OLD.iddevolucion,
								val_old = OLD.apenom_quien_devuelve,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion',
								campo = 'apenom_receptor_firmante',
								registro_id = OLD.iddevolucion,
								val_old = OLD.apenom_receptor_firmante,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion',
								campo = 'movimiento_id_movimiento',
								registro_id = OLD.iddevolucion,
								val_old = OLD.movimiento_id_movimiento,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion',
								campo = 'prestamo_id_prestamo',
								registro_id = OLD.iddevolucion,
								val_old = OLD.prestamo_id_prestamo,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion',
								campo = 'fecha_baja',
								registro_id = OLD.iddevolucion,
								val_old = OLD.fecha_baja,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `devolucion_insert` AFTER INSERT ON `devolucion` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion',
								campo = 'fecha_devolucion',
								registro_id = NEW.iddevolucion,
								val_old = NULL,
								val_new = NEW.fecha_devolucion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion',
								campo = 'condicion_bi_devuelto',
								registro_id = NEW.iddevolucion,
								val_old = NULL,
								val_new = NEW.condicion_bi_devuelto,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion',
								campo = 'observacion',
								registro_id = NEW.iddevolucion,
								val_old = NULL,
								val_new = NEW.observacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion',
								campo = 'apenom_quien_devuelve',
								registro_id = NEW.iddevolucion,
								val_old = NULL,
								val_new = NEW.apenom_quien_devuelve,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion',
								campo = 'apenom_receptor_firmante',
								registro_id = NEW.iddevolucion,
								val_old = NULL,
								val_new = NEW.apenom_receptor_firmante,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion',
								campo = 'movimiento_id_movimiento',
								registro_id = NEW.iddevolucion,
								val_old = NULL,
								val_new = NEW.movimiento_id_movimiento,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion',
								campo = 'prestamo_id_prestamo',
								registro_id = NEW.iddevolucion,
								val_old = NULL,
								val_new = NEW.prestamo_id_prestamo,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion',
								campo = 'fecha_baja',
								registro_id = NEW.iddevolucion,
								val_old = NULL,
								val_new = NEW.fecha_baja,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `devolucion_update` BEFORE UPDATE ON `devolucion` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.fecha_devolucion <=> NEW.fecha_devolucion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'devolucion',
										campo = 'fecha_devolucion',
										registro_id = NEW.iddevolucion,
										val_old = OLD.fecha_devolucion,
										val_new = NEW.fecha_devolucion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.condicion_bi_devuelto <=> NEW.condicion_bi_devuelto) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'devolucion',
										campo = 'condicion_bi_devuelto',
										registro_id = NEW.iddevolucion,
										val_old = OLD.condicion_bi_devuelto,
										val_new = NEW.condicion_bi_devuelto,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.observacion <=> NEW.observacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'devolucion',
										campo = 'observacion',
										registro_id = NEW.iddevolucion,
										val_old = OLD.observacion,
										val_new = NEW.observacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.apenom_quien_devuelve <=> NEW.apenom_quien_devuelve) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'devolucion',
										campo = 'apenom_quien_devuelve',
										registro_id = NEW.iddevolucion,
										val_old = OLD.apenom_quien_devuelve,
										val_new = NEW.apenom_quien_devuelve,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.apenom_receptor_firmante <=> NEW.apenom_receptor_firmante) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'devolucion',
										campo = 'apenom_receptor_firmante',
										registro_id = NEW.iddevolucion,
										val_old = OLD.apenom_receptor_firmante,
										val_new = NEW.apenom_receptor_firmante,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.movimiento_id_movimiento <=> NEW.movimiento_id_movimiento) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'devolucion',
										campo = 'movimiento_id_movimiento',
										registro_id = NEW.iddevolucion,
										val_old = OLD.movimiento_id_movimiento,
										val_new = NEW.movimiento_id_movimiento,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.prestamo_id_prestamo <=> NEW.prestamo_id_prestamo) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'devolucion',
										campo = 'prestamo_id_prestamo',
										registro_id = NEW.iddevolucion,
										val_old = OLD.prestamo_id_prestamo,
										val_new = NEW.prestamo_id_prestamo,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_baja <=> NEW.fecha_baja) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'devolucion',
										campo = 'fecha_baja',
										registro_id = NEW.iddevolucion,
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
-- Indices de la tabla `devolucion`
--
ALTER TABLE `devolucion`
  ADD PRIMARY KEY (`iddevolucion`),
  ADD KEY `fk_devolucion_movimiento1_idx` (`movimiento_id_movimiento`),
  ADD KEY `fk_devolucion_prestamo1_idx` (`prestamo_id_prestamo`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `devolucion`
--
ALTER TABLE `devolucion`
  MODIFY `iddevolucion` int NOT NULL AUTO_INCREMENT COMMENT 'nro comprobante de devolucion';

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `devolucion`
--
ALTER TABLE `devolucion`
  ADD CONSTRAINT `fk_devolucion_movimiento1` FOREIGN KEY (`movimiento_id_movimiento`) REFERENCES `movimiento` (`id_movimiento`),
  ADD CONSTRAINT `fk_devolucion_prestamo1` FOREIGN KEY (`prestamo_id_prestamo`) REFERENCES `prestamo` (`id_prestamo`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
