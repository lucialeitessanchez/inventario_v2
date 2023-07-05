-- phpMyAdmin SQL Dump
-- version 4.9.5deb2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 21-06-2023 a las 09:13:35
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
-- Estructura de tabla para la tabla `reparador`
--

CREATE TABLE `reparador` (
  `id_reparador` int NOT NULL,
  `reparador` varchar(255) NOT NULL,
  `domicilio_reparador` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `contacto_reparador` varchar(255) NOT NULL,
  `telefono_reparador` varchar(45) DEFAULT NULL,
  `email_reparador` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Disparadores `reparador`
--
DELIMITER $$
CREATE TRIGGER `reparador_delete` BEFORE DELETE ON `reparador` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'reparador',
								campo = 'reparador',
								registro_id = OLD.id_reparador,
								val_old = OLD.reparador,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'reparador',
								campo = 'domicilio_reparador',
								registro_id = OLD.id_reparador,
								val_old = OLD.domicilio_reparador,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'reparador',
								campo = 'contacto_reparador',
								registro_id = OLD.id_reparador,
								val_old = OLD.contacto_reparador,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'reparador',
								campo = 'telefono_reparador',
								registro_id = OLD.id_reparador,
								val_old = OLD.telefono_reparador,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'reparador',
								campo = 'email_reparador',
								registro_id = OLD.id_reparador,
								val_old = OLD.email_reparador,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `reparador_insert` AFTER INSERT ON `reparador` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'reparador',
								campo = 'reparador',
								registro_id = NEW.id_reparador,
								val_old = NULL,
								val_new = NEW.reparador,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'reparador',
								campo = 'domicilio_reparador',
								registro_id = NEW.id_reparador,
								val_old = NULL,
								val_new = NEW.domicilio_reparador,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'reparador',
								campo = 'contacto_reparador',
								registro_id = NEW.id_reparador,
								val_old = NULL,
								val_new = NEW.contacto_reparador,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'reparador',
								campo = 'telefono_reparador',
								registro_id = NEW.id_reparador,
								val_old = NULL,
								val_new = NEW.telefono_reparador,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'reparador',
								campo = 'email_reparador',
								registro_id = NEW.id_reparador,
								val_old = NULL,
								val_new = NEW.email_reparador,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `reparador_update` BEFORE UPDATE ON `reparador` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.reparador <=> NEW.reparador) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'reparador',
										campo = 'reparador',
										registro_id = NEW.id_reparador,
										val_old = OLD.reparador,
										val_new = NEW.reparador,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.domicilio_reparador <=> NEW.domicilio_reparador) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'reparador',
										campo = 'domicilio_reparador',
										registro_id = NEW.id_reparador,
										val_old = OLD.domicilio_reparador,
										val_new = NEW.domicilio_reparador,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.contacto_reparador <=> NEW.contacto_reparador) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'reparador',
										campo = 'contacto_reparador',
										registro_id = NEW.id_reparador,
										val_old = OLD.contacto_reparador,
										val_new = NEW.contacto_reparador,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.telefono_reparador <=> NEW.telefono_reparador) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'reparador',
										campo = 'telefono_reparador',
										registro_id = NEW.id_reparador,
										val_old = OLD.telefono_reparador,
										val_new = NEW.telefono_reparador,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.email_reparador <=> NEW.email_reparador) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'reparador',
										campo = 'email_reparador',
										registro_id = NEW.id_reparador,
										val_old = OLD.email_reparador,
										val_new = NEW.email_reparador,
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
-- Indices de la tabla `reparador`
--
ALTER TABLE `reparador`
  ADD PRIMARY KEY (`id_reparador`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `reparador`
--
ALTER TABLE `reparador`
  MODIFY `id_reparador` int NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
