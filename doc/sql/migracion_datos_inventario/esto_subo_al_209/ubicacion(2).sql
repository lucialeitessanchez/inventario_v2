-- phpMyAdmin SQL Dump
-- version 4.9.5deb2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 21-06-2023 a las 09:15:42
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
-- Estructura de tabla para la tabla `ubicacion`
--

CREATE TABLE `ubicacion` (
  `id_ubicacion` int NOT NULL,
  `calle` varchar(150) DEFAULT NULL,
  `nro_` varchar(45) NOT NULL,
  `observacion` varchar(255) NOT NULL,
  `localidad_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `ubicacion`
--

INSERT INTO `ubicacion` (`id_ubicacion`, `calle`, `nro_`, `observacion`, `localidad_id`) VALUES
(1, 'Corrientes', '2879', '', 322),
(2, 'Salta', '2549', '', 322),
(3, 'Santa Fe', '1950', '', 284),
(4, 'PATRICIO DIEZ(CALLE15)', '1165', '', 278),
(5, 'San Jose', '1701', '', 322),
(6, 'Salvador del Carril', '2210', '', 322),
(7, 'Colodrero', '799', '', 322),
(8, 'Juan de Garay', '2967', '', 322),
(9, 'Hipolito Irigoyen', '1580', 'Administracion de fortalecimiento territorial en igualdad, género y ', 278);

--
-- Disparadores `ubicacion`
--
DELIMITER $$
CREATE TRIGGER `ubicacion_delete` BEFORE DELETE ON `ubicacion` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ubicacion',
								campo = 'calle',
								registro_id = OLD.id_ubicacion,
								val_old = OLD.calle,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ubicacion',
								campo = 'nro_',
								registro_id = OLD.id_ubicacion,
								val_old = OLD.nro_,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ubicacion',
								campo = 'observacion',
								registro_id = OLD.id_ubicacion,
								val_old = OLD.observacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ubicacion',
								campo = 'localidad_id',
								registro_id = OLD.id_ubicacion,
								val_old = OLD.localidad_id,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `ubicacion_insert` AFTER INSERT ON `ubicacion` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ubicacion',
								campo = 'calle',
								registro_id = NEW.id_ubicacion,
								val_old = NULL,
								val_new = NEW.calle,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ubicacion',
								campo = 'nro_',
								registro_id = NEW.id_ubicacion,
								val_old = NULL,
								val_new = NEW.nro_,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ubicacion',
								campo = 'observacion',
								registro_id = NEW.id_ubicacion,
								val_old = NULL,
								val_new = NEW.observacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ubicacion',
								campo = 'localidad_id',
								registro_id = NEW.id_ubicacion,
								val_old = NULL,
								val_new = NEW.localidad_id,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `ubicacion_update` BEFORE UPDATE ON `ubicacion` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.calle <=> NEW.calle) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'ubicacion',
										campo = 'calle',
										registro_id = NEW.id_ubicacion,
										val_old = OLD.calle,
										val_new = NEW.calle,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.nro_ <=> NEW.nro_) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'ubicacion',
										campo = 'nro_',
										registro_id = NEW.id_ubicacion,
										val_old = OLD.nro_,
										val_new = NEW.nro_,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.observacion <=> NEW.observacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'ubicacion',
										campo = 'observacion',
										registro_id = NEW.id_ubicacion,
										val_old = OLD.observacion,
										val_new = NEW.observacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.localidad_id <=> NEW.localidad_id) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'ubicacion',
										campo = 'localidad_id',
										registro_id = NEW.id_ubicacion,
										val_old = OLD.localidad_id,
										val_new = NEW.localidad_id,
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
-- Indices de la tabla `ubicacion`
--
ALTER TABLE `ubicacion`
  ADD PRIMARY KEY (`id_ubicacion`),
  ADD KEY `fk_ubicacion_localidad1_idx` (`localidad_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `ubicacion`
--
ALTER TABLE `ubicacion`
  MODIFY `id_ubicacion` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `ubicacion`
--
ALTER TABLE `ubicacion`
  ADD CONSTRAINT `fk_ubicacion_localidad1` FOREIGN KEY (`localidad_id`) REFERENCES `localidad` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
