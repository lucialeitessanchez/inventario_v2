-- phpMyAdmin SQL Dump
-- version 4.9.5deb2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 12-06-2023 a las 12:28:41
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
-- Estructura de tabla para la tabla `envio_reparacion`
--

CREATE TABLE `envio_reparacion` (
  `id_envio_reparacion` int NOT NULL,
  `fecha_envio` date DEFAULT NULL,
  `tipo_reparacion` enum('GARANTIA','DIRECTA') NOT NULL,
  `fecha_estimada_devolucion` date DEFAULT NULL,
  `domicilio_reparador` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `contacto_reparador` varchar(255) NOT NULL COMMENT 'nombre o dato de con quien comunicarse',
  `telefono` varchar(45) NOT NULL,
  `email` varchar(45) DEFAULT NULL,
  `observacion` varchar(255) DEFAULT NULL,
  `fecha_baja` datetime DEFAULT NULL COMMENT 'solo por error de carga',
  `movimiento_id_movimiento` int NOT NULL,
  `bi_daniado_id_bi_daniado` int NOT NULL,
  `reparador_id_reparador` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Disparadores `envio_reparacion`
--
DELIMITER $$
CREATE TRIGGER `envio_reparacion_delete` BEFORE DELETE ON `envio_reparacion` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'fecha_envio',
								registro_id = OLD.id_envio_reparacion,
								val_old = OLD.fecha_envio,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'tipo_reparacion',
								registro_id = OLD.id_envio_reparacion,
								val_old = OLD.tipo_reparacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'fecha_estimada_devolucion',
								registro_id = OLD.id_envio_reparacion,
								val_old = OLD.fecha_estimada_devolucion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'domicilio_reparador',
								registro_id = OLD.id_envio_reparacion,
								val_old = OLD.domicilio_reparador,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'contacto_reparador',
								registro_id = OLD.id_envio_reparacion,
								val_old = OLD.contacto_reparador,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'telefono',
								registro_id = OLD.id_envio_reparacion,
								val_old = OLD.telefono,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'email',
								registro_id = OLD.id_envio_reparacion,
								val_old = OLD.email,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'observacion',
								registro_id = OLD.id_envio_reparacion,
								val_old = OLD.observacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'fecha_baja',
								registro_id = OLD.id_envio_reparacion,
								val_old = OLD.fecha_baja,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'movimiento_id_movimiento',
								registro_id = OLD.id_envio_reparacion,
								val_old = OLD.movimiento_id_movimiento,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'bi_daniado_id_bi_daniado',
								registro_id = OLD.id_envio_reparacion,
								val_old = OLD.bi_daniado_id_bi_daniado,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'reparador_id_reparador',
								registro_id = OLD.id_envio_reparacion,
								val_old = OLD.reparador_id_reparador,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `envio_reparacion_insert` AFTER INSERT ON `envio_reparacion` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'fecha_envio',
								registro_id = NEW.id_envio_reparacion,
								val_old = NULL,
								val_new = NEW.fecha_envio,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'tipo_reparacion',
								registro_id = NEW.id_envio_reparacion,
								val_old = NULL,
								val_new = NEW.tipo_reparacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'fecha_estimada_devolucion',
								registro_id = NEW.id_envio_reparacion,
								val_old = NULL,
								val_new = NEW.fecha_estimada_devolucion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'domicilio_reparador',
								registro_id = NEW.id_envio_reparacion,
								val_old = NULL,
								val_new = NEW.domicilio_reparador,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'contacto_reparador',
								registro_id = NEW.id_envio_reparacion,
								val_old = NULL,
								val_new = NEW.contacto_reparador,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'telefono',
								registro_id = NEW.id_envio_reparacion,
								val_old = NULL,
								val_new = NEW.telefono,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'email',
								registro_id = NEW.id_envio_reparacion,
								val_old = NULL,
								val_new = NEW.email,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'observacion',
								registro_id = NEW.id_envio_reparacion,
								val_old = NULL,
								val_new = NEW.observacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'fecha_baja',
								registro_id = NEW.id_envio_reparacion,
								val_old = NULL,
								val_new = NEW.fecha_baja,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'movimiento_id_movimiento',
								registro_id = NEW.id_envio_reparacion,
								val_old = NULL,
								val_new = NEW.movimiento_id_movimiento,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'bi_daniado_id_bi_daniado',
								registro_id = NEW.id_envio_reparacion,
								val_old = NULL,
								val_new = NEW.bi_daniado_id_bi_daniado,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'reparador_id_reparador',
								registro_id = NEW.id_envio_reparacion,
								val_old = NULL,
								val_new = NEW.reparador_id_reparador,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `envio_reparacion_update` BEFORE UPDATE ON `envio_reparacion` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.fecha_envio <=> NEW.fecha_envio) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'envio_reparacion',
										campo = 'fecha_envio',
										registro_id = NEW.id_envio_reparacion,
										val_old = OLD.fecha_envio,
										val_new = NEW.fecha_envio,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.tipo_reparacion <=> NEW.tipo_reparacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'envio_reparacion',
										campo = 'tipo_reparacion',
										registro_id = NEW.id_envio_reparacion,
										val_old = OLD.tipo_reparacion,
										val_new = NEW.tipo_reparacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_estimada_devolucion <=> NEW.fecha_estimada_devolucion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'envio_reparacion',
										campo = 'fecha_estimada_devolucion',
										registro_id = NEW.id_envio_reparacion,
										val_old = OLD.fecha_estimada_devolucion,
										val_new = NEW.fecha_estimada_devolucion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.domicilio_reparador <=> NEW.domicilio_reparador) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'envio_reparacion',
										campo = 'domicilio_reparador',
										registro_id = NEW.id_envio_reparacion,
										val_old = OLD.domicilio_reparador,
										val_new = NEW.domicilio_reparador,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.contacto_reparador <=> NEW.contacto_reparador) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'envio_reparacion',
										campo = 'contacto_reparador',
										registro_id = NEW.id_envio_reparacion,
										val_old = OLD.contacto_reparador,
										val_new = NEW.contacto_reparador,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.telefono <=> NEW.telefono) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'envio_reparacion',
										campo = 'telefono',
										registro_id = NEW.id_envio_reparacion,
										val_old = OLD.telefono,
										val_new = NEW.telefono,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.email <=> NEW.email) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'envio_reparacion',
										campo = 'email',
										registro_id = NEW.id_envio_reparacion,
										val_old = OLD.email,
										val_new = NEW.email,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.observacion <=> NEW.observacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'envio_reparacion',
										campo = 'observacion',
										registro_id = NEW.id_envio_reparacion,
										val_old = OLD.observacion,
										val_new = NEW.observacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_baja <=> NEW.fecha_baja) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'envio_reparacion',
										campo = 'fecha_baja',
										registro_id = NEW.id_envio_reparacion,
										val_old = OLD.fecha_baja,
										val_new = NEW.fecha_baja,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.movimiento_id_movimiento <=> NEW.movimiento_id_movimiento) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'envio_reparacion',
										campo = 'movimiento_id_movimiento',
										registro_id = NEW.id_envio_reparacion,
										val_old = OLD.movimiento_id_movimiento,
										val_new = NEW.movimiento_id_movimiento,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.bi_daniado_id_bi_daniado <=> NEW.bi_daniado_id_bi_daniado) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'envio_reparacion',
										campo = 'bi_daniado_id_bi_daniado',
										registro_id = NEW.id_envio_reparacion,
										val_old = OLD.bi_daniado_id_bi_daniado,
										val_new = NEW.bi_daniado_id_bi_daniado,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.reparador_id_reparador <=> NEW.reparador_id_reparador) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'envio_reparacion',
										campo = 'reparador_id_reparador',
										registro_id = NEW.id_envio_reparacion,
										val_old = OLD.reparador_id_reparador,
										val_new = NEW.reparador_id_reparador,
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
-- Indices de la tabla `envio_reparacion`
--
ALTER TABLE `envio_reparacion`
  ADD PRIMARY KEY (`id_envio_reparacion`),
  ADD KEY `fk_envio_reparacion_movimiento1_idx` (`movimiento_id_movimiento`),
  ADD KEY `fk_envio_reparacion_bi_daniado1_idx` (`bi_daniado_id_bi_daniado`),
  ADD KEY `fk_envio_reparacion_reparador1_idx` (`reparador_id_reparador`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `envio_reparacion`
--
ALTER TABLE `envio_reparacion`
  MODIFY `id_envio_reparacion` int NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `envio_reparacion`
--
ALTER TABLE `envio_reparacion`
  ADD CONSTRAINT `fk_envio_reparacion_bi_daniado1` FOREIGN KEY (`bi_daniado_id_bi_daniado`) REFERENCES `bi_daniado` (`id_bi_daniado`),
  ADD CONSTRAINT `fk_envio_reparacion_movimiento1` FOREIGN KEY (`movimiento_id_movimiento`) REFERENCES `movimiento` (`id_movimiento`),
  ADD CONSTRAINT `fk_envio_reparacion_reparador1` FOREIGN KEY (`reparador_id_reparador`) REFERENCES `reparador` (`id_reparador`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
