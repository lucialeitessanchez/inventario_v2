-- phpMyAdmin SQL Dump
-- version 4.9.5deb2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 12-06-2023 a las 12:24:19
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
-- Estructura de tabla para la tabla `cabecera_factura`
--

CREATE TABLE `cabecera_factura` (
  `id_cabecera_factura` int NOT NULL,
  `nro_factura` varchar(45) DEFAULT NULL,
  `fecha_factura` date NOT NULL,
  `importe_total` double NOT NULL,
  `observacion` varchar(255) DEFAULT NULL,
  `proveedor_id_proveedor` int NOT NULL,
  `usuario_alta` varchar(45) NOT NULL,
  `fecha_alta` datetime NOT NULL,
  `fecha_baja` datetime DEFAULT NULL COMMENT 'baja por error de carga'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Disparadores `cabecera_factura`
--
DELIMITER $$
CREATE TRIGGER `cabecera_factura_delete` BEFORE DELETE ON `cabecera_factura` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cabecera_factura',
								campo = 'nro_factura',
								registro_id = OLD.id_cabecera_factura,
								val_old = OLD.nro_factura,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cabecera_factura',
								campo = 'fecha_factura',
								registro_id = OLD.id_cabecera_factura,
								val_old = OLD.fecha_factura,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cabecera_factura',
								campo = 'importe_total',
								registro_id = OLD.id_cabecera_factura,
								val_old = OLD.importe_total,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cabecera_factura',
								campo = 'observacion',
								registro_id = OLD.id_cabecera_factura,
								val_old = OLD.observacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cabecera_factura',
								campo = 'proveedor_id_proveedor',
								registro_id = OLD.id_cabecera_factura,
								val_old = OLD.proveedor_id_proveedor,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cabecera_factura',
								campo = 'usuario_alta',
								registro_id = OLD.id_cabecera_factura,
								val_old = OLD.usuario_alta,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cabecera_factura',
								campo = 'fecha_alta',
								registro_id = OLD.id_cabecera_factura,
								val_old = OLD.fecha_alta,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cabecera_factura',
								campo = 'fecha_baja',
								registro_id = OLD.id_cabecera_factura,
								val_old = OLD.fecha_baja,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `cabecera_factura_insert` AFTER INSERT ON `cabecera_factura` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cabecera_factura',
								campo = 'nro_factura',
								registro_id = NEW.id_cabecera_factura,
								val_old = NULL,
								val_new = NEW.nro_factura,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cabecera_factura',
								campo = 'fecha_factura',
								registro_id = NEW.id_cabecera_factura,
								val_old = NULL,
								val_new = NEW.fecha_factura,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cabecera_factura',
								campo = 'importe_total',
								registro_id = NEW.id_cabecera_factura,
								val_old = NULL,
								val_new = NEW.importe_total,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cabecera_factura',
								campo = 'observacion',
								registro_id = NEW.id_cabecera_factura,
								val_old = NULL,
								val_new = NEW.observacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cabecera_factura',
								campo = 'proveedor_id_proveedor',
								registro_id = NEW.id_cabecera_factura,
								val_old = NULL,
								val_new = NEW.proveedor_id_proveedor,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cabecera_factura',
								campo = 'usuario_alta',
								registro_id = NEW.id_cabecera_factura,
								val_old = NULL,
								val_new = NEW.usuario_alta,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cabecera_factura',
								campo = 'fecha_alta',
								registro_id = NEW.id_cabecera_factura,
								val_old = NULL,
								val_new = NEW.fecha_alta,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cabecera_factura',
								campo = 'fecha_baja',
								registro_id = NEW.id_cabecera_factura,
								val_old = NULL,
								val_new = NEW.fecha_baja,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `cabecera_factura_update` BEFORE UPDATE ON `cabecera_factura` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.nro_factura <=> NEW.nro_factura) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'cabecera_factura',
										campo = 'nro_factura',
										registro_id = NEW.id_cabecera_factura,
										val_old = OLD.nro_factura,
										val_new = NEW.nro_factura,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_factura <=> NEW.fecha_factura) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'cabecera_factura',
										campo = 'fecha_factura',
										registro_id = NEW.id_cabecera_factura,
										val_old = OLD.fecha_factura,
										val_new = NEW.fecha_factura,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.importe_total <=> NEW.importe_total) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'cabecera_factura',
										campo = 'importe_total',
										registro_id = NEW.id_cabecera_factura,
										val_old = OLD.importe_total,
										val_new = NEW.importe_total,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.observacion <=> NEW.observacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'cabecera_factura',
										campo = 'observacion',
										registro_id = NEW.id_cabecera_factura,
										val_old = OLD.observacion,
										val_new = NEW.observacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.proveedor_id_proveedor <=> NEW.proveedor_id_proveedor) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'cabecera_factura',
										campo = 'proveedor_id_proveedor',
										registro_id = NEW.id_cabecera_factura,
										val_old = OLD.proveedor_id_proveedor,
										val_new = NEW.proveedor_id_proveedor,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.usuario_alta <=> NEW.usuario_alta) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'cabecera_factura',
										campo = 'usuario_alta',
										registro_id = NEW.id_cabecera_factura,
										val_old = OLD.usuario_alta,
										val_new = NEW.usuario_alta,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_alta <=> NEW.fecha_alta) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'cabecera_factura',
										campo = 'fecha_alta',
										registro_id = NEW.id_cabecera_factura,
										val_old = OLD.fecha_alta,
										val_new = NEW.fecha_alta,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_baja <=> NEW.fecha_baja) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'cabecera_factura',
										campo = 'fecha_baja',
										registro_id = NEW.id_cabecera_factura,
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
-- Indices de la tabla `cabecera_factura`
--
ALTER TABLE `cabecera_factura`
  ADD PRIMARY KEY (`id_cabecera_factura`),
  ADD KEY `fk_cabecera_factura_proveedor1_idx` (`proveedor_id_proveedor`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `cabecera_factura`
--
ALTER TABLE `cabecera_factura`
  MODIFY `id_cabecera_factura` int NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `cabecera_factura`
--
ALTER TABLE `cabecera_factura`
  ADD CONSTRAINT `fk_cabecera_factura_proveedor1` FOREIGN KEY (`proveedor_id_proveedor`) REFERENCES `proveedor` (`id_proveedor`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
