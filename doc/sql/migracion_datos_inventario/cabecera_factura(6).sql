-- phpMyAdmin SQL Dump
-- version 4.9.5deb2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 16-06-2023 a las 10:25:40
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
-- Base de datos: `migyd_inventario`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_factura`
--

CREATE TABLE `detalle_factura` (
  `id_detalle_factura` int NOT NULL,
  `descripcion` varchar(255) NOT NULL,
  `importe_unitario` double NOT NULL,
  `cantidad` int NOT NULL,
  `nro_factura` varchar(255) DEFAULT NULL,
  `cabecera_factura_id_cabecera_factura` int NOT NULL,
  `fecha_baja` datetime DEFAULT NULL COMMENT 'baja por error de carga'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `detalle_factura`
--

INSERT INTO `cabecera_factura` (`nro_factura`, `fecha_factura`, `importe_total`, `observacion`, `proveedor_id_proveedor`, `usuario_alta`, `fecha_alta`, `fecha_baja`) VALUES
('0', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('1', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('3', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('3183', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('2747', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('998', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('200001421', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('400006654', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('100000164', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('4', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('400002521', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('400002798', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('400002760', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('400003191', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('400003265', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('500000016', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('5211', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('2600001589', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('600001117', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('400003061', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('2100000033', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('200002032', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('100006166', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('100000001', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('200000419', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('200000491', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('2000001766', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('10000001', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('100010980', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('200000507', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('300023203', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('200003882', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('500000722', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('1190030598', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('200001909', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('300000503', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('5542', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('800007165', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('1000006496', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('10400001155', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('1000006541', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('11900031950', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('2500007514', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('170000219', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('1100000435', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('800007600', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('11900032847', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('300000012', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('200000108', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('2000001497', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('1100021282', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('400002717', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('400003839', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('4000003439', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('500000936', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('6989', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('1521', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('300000410', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('100000028', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('1200001329', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('100005542', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('900003853', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('200011569', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('400001237', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('2500008297', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('100000053', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('200003958', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('400003944', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('1700000280', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('200002301', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('500004300', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('100000061', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('30000546', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('100000056', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('300010621', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('600001072', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('1000200000635', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('2000200000635', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('3000200000635', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('4000200000635', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('5000200000635', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('6000200000635', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('7000200000635', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('800002489', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('300002388', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('400003323', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('300001295', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('300001938', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('100000146', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('400003346', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('200000306', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('1000006828', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('1001000006828', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('200000678', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('1700000349', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('400004314', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('600025519', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('400006866', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('17000000368', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('1700000495', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('300000001', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('200000971', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL),
('1700000526', '2023-06-16 13:25:40', 0, 'MIGRADO', 1, 'vvazquez', '2023-06-16 13:25:40', NULL);



--
-- Disparadores `detalle_factura`
--
-- Parece que su tabla utiliza disparadores («triggers»);
-- exportar los alias no podría funcionar correctamente en todos los casos.
--
DELIMITER $$
CREATE TRIGGER `detalle_factura_delete` BEFORE DELETE ON `detalle_factura` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'detalle_factura',
								campo = 'descripcion',
								registro_id = OLD.id_detalle_factura,
								val_old = OLD.descripcion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'detalle_factura',
								campo = 'importe_unitario',
								registro_id = OLD.id_detalle_factura,
								val_old = OLD.importe_unitario,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'detalle_factura',
								campo = 'cantidad',
								registro_id = OLD.id_detalle_factura,
								val_old = OLD.cantidad,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'detalle_factura',
								campo = 'observacion',
								registro_id = OLD.id_detalle_factura,
								val_old = OLD.`nro_factura`,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'detalle_factura',
								campo = 'cabecera_factura_id_cabecera_factura',
								registro_id = OLD.id_detalle_factura,
								val_old = OLD.cabecera_factura_id_cabecera_factura,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'detalle_factura',
								campo = 'fecha_baja',
								registro_id = OLD.id_detalle_factura,
								val_old = OLD.fecha_baja,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `detalle_factura_insert` AFTER INSERT ON `detalle_factura` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'detalle_factura',
								campo = 'descripcion',
								registro_id = NEW.id_detalle_factura,
								val_old = NULL,
								val_new = NEW.descripcion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'detalle_factura',
								campo = 'importe_unitario',
								registro_id = NEW.id_detalle_factura,
								val_old = NULL,
								val_new = NEW.importe_unitario,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'detalle_factura',
								campo = 'cantidad',
								registro_id = NEW.id_detalle_factura,
								val_old = NULL,
								val_new = NEW.cantidad,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'detalle_factura',
								campo = 'observacion',
								registro_id = NEW.id_detalle_factura,
								val_old = NULL,
								val_new = NEW.`nro_factura`,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'detalle_factura',
								campo = 'cabecera_factura_id_cabecera_factura',
								registro_id = NEW.id_detalle_factura,
								val_old = NULL,
								val_new = NEW.cabecera_factura_id_cabecera_factura,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'detalle_factura',
								campo = 'fecha_baja',
								registro_id = NEW.id_detalle_factura,
								val_old = NULL,
								val_new = NEW.fecha_baja,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `detalle_factura_update` BEFORE UPDATE ON `detalle_factura` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.descripcion <=> NEW.descripcion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'detalle_factura',
										campo = 'descripcion',
										registro_id = NEW.id_detalle_factura,
										val_old = OLD.descripcion,
										val_new = NEW.descripcion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.importe_unitario <=> NEW.importe_unitario) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'detalle_factura',
										campo = 'importe_unitario',
										registro_id = NEW.id_detalle_factura,
										val_old = OLD.importe_unitario,
										val_new = NEW.importe_unitario,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.cantidad <=> NEW.cantidad) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'detalle_factura',
										campo = 'cantidad',
										registro_id = NEW.id_detalle_factura,
										val_old = OLD.cantidad,
										val_new = NEW.cantidad,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.`nro_factura` <=> NEW.`nro_factura`) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'detalle_factura',
										campo = 'observacion',
										registro_id = NEW.id_detalle_factura,
										val_old = OLD.`nro_factura`,
										val_new = NEW.`nro_factura`,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.cabecera_factura_id_cabecera_factura <=> NEW.cabecera_factura_id_cabecera_factura) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'detalle_factura',
										campo = 'cabecera_factura_id_cabecera_factura',
										registro_id = NEW.id_detalle_factura,
										val_old = OLD.cabecera_factura_id_cabecera_factura,
										val_new = NEW.cabecera_factura_id_cabecera_factura,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_baja <=> NEW.fecha_baja) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'detalle_factura',
										campo = 'fecha_baja',
										registro_id = NEW.id_detalle_factura,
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
-- Indices de la tabla `detalle_factura`
--
ALTER TABLE `detalle_factura`
  ADD PRIMARY KEY (`id_detalle_factura`),
  ADD KEY `fk_detalle_factura_cabecera_factura_idx` (`cabecera_factura_id_cabecera_factura`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `detalle_factura`
--
ALTER TABLE `detalle_factura`
  MODIFY `id_detalle_factura` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=244;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
