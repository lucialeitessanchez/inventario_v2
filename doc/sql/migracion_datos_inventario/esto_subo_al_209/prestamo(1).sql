-- phpMyAdmin SQL Dump
-- version 4.9.5deb2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 21-06-2023 a las 09:12:34
-- Versión del servidor: 8.0.33-0ubuntu0.20.04.2
-- Versión de PHP: 7.2.34-39+ubuntu20.04.1+deb.sury.org+1

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `migyd_inventario`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `prestamo`
--

CREATE TABLE `prestamo` (
  `id_prestamo` int NOT NULL,
  `movimiento_id_movimiento` int NOT NULL COMMENT 'numero comprobante de prestamo',
  `fecha_prestamo` date NOT NULL,
  `fecha_estimada_devolucion` date NOT NULL,
  `condicion_bi_prestado` varchar(255) DEFAULT NULL,
  `apenom_quien_entrego` varchar(255) NOT NULL,
  `apenom_receptor_firmante` varchar(255) DEFAULT NULL,
  `observacion` varchar(255) DEFAULT NULL,
  `fecha_baja` datetime DEFAULT NULL COMMENT 'solo para error de carga'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Disparadores `prestamo`
--
DELIMITER $$
CREATE TRIGGER `prestamo_delete` BEFORE DELETE ON `prestamo` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'prestamo',
								campo = 'movimiento_id_movimiento',
								registro_id = OLD.id_prestamo,
								val_old = OLD.movimiento_id_movimiento,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'prestamo',
								campo = 'fecha_prestamo',
								registro_id = OLD.id_prestamo,
								val_old = OLD.fecha_prestamo,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'prestamo',
								campo = 'fecha_estimada_devolucion',
								registro_id = OLD.id_prestamo,
								val_old = OLD.fecha_estimada_devolucion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'prestamo',
								campo = 'condicion_bi_prestado',
								registro_id = OLD.id_prestamo,
								val_old = OLD.condicion_bi_prestado,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'prestamo',
								campo = 'apenom_quien_entrego',
								registro_id = OLD.id_prestamo,
								val_old = OLD.apenom_quien_entrego,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'prestamo',
								campo = 'apenom_receptor_firmante',
								registro_id = OLD.id_prestamo,
								val_old = OLD.apenom_receptor_firmante,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'prestamo',
								campo = 'observacion',
								registro_id = OLD.id_prestamo,
								val_old = OLD.observacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'prestamo',
								campo = 'fecha_baja',
								registro_id = OLD.id_prestamo,
								val_old = OLD.fecha_baja,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `prestamo_insert` AFTER INSERT ON `prestamo` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'prestamo',
								campo = 'movimiento_id_movimiento',
								registro_id = NEW.id_prestamo,
								val_old = NULL,
								val_new = NEW.movimiento_id_movimiento,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'prestamo',
								campo = 'fecha_prestamo',
								registro_id = NEW.id_prestamo,
								val_old = NULL,
								val_new = NEW.fecha_prestamo,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'prestamo',
								campo = 'fecha_estimada_devolucion',
								registro_id = NEW.id_prestamo,
								val_old = NULL,
								val_new = NEW.fecha_estimada_devolucion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'prestamo',
								campo = 'condicion_bi_prestado',
								registro_id = NEW.id_prestamo,
								val_old = NULL,
								val_new = NEW.condicion_bi_prestado,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'prestamo',
								campo = 'apenom_quien_entrego',
								registro_id = NEW.id_prestamo,
								val_old = NULL,
								val_new = NEW.apenom_quien_entrego,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'prestamo',
								campo = 'apenom_receptor_firmante',
								registro_id = NEW.id_prestamo,
								val_old = NULL,
								val_new = NEW.apenom_receptor_firmante,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'prestamo',
								campo = 'observacion',
								registro_id = NEW.id_prestamo,
								val_old = NULL,
								val_new = NEW.observacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'prestamo',
								campo = 'fecha_baja',
								registro_id = NEW.id_prestamo,
								val_old = NULL,
								val_new = NEW.fecha_baja,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `prestamo_update` BEFORE UPDATE ON `prestamo` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.movimiento_id_movimiento <=> NEW.movimiento_id_movimiento) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'prestamo',
										campo = 'movimiento_id_movimiento',
										registro_id = NEW.id_prestamo,
										val_old = OLD.movimiento_id_movimiento,
										val_new = NEW.movimiento_id_movimiento,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_prestamo <=> NEW.fecha_prestamo) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'prestamo',
										campo = 'fecha_prestamo',
										registro_id = NEW.id_prestamo,
										val_old = OLD.fecha_prestamo,
										val_new = NEW.fecha_prestamo,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_estimada_devolucion <=> NEW.fecha_estimada_devolucion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'prestamo',
										campo = 'fecha_estimada_devolucion',
										registro_id = NEW.id_prestamo,
										val_old = OLD.fecha_estimada_devolucion,
										val_new = NEW.fecha_estimada_devolucion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.condicion_bi_prestado <=> NEW.condicion_bi_prestado) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'prestamo',
										campo = 'condicion_bi_prestado',
										registro_id = NEW.id_prestamo,
										val_old = OLD.condicion_bi_prestado,
										val_new = NEW.condicion_bi_prestado,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.apenom_quien_entrego <=> NEW.apenom_quien_entrego) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'prestamo',
										campo = 'apenom_quien_entrego',
										registro_id = NEW.id_prestamo,
										val_old = OLD.apenom_quien_entrego,
										val_new = NEW.apenom_quien_entrego,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.apenom_receptor_firmante <=> NEW.apenom_receptor_firmante) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'prestamo',
										campo = 'apenom_receptor_firmante',
										registro_id = NEW.id_prestamo,
										val_old = OLD.apenom_receptor_firmante,
										val_new = NEW.apenom_receptor_firmante,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.observacion <=> NEW.observacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'prestamo',
										campo = 'observacion',
										registro_id = NEW.id_prestamo,
										val_old = OLD.observacion,
										val_new = NEW.observacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_baja <=> NEW.fecha_baja) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'prestamo',
										campo = 'fecha_baja',
										registro_id = NEW.id_prestamo,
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
-- Indices de la tabla `prestamo`
--
ALTER TABLE `prestamo`
  ADD PRIMARY KEY (`id_prestamo`),
  ADD KEY `fk_prestamo_movimiento1_idx` (`movimiento_id_movimiento`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `prestamo`
--
ALTER TABLE `prestamo`
  MODIFY `id_prestamo` int NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `prestamo`
--
ALTER TABLE `prestamo`
  ADD CONSTRAINT `fk_prestamo_movimiento1` FOREIGN KEY (`movimiento_id_movimiento`) REFERENCES `movimiento` (`id_movimiento`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
