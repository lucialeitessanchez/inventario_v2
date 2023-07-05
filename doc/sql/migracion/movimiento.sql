-- phpMyAdmin SQL Dump
-- version 4.9.5deb2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 12-06-2023 a las 12:32:38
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
-- Estructura de tabla para la tabla `movimiento`
--

CREATE TABLE `movimiento` (
  `id_movimiento` int NOT NULL,
  `fecha_movimiento` date NOT NULL,
  `tipo_movimiento_idtipo_movimiento` int NOT NULL,
  `bien_id_bien` int NOT NULL,
  `oficina_id_oficina` int NOT NULL,
  `ubicacion_id_ubicacion` int NOT NULL,
  `estado_bien` enum('ACTIVO','INACTIVO','BAJA') NOT NULL COMMENT 'es el estado que esta en rama',
  `observacion` varchar(255) DEFAULT NULL,
  `usuario_alta` varchar(100) NOT NULL,
  `fecha_alta` datetime NOT NULL,
  `fecha_baja` datetime DEFAULT NULL COMMENT 'baja solo por error de carga',
  `responsable_id_responsable_func` int DEFAULT NULL,
  `responsable_id_responsable_planta` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Disparadores `movimiento`
--
DELIMITER $$
CREATE TRIGGER `movimiento_delete` BEFORE DELETE ON `movimiento` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'fecha_movimiento',
								registro_id = OLD.id_movimiento,
								val_old = OLD.fecha_movimiento,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'tipo_movimiento_idtipo_movimiento',
								registro_id = OLD.id_movimiento,
								val_old = OLD.tipo_movimiento_idtipo_movimiento,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'bien_id_bien',
								registro_id = OLD.id_movimiento,
								val_old = OLD.bien_id_bien,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'oficina_id_oficina',
								registro_id = OLD.id_movimiento,
								val_old = OLD.oficina_id_oficina,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'ubicacion_id_ubicacion',
								registro_id = OLD.id_movimiento,
								val_old = OLD.ubicacion_id_ubicacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'estado_bien',
								registro_id = OLD.id_movimiento,
								val_old = OLD.estado_bien,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'observacion',
								registro_id = OLD.id_movimiento,
								val_old = OLD.observacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'usuario_alta',
								registro_id = OLD.id_movimiento,
								val_old = OLD.usuario_alta,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'fecha_alta',
								registro_id = OLD.id_movimiento,
								val_old = OLD.fecha_alta,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'fecha_baja',
								registro_id = OLD.id_movimiento,
								val_old = OLD.fecha_baja,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'responsable_id_responsable_func',
								registro_id = OLD.id_movimiento,
								val_old = OLD.responsable_id_responsable_func,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'responsable_id_responsable_planta',
								registro_id = OLD.id_movimiento,
								val_old = OLD.responsable_id_responsable_planta,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `movimiento_insert` AFTER INSERT ON `movimiento` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'fecha_movimiento',
								registro_id = NEW.id_movimiento,
								val_old = NULL,
								val_new = NEW.fecha_movimiento,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'tipo_movimiento_idtipo_movimiento',
								registro_id = NEW.id_movimiento,
								val_old = NULL,
								val_new = NEW.tipo_movimiento_idtipo_movimiento,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'bien_id_bien',
								registro_id = NEW.id_movimiento,
								val_old = NULL,
								val_new = NEW.bien_id_bien,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'oficina_id_oficina',
								registro_id = NEW.id_movimiento,
								val_old = NULL,
								val_new = NEW.oficina_id_oficina,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'ubicacion_id_ubicacion',
								registro_id = NEW.id_movimiento,
								val_old = NULL,
								val_new = NEW.ubicacion_id_ubicacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'estado_bien',
								registro_id = NEW.id_movimiento,
								val_old = NULL,
								val_new = NEW.estado_bien,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'observacion',
								registro_id = NEW.id_movimiento,
								val_old = NULL,
								val_new = NEW.observacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'usuario_alta',
								registro_id = NEW.id_movimiento,
								val_old = NULL,
								val_new = NEW.usuario_alta,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'fecha_alta',
								registro_id = NEW.id_movimiento,
								val_old = NULL,
								val_new = NEW.fecha_alta,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'fecha_baja',
								registro_id = NEW.id_movimiento,
								val_old = NULL,
								val_new = NEW.fecha_baja,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'responsable_id_responsable_func',
								registro_id = NEW.id_movimiento,
								val_old = NULL,
								val_new = NEW.responsable_id_responsable_func,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'responsable_id_responsable_planta',
								registro_id = NEW.id_movimiento,
								val_old = NULL,
								val_new = NEW.responsable_id_responsable_planta,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `movimiento_update` BEFORE UPDATE ON `movimiento` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.fecha_movimiento <=> NEW.fecha_movimiento) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'movimiento',
										campo = 'fecha_movimiento',
										registro_id = NEW.id_movimiento,
										val_old = OLD.fecha_movimiento,
										val_new = NEW.fecha_movimiento,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.tipo_movimiento_idtipo_movimiento <=> NEW.tipo_movimiento_idtipo_movimiento) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'movimiento',
										campo = 'tipo_movimiento_idtipo_movimiento',
										registro_id = NEW.id_movimiento,
										val_old = OLD.tipo_movimiento_idtipo_movimiento,
										val_new = NEW.tipo_movimiento_idtipo_movimiento,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.bien_id_bien <=> NEW.bien_id_bien) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'movimiento',
										campo = 'bien_id_bien',
										registro_id = NEW.id_movimiento,
										val_old = OLD.bien_id_bien,
										val_new = NEW.bien_id_bien,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.oficina_id_oficina <=> NEW.oficina_id_oficina) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'movimiento',
										campo = 'oficina_id_oficina',
										registro_id = NEW.id_movimiento,
										val_old = OLD.oficina_id_oficina,
										val_new = NEW.oficina_id_oficina,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.ubicacion_id_ubicacion <=> NEW.ubicacion_id_ubicacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'movimiento',
										campo = 'ubicacion_id_ubicacion',
										registro_id = NEW.id_movimiento,
										val_old = OLD.ubicacion_id_ubicacion,
										val_new = NEW.ubicacion_id_ubicacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.estado_bien <=> NEW.estado_bien) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'movimiento',
										campo = 'estado_bien',
										registro_id = NEW.id_movimiento,
										val_old = OLD.estado_bien,
										val_new = NEW.estado_bien,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.observacion <=> NEW.observacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'movimiento',
										campo = 'observacion',
										registro_id = NEW.id_movimiento,
										val_old = OLD.observacion,
										val_new = NEW.observacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.usuario_alta <=> NEW.usuario_alta) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'movimiento',
										campo = 'usuario_alta',
										registro_id = NEW.id_movimiento,
										val_old = OLD.usuario_alta,
										val_new = NEW.usuario_alta,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_alta <=> NEW.fecha_alta) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'movimiento',
										campo = 'fecha_alta',
										registro_id = NEW.id_movimiento,
										val_old = OLD.fecha_alta,
										val_new = NEW.fecha_alta,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_baja <=> NEW.fecha_baja) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'movimiento',
										campo = 'fecha_baja',
										registro_id = NEW.id_movimiento,
										val_old = OLD.fecha_baja,
										val_new = NEW.fecha_baja,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.responsable_id_responsable_func <=> NEW.responsable_id_responsable_func) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'movimiento',
										campo = 'responsable_id_responsable_func',
										registro_id = NEW.id_movimiento,
										val_old = OLD.responsable_id_responsable_func,
										val_new = NEW.responsable_id_responsable_func,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.responsable_id_responsable_planta <=> NEW.responsable_id_responsable_planta) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'movimiento',
										campo = 'responsable_id_responsable_planta',
										registro_id = NEW.id_movimiento,
										val_old = OLD.responsable_id_responsable_planta,
										val_new = NEW.responsable_id_responsable_planta,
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
-- Indices de la tabla `movimiento`
--
ALTER TABLE `movimiento`
  ADD PRIMARY KEY (`id_movimiento`),
  ADD KEY `fk_movimiento_tipo_movimiento1_idx` (`tipo_movimiento_idtipo_movimiento`),
  ADD KEY `fk_movimiento_bien1_idx` (`bien_id_bien`),
  ADD KEY `fk_movimiento_responsable1_idx` (`responsable_id_responsable_func`),
  ADD KEY `fk_movimiento_responsable2_idx` (`responsable_id_responsable_planta`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `movimiento`
--
ALTER TABLE `movimiento`
  MODIFY `id_movimiento` int NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `movimiento`
--
ALTER TABLE `movimiento`
  ADD CONSTRAINT `fk_movimiento_bien1` FOREIGN KEY (`bien_id_bien`) REFERENCES `bien` (`id_bien`),
  ADD CONSTRAINT `fk_movimiento_responsable1` FOREIGN KEY (`responsable_id_responsable_func`) REFERENCES `responsable` (`id_responsable`),
  ADD CONSTRAINT `fk_movimiento_responsable2` FOREIGN KEY (`responsable_id_responsable_planta`) REFERENCES `responsable` (`id_responsable`),
  ADD CONSTRAINT `fk_movimiento_tipo_movimiento1` FOREIGN KEY (`tipo_movimiento_idtipo_movimiento`) REFERENCES `tipo_movimiento` (`idtipo_movimiento`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
