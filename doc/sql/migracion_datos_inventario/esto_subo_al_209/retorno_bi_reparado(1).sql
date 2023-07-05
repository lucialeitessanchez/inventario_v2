-- phpMyAdmin SQL Dump
-- version 4.9.5deb2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 21-06-2023 a las 09:14:12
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
-- Estructura de tabla para la tabla `retorno_bi_reparado`
--

CREATE TABLE `retorno_bi_reparado` (
  `id_retorno_bi_reparado` int NOT NULL COMMENT 'nro de comprobante bi reparado',
  `fecha_retorno` date NOT NULL,
  `apenom_responsable_entrega` varchar(255) DEFAULT NULL,
  `apenom_receptor_firmante` varchar(255) DEFAULT NULL,
  `observacion` varchar(255) DEFAULT NULL,
  `movimiento_id_movimiento` int NOT NULL,
  `bi_daniado_id_bi_daniado` int NOT NULL,
  `fecha_baja` date DEFAULT NULL COMMENT 'solo por error de carga'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Disparadores `retorno_bi_reparado`
--
DELIMITER $$
CREATE TRIGGER `retorno_bi_reparado_delete` BEFORE DELETE ON `retorno_bi_reparado` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'retorno_bi_reparado',
								campo = 'fecha_retorno',
								registro_id = OLD.id_retorno_bi_reparado,
								val_old = OLD.fecha_retorno,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'retorno_bi_reparado',
								campo = 'apenom_responsable_entrega',
								registro_id = OLD.id_retorno_bi_reparado,
								val_old = OLD.apenom_responsable_entrega,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'retorno_bi_reparado',
								campo = 'apenom_receptor_firmante',
								registro_id = OLD.id_retorno_bi_reparado,
								val_old = OLD.apenom_receptor_firmante,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'retorno_bi_reparado',
								campo = 'observacion',
								registro_id = OLD.id_retorno_bi_reparado,
								val_old = OLD.observacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'retorno_bi_reparado',
								campo = 'movimiento_id_movimiento',
								registro_id = OLD.id_retorno_bi_reparado,
								val_old = OLD.movimiento_id_movimiento,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'retorno_bi_reparado',
								campo = 'bi_daniado_id_bi_daniado',
								registro_id = OLD.id_retorno_bi_reparado,
								val_old = OLD.bi_daniado_id_bi_daniado,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'retorno_bi_reparado',
								campo = 'fecha_baja',
								registro_id = OLD.id_retorno_bi_reparado,
								val_old = OLD.fecha_baja,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `retorno_bi_reparado_insert` AFTER INSERT ON `retorno_bi_reparado` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'retorno_bi_reparado',
								campo = 'fecha_retorno',
								registro_id = NEW.id_retorno_bi_reparado,
								val_old = NULL,
								val_new = NEW.fecha_retorno,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'retorno_bi_reparado',
								campo = 'apenom_responsable_entrega',
								registro_id = NEW.id_retorno_bi_reparado,
								val_old = NULL,
								val_new = NEW.apenom_responsable_entrega,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'retorno_bi_reparado',
								campo = 'apenom_receptor_firmante',
								registro_id = NEW.id_retorno_bi_reparado,
								val_old = NULL,
								val_new = NEW.apenom_receptor_firmante,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'retorno_bi_reparado',
								campo = 'observacion',
								registro_id = NEW.id_retorno_bi_reparado,
								val_old = NULL,
								val_new = NEW.observacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'retorno_bi_reparado',
								campo = 'movimiento_id_movimiento',
								registro_id = NEW.id_retorno_bi_reparado,
								val_old = NULL,
								val_new = NEW.movimiento_id_movimiento,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'retorno_bi_reparado',
								campo = 'bi_daniado_id_bi_daniado',
								registro_id = NEW.id_retorno_bi_reparado,
								val_old = NULL,
								val_new = NEW.bi_daniado_id_bi_daniado,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'retorno_bi_reparado',
								campo = 'fecha_baja',
								registro_id = NEW.id_retorno_bi_reparado,
								val_old = NULL,
								val_new = NEW.fecha_baja,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `retorno_bi_reparado_update` BEFORE UPDATE ON `retorno_bi_reparado` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.fecha_retorno <=> NEW.fecha_retorno) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'retorno_bi_reparado',
										campo = 'fecha_retorno',
										registro_id = NEW.id_retorno_bi_reparado,
										val_old = OLD.fecha_retorno,
										val_new = NEW.fecha_retorno,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.apenom_responsable_entrega <=> NEW.apenom_responsable_entrega) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'retorno_bi_reparado',
										campo = 'apenom_responsable_entrega',
										registro_id = NEW.id_retorno_bi_reparado,
										val_old = OLD.apenom_responsable_entrega,
										val_new = NEW.apenom_responsable_entrega,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.apenom_receptor_firmante <=> NEW.apenom_receptor_firmante) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'retorno_bi_reparado',
										campo = 'apenom_receptor_firmante',
										registro_id = NEW.id_retorno_bi_reparado,
										val_old = OLD.apenom_receptor_firmante,
										val_new = NEW.apenom_receptor_firmante,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.observacion <=> NEW.observacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'retorno_bi_reparado',
										campo = 'observacion',
										registro_id = NEW.id_retorno_bi_reparado,
										val_old = OLD.observacion,
										val_new = NEW.observacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.movimiento_id_movimiento <=> NEW.movimiento_id_movimiento) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'retorno_bi_reparado',
										campo = 'movimiento_id_movimiento',
										registro_id = NEW.id_retorno_bi_reparado,
										val_old = OLD.movimiento_id_movimiento,
										val_new = NEW.movimiento_id_movimiento,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.bi_daniado_id_bi_daniado <=> NEW.bi_daniado_id_bi_daniado) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'retorno_bi_reparado',
										campo = 'bi_daniado_id_bi_daniado',
										registro_id = NEW.id_retorno_bi_reparado,
										val_old = OLD.bi_daniado_id_bi_daniado,
										val_new = NEW.bi_daniado_id_bi_daniado,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_baja <=> NEW.fecha_baja) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'retorno_bi_reparado',
										campo = 'fecha_baja',
										registro_id = NEW.id_retorno_bi_reparado,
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
-- Indices de la tabla `retorno_bi_reparado`
--
ALTER TABLE `retorno_bi_reparado`
  ADD PRIMARY KEY (`id_retorno_bi_reparado`),
  ADD KEY `fk_retorno_bi_reparado_movimiento1_idx` (`movimiento_id_movimiento`),
  ADD KEY `fk_retorno_bi_reparado_bi_daniado1_idx` (`bi_daniado_id_bi_daniado`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `retorno_bi_reparado`
--
ALTER TABLE `retorno_bi_reparado`
  MODIFY `id_retorno_bi_reparado` int NOT NULL AUTO_INCREMENT COMMENT 'nro de comprobante bi reparado';

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `retorno_bi_reparado`
--
ALTER TABLE `retorno_bi_reparado`
  ADD CONSTRAINT `fk_retorno_bi_reparado_bi_daniado1` FOREIGN KEY (`bi_daniado_id_bi_daniado`) REFERENCES `bi_daniado` (`id_bi_daniado`),
  ADD CONSTRAINT `fk_retorno_bi_reparado_movimiento1` FOREIGN KEY (`movimiento_id_movimiento`) REFERENCES `movimiento` (`id_movimiento`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
