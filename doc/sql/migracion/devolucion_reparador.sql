-- phpMyAdmin SQL Dump
-- version 4.9.5deb2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 12-06-2023 a las 12:27:07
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
-- Estructura de tabla para la tabla `devolucion_reparador`
--

CREATE TABLE `devolucion_reparador` (
  `id_devolucion_reparador` int NOT NULL,
  `condicion` enum('REPARADO','NO REPARADO') NOT NULL,
  `fecha_devolucion` date NOT NULL,
  `apenom_receptor` varchar(255) NOT NULL,
  `observacion` varchar(255) DEFAULT NULL,
  `movimiento_id_movimiento` int NOT NULL,
  `envio_reparacion_id_envio_reparacion` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Disparadores `devolucion_reparador`
--
DELIMITER $$
CREATE TRIGGER `devolucion_reparador_delete` BEFORE DELETE ON `devolucion_reparador` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion_reparador',
								campo = 'condicion',
								registro_id = OLD.id_devolucion_reparador,
								val_old = OLD.condicion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion_reparador',
								campo = 'fecha_devolucion',
								registro_id = OLD.id_devolucion_reparador,
								val_old = OLD.fecha_devolucion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion_reparador',
								campo = 'apenom_receptor',
								registro_id = OLD.id_devolucion_reparador,
								val_old = OLD.apenom_receptor,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion_reparador',
								campo = 'observacion',
								registro_id = OLD.id_devolucion_reparador,
								val_old = OLD.observacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion_reparador',
								campo = 'movimiento_id_movimiento',
								registro_id = OLD.id_devolucion_reparador,
								val_old = OLD.movimiento_id_movimiento,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion_reparador',
								campo = 'envio_reparacion_id_envio_reparacion',
								registro_id = OLD.id_devolucion_reparador,
								val_old = OLD.envio_reparacion_id_envio_reparacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `devolucion_reparador_insert` AFTER INSERT ON `devolucion_reparador` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion_reparador',
								campo = 'condicion',
								registro_id = NEW.id_devolucion_reparador,
								val_old = NULL,
								val_new = NEW.condicion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion_reparador',
								campo = 'fecha_devolucion',
								registro_id = NEW.id_devolucion_reparador,
								val_old = NULL,
								val_new = NEW.fecha_devolucion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion_reparador',
								campo = 'apenom_receptor',
								registro_id = NEW.id_devolucion_reparador,
								val_old = NULL,
								val_new = NEW.apenom_receptor,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion_reparador',
								campo = 'observacion',
								registro_id = NEW.id_devolucion_reparador,
								val_old = NULL,
								val_new = NEW.observacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion_reparador',
								campo = 'movimiento_id_movimiento',
								registro_id = NEW.id_devolucion_reparador,
								val_old = NULL,
								val_new = NEW.movimiento_id_movimiento,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion_reparador',
								campo = 'envio_reparacion_id_envio_reparacion',
								registro_id = NEW.id_devolucion_reparador,
								val_old = NULL,
								val_new = NEW.envio_reparacion_id_envio_reparacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `devolucion_reparador_update` BEFORE UPDATE ON `devolucion_reparador` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.condicion <=> NEW.condicion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'devolucion_reparador',
										campo = 'condicion',
										registro_id = NEW.id_devolucion_reparador,
										val_old = OLD.condicion,
										val_new = NEW.condicion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_devolucion <=> NEW.fecha_devolucion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'devolucion_reparador',
										campo = 'fecha_devolucion',
										registro_id = NEW.id_devolucion_reparador,
										val_old = OLD.fecha_devolucion,
										val_new = NEW.fecha_devolucion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.apenom_receptor <=> NEW.apenom_receptor) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'devolucion_reparador',
										campo = 'apenom_receptor',
										registro_id = NEW.id_devolucion_reparador,
										val_old = OLD.apenom_receptor,
										val_new = NEW.apenom_receptor,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.observacion <=> NEW.observacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'devolucion_reparador',
										campo = 'observacion',
										registro_id = NEW.id_devolucion_reparador,
										val_old = OLD.observacion,
										val_new = NEW.observacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.movimiento_id_movimiento <=> NEW.movimiento_id_movimiento) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'devolucion_reparador',
										campo = 'movimiento_id_movimiento',
										registro_id = NEW.id_devolucion_reparador,
										val_old = OLD.movimiento_id_movimiento,
										val_new = NEW.movimiento_id_movimiento,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.envio_reparacion_id_envio_reparacion <=> NEW.envio_reparacion_id_envio_reparacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'devolucion_reparador',
										campo = 'envio_reparacion_id_envio_reparacion',
										registro_id = NEW.id_devolucion_reparador,
										val_old = OLD.envio_reparacion_id_envio_reparacion,
										val_new = NEW.envio_reparacion_id_envio_reparacion,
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
-- Indices de la tabla `devolucion_reparador`
--
ALTER TABLE `devolucion_reparador`
  ADD PRIMARY KEY (`id_devolucion_reparador`),
  ADD KEY `fk_devolucion_reparador_movimiento1_idx` (`movimiento_id_movimiento`),
  ADD KEY `fk_devolucion_reparador_envio_reparacion1_idx` (`envio_reparacion_id_envio_reparacion`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `devolucion_reparador`
--
ALTER TABLE `devolucion_reparador`
  MODIFY `id_devolucion_reparador` int NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `devolucion_reparador`
--
ALTER TABLE `devolucion_reparador`
  ADD CONSTRAINT `fk_devolucion_reparador_envio_reparacion1` FOREIGN KEY (`envio_reparacion_id_envio_reparacion`) REFERENCES `envio_reparacion` (`id_envio_reparacion`),
  ADD CONSTRAINT `fk_devolucion_reparador_movimiento1` FOREIGN KEY (`movimiento_id_movimiento`) REFERENCES `movimiento` (`id_movimiento`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
