-- phpMyAdmin SQL Dump
-- version 4.9.5deb2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 21-06-2023 a las 09:16:10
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
-- Estructura de tabla para la tabla `user_rol`
--

CREATE TABLE `user_rol` (
  `user` int NOT NULL,
  `rol` varchar(45) NOT NULL,
  `user_rol_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `user_rol`
--

INSERT INTO `user_rol` (`user`, `rol`, `user_rol_id`) VALUES
(2, 'ROLE_JERARQUICO', 1),
(3, 'ROLE_ADMIN', 2),
(1, 'ROLE_ADMIN', 3),
(4, 'ROLE_ADMIN', 4),
(5, 'ROLE_ALTA', 5),
(15, 'ROLE_ALTA', 6),
(6, 'ROLE_ALTA', 7),
(8, 'ROLE_ADMIN', 8),
(11, 'ROLE_ALTA', 9),
(9, 'ROLE_ADMIN', 10),
(10, 'ROLE_JERARQUICO', 11),
(12, 'ROLE_JERARQUICO', 12),
(7, 'ROLE_ALTA', 13),
(13, 'ROLE_JERARQUICO', 14),
(14, 'ROLE_JERARQUICO', 15),
(21, 'ROLE_JERARQUICO', 16),
(22, 'ROLE_JERARQUICO', 17);

--
-- Disparadores `user_rol`
--
DELIMITER $$
CREATE TRIGGER `user_rol_delete` BEFORE DELETE ON `user_rol` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `user_rol_insert` AFTER INSERT ON `user_rol` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `user_rol_update` BEFORE UPDATE ON `user_rol` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							END
$$
DELIMITER ;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `user_rol`
--
ALTER TABLE `user_rol`
  ADD PRIMARY KEY (`user_rol_id`),
  ADD KEY `fk_user_has_rol_rol1_idx` (`rol`),
  ADD KEY `fk_user_has_rol_user1_idx` (`user`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `user_rol`
--
ALTER TABLE `user_rol`
  MODIFY `user_rol_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `user_rol`
--
ALTER TABLE `user_rol`
  ADD CONSTRAINT `fk_user_has_rol_rol1` FOREIGN KEY (`rol`) REFERENCES `rol` (`idrol`),
  ADD CONSTRAINT `fk_user_has_rol_user1` FOREIGN KEY (`user`) REFERENCES `user` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
