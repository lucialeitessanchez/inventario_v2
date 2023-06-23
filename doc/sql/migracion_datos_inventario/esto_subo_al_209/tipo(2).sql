-- phpMyAdmin SQL Dump
-- version 4.9.5deb2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 21-06-2023 a las 09:14:58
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
-- Estructura de tabla para la tabla `tipo`
--

CREATE TABLE `tipo` (
  `id_tipo` int NOT NULL,
  `nombre_tipo` varchar(100) NOT NULL,
  `clasificacion` enum('BI','BU') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `tipo`
--

INSERT INTO `tipo` (`id_tipo`, `nombre_tipo`, `clasificacion`) VALUES
(1, 'Muebles para oficina', 'BU'),
(2, 'Equipo de audio y sonido', 'BI'),
(3, 'Utileria', 'BU'),
(4, 'Télefono', 'BI'),
(5, 'Accesorio', 'BU'),
(6, 'Monitor', 'BI'),
(7, 'Computadora', 'BI'),
(9, 'Camara', 'BI'),
(11, 'Auricular', 'BI'),
(12, 'Accesorio informatico', 'BI'),
(13, 'Libreria', 'BU'),
(14, 'Electrodomesticos', 'BU'),
(15, 'Herramienta para automotores', 'BU'),
(16, 'Articulo y Equipamiento para el hogar', 'BU'),
(19, 'Electricidad e Iluminacion', 'BU'),
(20, 'Mobiliario', 'BU'),
(21, 'Instrumentos Médicos', 'BU'),
(22, 'Artículos para bebé', 'BU');

--
-- Disparadores `tipo`
--
DELIMITER $$
CREATE TRIGGER `tipo_delete` BEFORE DELETE ON `tipo` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'tipo',
								campo = 'nombre_tipo',
								registro_id = OLD.id_tipo,
								val_old = OLD.nombre_tipo,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'tipo',
								campo = 'clasificacion',
								registro_id = OLD.id_tipo,
								val_old = OLD.clasificacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `tipo_insert` AFTER INSERT ON `tipo` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'tipo',
								campo = 'nombre_tipo',
								registro_id = NEW.id_tipo,
								val_old = NULL,
								val_new = NEW.nombre_tipo,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'tipo',
								campo = 'clasificacion',
								registro_id = NEW.id_tipo,
								val_old = NULL,
								val_new = NEW.clasificacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `tipo_update` BEFORE UPDATE ON `tipo` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.nombre_tipo <=> NEW.nombre_tipo) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'tipo',
										campo = 'nombre_tipo',
										registro_id = NEW.id_tipo,
										val_old = OLD.nombre_tipo,
										val_new = NEW.nombre_tipo,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.clasificacion <=> NEW.clasificacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'tipo',
										campo = 'clasificacion',
										registro_id = NEW.id_tipo,
										val_old = OLD.clasificacion,
										val_new = NEW.clasificacion,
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
-- Indices de la tabla `tipo`
--
ALTER TABLE `tipo`
  ADD PRIMARY KEY (`id_tipo`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `tipo`
--
ALTER TABLE `tipo`
  MODIFY `id_tipo` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
