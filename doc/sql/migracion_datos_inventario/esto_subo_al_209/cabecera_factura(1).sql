-- phpMyAdmin SQL Dump
-- version 4.9.5deb2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 21-06-2023 a las 09:08:52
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
-- Volcado de datos para la tabla `cabecera_factura`
--

INSERT INTO `cabecera_factura` (`id_cabecera_factura`, `nro_factura`, `fecha_factura`, `importe_total`, `observacion`, `proveedor_id_proveedor`, `usuario_alta`, `fecha_alta`, `fecha_baja`) VALUES
(1, '0', '2019-12-01', 0, 'MIGRADO', 4, 'vvazquez', '2023-06-16 13:25:40', NULL),
(2, '1', '2019-12-01', 0, 'MIGRADO', 5, 'vvazquez', '2023-06-16 13:25:40', NULL),
(3, '3', '2020-01-17', 0, 'MIGRADO', 6, 'vvazquez', '2023-06-16 13:25:40', NULL),
(4, '3183', '2020-12-22', 176730.75, 'MIGRADO', 7, 'vvazquez', '2023-06-16 13:25:40', NULL),
(5, '2747', '2020-12-21', 21540, 'MIGRADO', 8, 'vvazquez', '2023-06-16 13:25:40', NULL),
(6, '998', '2020-12-22', 27600, 'MIGRADO', 9, 'vvazquez', '2023-06-16 13:25:40', NULL),
(7, '200001421', '2021-05-05', 531758.9, 'MIGRADO', 10, 'vvazquez', '2023-06-16 13:25:40', NULL),
(8, '400006654', '2021-06-01', 12000, 'MIGRADO', 9, 'vvazquez', '2023-06-16 13:25:40', NULL),
(9, '100000164', '2021-05-20', 10500, 'MIGRADO', 13, 'vvazquez', '2023-06-16 13:25:40', NULL),
(10, '4', '2021-08-17', 0, 'MIGRADO', 14, 'vvazquez', '2023-06-16 13:25:40', NULL),
(11, '400002521', '2021-04-09', 32389, 'MIGRADO', 15, 'vvazquez', '2023-06-16 13:25:40', NULL),
(12, '400002798', '2021-09-09', 289926, 'MIGRADO', 15, 'vvazquez', '2023-06-16 13:25:40', NULL),
(13, '400002760', '2021-08-05', 114852, 'MIGRADO', 15, 'vvazquez', '2023-06-16 13:25:40', NULL),
(14, '400003191', '2022-02-15', 40300, 'MIGRADO', 16, 'vvazquez', '2023-06-16 13:25:40', NULL),
(15, '400003265', '2022-03-14', 75000, 'MIGRADO', 16, 'vvazquez', '2023-06-16 13:25:40', NULL),
(16, '500000016', '2022-03-23', 11614, 'MIGRADO', 13, 'vvazquez', '2023-06-16 13:25:40', NULL),
(17, '5211', '2022-03-29', 1900, 'MIGRADO', 17, 'vvazquez', '2023-06-16 13:25:40', NULL),
(18, '2600001589', '2022-03-29', 207000, 'MIGRADO', 18, 'vvazquez', '2023-06-16 13:25:40', NULL),
(19, '600001117', '2022-01-05', 240400, 'MIGRADO', 19, 'vvazquez', '2023-06-16 13:25:40', NULL),
(20, '400003061', '2022-05-05', 209277.5, 'MIGRADO', 15, 'vvazquez', '2023-06-16 13:25:40', NULL),
(21, '2100000033', '2022-04-29', 350000, 'MIGRADO', 18, 'vvazquez', '2023-06-16 13:25:40', NULL),
(22, '200002032', '2022-05-03', 955820.46, 'MIGRADO', 10, 'vvazquez', '2023-06-16 13:25:40', NULL),
(23, '100006166', '2022-02-21', 243472, 'MIGRADO', 28, 'vvazquez', '2023-06-16 13:25:40', NULL),
(24, '100000001', '2022-02-21', 0, 'MIGRADO', 21, 'vvazquez', '2023-06-16 13:25:40', NULL),
(25, '200000419', '2022-01-02', 26500, 'MIGRADO', 27, 'vvazquez', '2023-06-16 13:25:40', NULL),
(26, '200000491', '2022-05-24', 185504, 'MIGRADO', 29, 'vvazquez', '2023-06-16 13:25:40', NULL),
(27, '2000001766', '2022-05-05', 143000, 'MIGRADO', 30, 'vvazquez', '2023-06-16 13:25:40', NULL),
(28, '10000001', '2020-01-01', 0, 'MIGRADO', 22, 'vvazquez', '2023-06-16 13:25:40', NULL),
(29, '100010980', '2022-06-08', 52780, 'MIGRADO', 31, 'vvazquez', '2023-06-16 13:25:40', NULL),
(30, '200000507', '2022-06-08', 197500, 'MIGRADO', 27, 'vvazquez', '2023-06-16 13:25:40', NULL),
(31, '300023203', '2022-06-06', 110500, 'MIGRADO', 32, 'vvazquez', '2023-06-16 13:25:40', NULL),
(32, '200003882', '2022-05-23', 209632.5, 'MIGRADO', 7, 'vvazquez', '2023-06-16 13:25:40', NULL),
(33, '500000722', '2022-06-14', 34500, 'MIGRADO', 33, 'vvazquez', '2023-06-16 13:25:40', NULL),
(34, '1190030598', '2022-06-16', 48000, 'MIGRADO', 34, 'vvazquez', '2023-06-16 13:25:40', NULL),
(35, '200001909', '2022-06-15', 38697, 'MIGRADO', 35, 'vvazquez', '2023-06-16 13:25:40', NULL),
(36, '300000503', '2022-06-21', 52000, 'MIGRADO', 36, 'vvazquez', '2023-06-16 13:25:40', NULL),
(37, '5542', '2020-04-07', 57000, 'MIGRADO', 37, 'vvazquez', '2023-06-16 13:25:40', NULL),
(38, '800007165', '2022-06-24', 4366.7, 'MIGRADO', 38, 'vvazquez', '2023-06-16 13:25:40', NULL),
(39, '1000006496', '2022-06-14', 65480, 'MIGRADO', 28, 'vvazquez', '2023-06-16 13:25:40', NULL),
(40, '10400001155', '2021-03-25', 100728, 'MIGRADO', 44, 'vvazquez', '2023-06-16 13:25:40', NULL),
(41, '1000006541', '2022-07-08', 353124, 'MIGRADO', 28, 'vvazquez', '2023-06-16 13:25:40', NULL),
(42, '11900031950', '2022-07-16', 72000, 'MIGRADO', 34, 'vvazquez', '2023-06-16 13:25:40', NULL),
(43, '2500007514', '2022-08-02', 62640, 'MIGRADO', 37, 'vvazquez', '2023-06-16 13:25:40', NULL),
(44, '170000219', '2022-07-29', 96600, 'MIGRADO', 30, 'vvazquez', '2023-06-16 13:25:40', NULL),
(45, '1100000435', '2022-06-16', 51870, 'MIGRADO', 47, 'vvazquez', '2023-06-16 13:25:40', NULL),
(46, '800007600', '2022-08-16', 2066.6, 'MIGRADO', 38, 'vvazquez', '2023-06-16 13:25:40', NULL),
(47, '11900032847', '2022-08-17', 72000, 'MIGRADO', 34, 'vvazquez', '2023-06-16 13:25:40', NULL),
(48, '300000012', '2022-12-01', 3300, 'MIGRADO', 48, 'vvazquez', '2023-06-16 13:25:40', NULL),
(49, '200000108', '2022-09-03', 30000, 'MIGRADO', 49, 'vvazquez', '2023-06-16 13:25:40', NULL),
(50, '2000001497', '2022-03-18', 47999, 'MIGRADO', 30, 'vvazquez', '2023-06-16 13:25:40', NULL),
(51, '1100021282', '2022-03-07', 26400, 'MIGRADO', 51, 'vvazquez', '2023-06-16 13:25:40', NULL),
(52, '400002717', '2022-08-17', 348475, 'MIGRADO', 27, 'vvazquez', '2023-06-16 13:25:40', NULL),
(53, '400003839', '2022-09-09', 77350, 'MIGRADO', 16, 'vvazquez', '2023-06-16 13:25:40', NULL),
(54, '4000003439', '2022-05-03', 8000, 'MIGRADO', 16, 'vvazquez', '2023-06-16 13:25:40', NULL),
(55, '500000936', '2022-06-27', 57000, 'MIGRADO', 33, 'vvazquez', '2023-06-16 13:25:40', NULL),
(56, '6989', '2020-06-01', 16015, 'MIGRADO', 53, 'vvazquez', '2023-06-16 13:25:40', NULL),
(57, '1521', '2021-02-08', 147100, 'MIGRADO', 54, 'vvazquez', '2023-06-16 13:25:40', NULL),
(58, '300000410', '2020-07-02', 62840, 'MIGRADO', 36, 'vvazquez', '2023-06-16 13:25:40', NULL),
(59, '100000028', '2022-07-21', 152400, 'MIGRADO', 55, 'vvazquez', '2023-06-16 13:25:40', NULL),
(60, '1200001329', '2022-09-27', 17670, 'MIGRADO', 56, 'vvazquez', '2023-06-16 13:25:40', NULL),
(61, '100005542', '2022-09-21', 74999, 'MIGRADO', 57, 'vvazquez', '2023-06-16 13:25:40', NULL),
(62, '900003853', '2022-09-28', 2775.98, 'MIGRADO', 58, 'vvazquez', '2023-06-16 13:25:40', NULL),
(63, '200011569', '2022-09-22', 10495, 'MIGRADO', 31, 'vvazquez', '2023-06-16 13:25:40', NULL),
(64, '400001237', '2022-08-31', 711834, 'MIGRADO', 59, 'vvazquez', '2023-06-16 13:25:40', NULL),
(65, '2500008297', '2022-10-12', 33490, 'MIGRADO', 37, 'vvazquez', '2023-06-16 13:25:40', NULL),
(66, '100000053', '2022-09-22', 23274.05, 'MIGRADO', 60, 'vvazquez', '2023-06-16 13:25:40', NULL),
(67, '200003958', '2022-10-13', 80000, 'MIGRADO', 61, 'vvazquez', '2023-06-16 13:25:40', NULL),
(68, '400003944', '2022-10-18', 78244, 'MIGRADO', 16, 'vvazquez', '2023-06-16 13:25:40', NULL),
(69, '1700000280', '2022-10-26', 18598, 'MIGRADO', 30, 'vvazquez', '2023-06-16 13:25:40', NULL),
(70, '200002301', '2022-09-29', 300960, 'MIGRADO', 62, 'vvazquez', '2023-06-16 13:25:40', NULL),
(71, '500004300', '2022-10-26', 31680, 'MIGRADO', 26, 'vvazquez', '2023-06-16 13:25:40', NULL),
(72, '100000061', '2022-11-15', 54498.6, 'MIGRADO', 64, 'vvazquez', '2023-06-16 13:25:40', NULL),
(73, '30000546', '2022-11-18', 47300, 'MIGRADO', 36, 'vvazquez', '2023-06-16 13:25:40', NULL),
(74, '100000056', '2022-10-31', 37490, 'MIGRADO', 64, 'vvazquez', '2023-06-16 13:25:40', NULL),
(75, '300010621', '2022-11-10', 6800, 'MIGRADO', 66, 'vvazquez', '2023-06-16 13:25:40', NULL),
(76, '600001072', '2022-11-07', 41820, 'MIGRADO', 67, 'vvazquez', '2023-06-16 13:25:40', NULL),
(77, '1000200000635', '2022-12-05', 259200, 'MIGRADO', 27, 'vvazquez', '2023-06-16 13:25:40', NULL),
(78, '2000200000635', '2022-12-05', 74100, 'MIGRADO', 27, 'vvazquez', '2023-06-16 13:25:40', NULL),
(79, '3000200000635', '2022-12-05', 24300, 'MIGRADO', 27, 'vvazquez', '2023-06-16 13:25:40', NULL),
(80, '4000200000635', '2022-12-05', 36500, 'MIGRADO', 27, 'vvazquez', '2023-06-16 13:25:40', NULL),
(81, '5000200000635', '2022-12-05', 21200, 'MIGRADO', 27, 'vvazquez', '2023-06-16 13:25:40', NULL),
(82, '6000200000635', '2022-12-05', 38500, 'MIGRADO', 27, 'vvazquez', '2023-06-16 13:25:40', NULL),
(83, '7000200000635', '2022-12-05', 168750, 'MIGRADO', 27, 'vvazquez', '2023-06-16 13:25:40', NULL),
(84, '800002489', '2022-12-06', 5060, 'MIGRADO', 68, 'vvazquez', '2023-06-16 13:25:40', NULL),
(85, '300002388', '2022-12-12', 1303737.97, 'MIGRADO', 69, 'vvazquez', '2023-06-16 13:25:40', NULL),
(86, '400003323', '2022-12-13', 1359261.4, 'MIGRADO', 15, 'vvazquez', '2023-06-16 13:25:40', NULL),
(87, '300001295', '2022-11-23', 280061.25, 'MIGRADO', 70, 'vvazquez', '2023-06-16 13:25:40', NULL),
(88, '300001938', '2022-12-29', 49990, 'MIGRADO', 9, 'vvazquez', '2023-06-16 13:25:40', NULL),
(89, '100000146', '2022-12-22', 252680, 'MIGRADO', 71, 'vvazquez', '2023-06-16 13:25:40', NULL),
(90, '400003346', '2023-01-04', 398991, 'MIGRADO', 15, 'vvazquez', '2023-06-16 13:25:40', NULL),
(91, '200000306', '2023-01-05', 9240, 'MIGRADO', 72, 'vvazquez', '2023-06-16 13:25:40', NULL),
(92, '1000006828', '2022-12-13', 472000, 'MIGRADO', 28, 'vvazquez', '2023-06-16 13:25:40', NULL),
(93, '1001000006828', '2022-12-13', 180800, 'MIGRADO', 28, 'vvazquez', '2023-06-16 13:25:40', NULL),
(94, '200000678', '2022-12-29', 78550, 'MIGRADO', 27, 'vvazquez', '2023-06-16 13:25:40', NULL),
(95, '1700000349', '2022-12-26', 2437, 'MIGRADO', 30, 'vvazquez', '2023-06-16 13:25:40', NULL),
(96, '400004314', '2023-03-07', 28700, 'MIGRADO', 16, 'vvazquez', '2023-06-16 13:25:40', NULL),
(97, '600025519', '2023-01-07', 184998, 'MIGRADO', 73, 'vvazquez', '2023-06-16 13:25:40', NULL),
(98, '400006866', '2023-03-17', 14501, 'MIGRADO', 17, 'vvazquez', '2023-06-16 13:25:40', NULL),
(99, '17000000368', '2023-12-29', 55500, 'MIGRADO', 30, 'vvazquez', '2023-06-16 13:25:40', NULL),
(100, '1700000495', '2023-04-27', 42997, 'MIGRADO', 30, 'vvazquez', '2023-06-16 13:25:40', NULL),
(101, '300000001', '2023-05-05', 230000, 'MIGRADO', 75, 'vvazquez', '2023-06-16 13:25:40', NULL),
(102, '200000971', '2023-05-31', 47500, 'MIGRADO', 27, 'vvazquez', '2023-06-16 13:25:40', NULL),
(103, '1700000526', '2023-06-13', 58759, 'MIGRADO', 30, 'vvazquez', '2023-06-16 13:25:40', NULL),
(104, '400003323', '2022-12-13', 1359261.4, 'MIGRADO', 15, 'vvazquez', '2023-06-16 16:21:59', NULL),
(105, '0', '2019-12-01', 0, 'MIGRADO', 4, 'vvazquez', '2023-06-16 16:21:59', NULL),
(106, '300001295', '2022-11-23', 280061.25, 'MIGRADO', 70, 'vvazquez', '2023-06-16 16:21:59', NULL),
(107, '300001938', '2022-12-29', 49990, 'MIGRADO', 9, 'vvazquez', '2023-06-16 16:21:59', NULL),
(108, '100000146', '2022-12-22', 252680, 'MIGRADO', 71, 'vvazquez', '2023-06-16 16:21:59', NULL),
(109, '400003346', '2023-01-04', 398991, 'MIGRADO', 15, 'vvazquez', '2023-06-16 16:21:59', NULL),
(110, '200000306', '2023-01-05', 9240, 'MIGRADO', 72, 'vvazquez', '2023-06-16 16:21:59', NULL),
(111, '1000006828', '2022-12-13', 472000, 'MIGRADO', 28, 'vvazquez', '2023-06-16 16:21:59', NULL),
(112, '1001000006828', '2022-12-13', 180800, 'MIGRADO', 28, 'vvazquez', '2023-06-16 16:21:59', NULL),
(113, '200000678', '2022-12-29', 78550, 'MIGRADO', 27, 'vvazquez', '2023-06-16 16:21:59', NULL),
(114, '1700000349', '2022-12-26', 2437, 'MIGRADO', 30, 'vvazquez', '2023-06-16 16:21:59', NULL),
(115, '400004314', '2023-03-07', 28700, 'MIGRADO', 16, 'vvazquez', '2023-06-16 16:21:59', NULL),
(116, '600025519', '2023-01-07', 184998, 'MIGRADO', 73, 'vvazquez', '2023-06-16 16:21:59', NULL),
(117, '500004300', '2022-10-26', 31680, 'MIGRADO', 26, 'vvazquez', '2023-06-16 16:21:59', NULL),
(118, '400006866', '2023-03-17', 14501, 'MIGRADO', 17, 'vvazquez', '2023-06-16 16:21:59', NULL),
(119, '17000000368', '2023-12-29', 55500, 'MIGRADO', 30, 'vvazquez', '2023-06-16 16:21:59', NULL),
(120, '1700000495', '2023-04-27', 42997, 'MIGRADO', 30, 'vvazquez', '2023-06-16 16:21:59', NULL),
(121, '300000001', '2023-05-05', 230000, 'MIGRADO', 75, 'vvazquez', '2023-06-16 16:21:59', NULL),
(122, '200000971', '2023-05-31', 47500, 'MIGRADO', 27, 'vvazquez', '2023-06-16 16:21:59', NULL),
(123, '1700000526', '2023-06-13', 58759, 'MIGRADO', 30, 'vvazquez', '2023-06-16 16:21:59', NULL);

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
  MODIFY `id_cabecera_factura` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=124;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
