-- phpMyAdmin SQL Dump
-- version 4.9.5deb2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 21-06-2023 a las 09:15:12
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
-- Estructura de tabla para la tabla `tipo_adquisicion`
--

CREATE TABLE `tipo_adquisicion` (
  `idtipo_adquisicion` int NOT NULL,
  `tipo_adquisicion` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `tipo_adquisicion`
--

INSERT INTO `tipo_adquisicion` (`idtipo_adquisicion`, `tipo_adquisicion`) VALUES
(1, 'Compra por Licitación'),
(2, 'Compra por Gestión Directa'),
(3, 'Compra por Habilitación'),
(4, 'Préstamo'),
(5, 'Heredado'),
(6, 'Donación'),
(7, 'Otros');

--
-- Disparadores `tipo_adquisicion`
--
DELIMITER $$
CREATE TRIGGER `tipo_adquisicion_delete` BEFORE DELETE ON `tipo_adquisicion` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'tipo_adquisicion',
								campo = 'tipo_adquisicion',
								registro_id = OLD.idtipo_adquisicion,
								val_old = OLD.tipo_adquisicion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `tipo_adquisicion_insert` AFTER INSERT ON `tipo_adquisicion` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'tipo_adquisicion',
								campo = 'tipo_adquisicion',
								registro_id = NEW.idtipo_adquisicion,
								val_old = NULL,
								val_new = NEW.tipo_adquisicion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `tipo_adquisicion_update` BEFORE UPDATE ON `tipo_adquisicion` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.tipo_adquisicion <=> NEW.tipo_adquisicion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'tipo_adquisicion',
										campo = 'tipo_adquisicion',
										registro_id = NEW.idtipo_adquisicion,
										val_old = OLD.tipo_adquisicion,
										val_new = NEW.tipo_adquisicion,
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
-- Indices de la tabla `tipo_adquisicion`
--
ALTER TABLE `tipo_adquisicion`
  ADD PRIMARY KEY (`idtipo_adquisicion`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `tipo_adquisicion`
--
ALTER TABLE `tipo_adquisicion`
  MODIFY `idtipo_adquisicion` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
