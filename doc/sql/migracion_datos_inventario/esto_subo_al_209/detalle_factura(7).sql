-- phpMyAdmin SQL Dump
-- version 4.9.5deb2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 21-06-2023 a las 09:09:29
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
-- Estructura de tabla para la tabla `detalle_factura`
--

CREATE TABLE `detalle_factura` (
  `id_detalle_factura` int NOT NULL,
  `descripcion` varchar(255) NOT NULL,
  `importe_unitario` double NOT NULL,
  `cantidad` int NOT NULL,
  `observacion` varchar(255) DEFAULT NULL,
  `cabecera_factura_id_cabecera_factura` int NOT NULL,
  `fecha_baja` datetime DEFAULT NULL COMMENT 'baja por error de carga'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `detalle_factura`
--

INSERT INTO `detalle_factura` (`id_detalle_factura`, `descripcion`, `importe_unitario`, `cantidad`, `observacion`, `cabecera_factura_id_cabecera_factura`, `fecha_baja`) VALUES
(123, 'All in one HP', 0, 0, '0', 1, NULL),
(124, 'CX LC727-08', 0, 0, '1', 2, NULL),
(125, '-', 0, 0, '3', 3, NULL),
(126, '7 telefonos ip yealink w52', 25247.25, 0, '3183', 4, NULL),
(127, '5 CAMARAS WEB USB', 4308, 0, '2747', 5, NULL),
(128, 'AURICULAR NAXIDO ty-750 C/M Y ADAPTADOR', 2300, 0, '998', 6, NULL),
(129, '10 PC CX SERIE ATX SLIM, GABINETE SLIM', 53175.89, 0, '200001421', 7, NULL),
(130, 'TABLET LENOVO M10 FHD PLUS', 42721.22, 0, '200001421', 7, NULL),
(131, 'WebCam Logitech C920sPro', 12000, 0, '400006654', 8, NULL),
(132, 'Camara Logitech c920s', 10500, 0, '100000164', 9, NULL),
(133, 'Notebooks Lenovo - Acompañar', 0, 0, '4', 10, NULL),
(134, 'Token mTOKEN CRYPTOID', 3238.9, 0, '400002521', 11, NULL),
(135, '6 Tablets Lenovo TB-X606x', 48321, 0, '400002798', 12, NULL),
(136, '4 WindowsPro SNGL', 28713, 0, '400002760', 13, NULL),
(137, 'COMBO CPU MOTHER RAM', 40300, 0, '400003191', 14, NULL),
(138, 'Router wireless TP-LINK 4ports TL-WR941HP HI POWER 3 ANTENAS 9DBI', 7500, 0, '400003265', 15, NULL),
(139, 'ROUTER 4P TP-LINK WR94', 7300, 0, '500000016', 16, NULL),
(140, 'WEBCAM VIDLOK XIAOMI 1080P', 3751, 0, '400003191', 14, NULL),
(141, 'Cable USB Printer', 363, 0, '500000016', 16, NULL),
(142, 'LIBRO LEY 12510 DE ADMINISTRACION, EFICIENCIA Y CONTROL DE LA PROVINCIA DE SANTA FE', 1900, 0, '5211', 17, NULL),
(143, 'INECO SRL', 69000, 0, '2600001589', 18, NULL),
(144, 'AIRES ACONDICIONADOS JUAN DE GARAY 2967', 60099.99, 0, '600001117', 19, NULL),
(145, '2 (dos) SWITCH 1930-24G 4SFP+ POE 370W (JL684A)', 104638.75, 0, '400003061', 20, NULL),
(146, 'aire acondicionado surrey 18.000 frigorias frio calor', 350000, 0, '2100000033', 21, NULL),
(147, '7 NOTEBOOK DELL PANTALLA 15.6´´ MODELO LATITUD 3520 PROCESADOR I5-1135G7 MEMORIA RAM 8GB 2400 DISCO ESTADO SOLIDO 256GB', 136545.78, 0, '200002032', 22, NULL),
(148, '34 WEBCAM VIDLOK BY XIAOMI -Video llamada full hd 1080p -Hasta 1920x1080 píxeles -La última versión de skype -30 fps -Corrección automática de poca luz -Enchufe usb de alta velocidad 2. 0 -Incluye micrófono', 3751.16, 0, '200002032', 22, NULL),
(149, '15 PARLANTES GENIUS SP-Q160 USB GRIS', 1197.77, 0, '200002032', 22, NULL),
(150, '16 ESCRITORIOS PARA JUAN DE GARAY 2967', 15217, 0, '100006166', 23, NULL),
(151, 'MUEBLES ADQUIRIDOS POR DESARROLLO SOCIAL', 0, 0, '100000001', 24, NULL),
(152, 'ADQ DE MUEBLE PARA ARCHIVO PERSONAL', 26500, 0, '200000419', 25, NULL),
(153, 'Auriculares Adata XPG Emix H20 RGB por 34 unidades', 5456, 0, '200000491', 26, NULL),
(154, '10 PC CX SLIM CONFIG. ESPECIAL CORE i3 9300 4GB SSD 240GB MONITOR 19\"', 70184, 0, '200000491', 26, NULL),
(155, 'TV SMART 65\" 4K PHILIPS 65PUD7906/77', 143000, 0, '2000001766', 27, NULL),
(156, 'muebles corrientes 2879 adquiridos por otra jurisdiccion', 0, 0, '10000001', 28, NULL),
(157, 'ADQ POR HABILITACION - ESTABILIZADOR CELULAR GYMBAL GADNIC', 26390, 0, '100010980', 29, NULL),
(158, 'ADQ RESOLUCION 80/22 - MUEBLE A MEDIDA SALA DE VIODECONFERENCIA', 197500, 0, '200000507', 30, NULL),
(159, 'PROVISION E INSTALACIONDE SISTEMA DE ALARMA', 110500, 0, '300023203', 31, NULL),
(160, 'Teléfono IP inalámbrico YEALINK W60P', 29947.5, 0, '200003882', 32, NULL),
(161, 'CALEFACTOR LILIANA CONVECTORY CFB17 TURBO', 11500, 0, '500000722', 33, NULL),
(162, 'adquisicion por habilitacion caloventores para eempa reconquista', 16000, 0, '1190030598', 34, NULL),
(163, 'adq de caloventores para eempa rosario', 12899, 0, '200001909', 35, NULL),
(164, 'Muebles adquiridos por otros ministerios', 0, 0, '100000001', 24, NULL),
(165, 'Adquisicion y Colocacion de 5 cortinas roller', 10400, 0, '300000503', 36, NULL),
(166, 'San Jose 1701', 0, 0, '100000001', 24, NULL),
(167, 'Computadora CX Intel i5-placa de video 2GB VGA, 8GB RAM, SSD 256, HD 2TB', 86663, 0, '200001421', 7, NULL),
(168, 'MESA DONNET DE 1.60 POR 0.80 PATAS DE CAÑO NEGRO Y TAPA DE MADERA COLOR MARRON', 28500, 0, '5542', 37, NULL),
(169, 'CRIQUE BOTELLA 2T CROSSMAN', 4366.7, 0, '800007165', 38, NULL),
(170, 'ESCRITORIO ECO 120x60 cm 2 CAJ', 16370, 0, '1000006496', 39, NULL),
(171, '4 Micrófonos inalámbricos UHF doble de mano ROSS MU-626', 25182, 0, '10400001155', 40, NULL),
(172, 'SILLAS DE ESCRITORIO', 20772, 0, '1000006541', 41, NULL),
(173, 'TABLET X-VIEW 10\'\' TUNGSTEN MAX 32+2G GRIS OSCURO', 36000, 0, '11900031950', 42, NULL),
(174, 'MESA GARDEN LIFE 180 - MULTIUSO PLEGABLE PLASTICA C/ESTRIBO', 31320, 0, '2500007514', 43, NULL),
(175, 'AIRE ACONDICIONADO - RECONQUISTA', 96600, 0, '170000219', 44, NULL),
(176, 'adq de 3 calefactores longvie ee2 elec 2000 watts', 17290, 0, '1100000435', 45, NULL),
(177, 'REFLECTOR LED 10W', 1033.3, 0, '800007600', 46, NULL),
(178, '2 tablet X-VIEW 10\'\' TUNGSTEN MAX 32+2G GRIS OSCURO', 36000, 0, '11900032847', 47, NULL),
(179, 'CAMINO DE MESA', 3300, 0, '300000012', 48, NULL),
(180, 'CORTINAS PARA OFICINA', 30000, 0, '200000108', 49, NULL),
(181, 'HELADERA EXHIBIDORA BRIKET MASTER 3200', 47999, 0, '2000001497', 50, NULL),
(182, 'EXTINTOR MELISAM ABC 5 KG', 13200, 0, '1100021282', 51, NULL),
(183, 'ADQUISICION DE MUEBLES VARIOS RESOLUCION 126-22', 348475, 0, '400002717', 52, NULL),
(184, '2 TABLET LENOVO 10.3\" 32GB 3GB TB-X6C6F', 38675, 0, '400003839', 53, NULL),
(185, 'RECONQUISTA-ROUTER WIRLESS TP LINK 4 PORTS', 8000, 0, '4000003439', 54, NULL),
(186, 'CASA DE AMPARO-TERMOTANQUE LONGVIE T3050P 50LTS COLOR BLANCO', 57000, 0, '500000936', 55, NULL),
(187, 'ADQ DE BANDERAS DE CEREMONIA CON ASTA, PEDESTAL Y MOÑOS', 160150, 0, '6989', 56, NULL),
(188, 'ADQ DE MUEBLES A MEDIDA CON INTEGRACION DE TV', 73550, 0, '1521', 57, NULL),
(189, 'ADQ DE CORTINAS ROLLER', 12568, 0, '300000410', 58, NULL),
(190, 'ADQ DE RULETAS', 25400, 0, '100000028', 59, NULL),
(191, 'ADQ. DE LIBROS \"LAS MALAS\" Y \"SOY UNA TONTA POR QUERERTE\"', 2945, 0, '1200001329', 60, NULL),
(192, 'LENTE CANON EF 75-300 f4-5,6 III', 74999, 0, '100005542', 61, NULL),
(193, 'PIZARRA OLAMI ECO DESING', 2775.98, 0, '900003853', 62, NULL),
(194, 'PAVA ELECTRICA LILIANA AP975 TEMPOMATE NEGRA 220V 1.7L', 10495, 0, '200011569', 63, NULL),
(195, 'Notebook DELL Latitude 3420 i7', 237278, 0, '400001237', 64, NULL),
(196, 'adquisicion de mesa plegable', 33490, 0, '2500008297', 65, NULL),
(197, 'JUEGOS DIDACTICOS PARA EVENTOS ATR', 23274.05, 0, '100000053', 66, NULL),
(198, 'JUEGOS DIDACTICOS PARA EVENTOS ATR', 23274.05, 0, '100000053', 66, NULL),
(199, 'OFICINAS CORRIENTES-DESTRUCTORA DE PAPEL WINNER III S', 80000, 0, '200003958', 67, NULL),
(200, '2 TABLET LENOVO 10.3\" 32GB 3GB TB-X6C6F', 39122, 0, '400003944', 68, NULL),
(201, 'OFICINA SUBSEC. POLITICA DE IGUALDAD Y GENERO-PAVA ELECTRICA 1.7L CON SELECTOR DE TEMPERATURA', 9299, 0, '1700000280', 69, NULL),
(202, '3 Reloj control asistencia ZK Mod. F22', 100320, 0, '200002301', 70, NULL),
(203, 'adquisicion de libros - diversos autores y titulos', 990, 0, '500004300', 71, NULL),
(204, 'adquisicion de libros - diversos autores y titulos', 990, 0, '500004300', 71, NULL),
(205, 'MINI PC ASUS 4GB SSD 240', 54498.6, 0, '100000061', 72, NULL),
(206, 'CORTINAS ENROLLABLES VERTILUX SISTEMA 15/32. ACCIONAMIENTO A CADENA PLASTICA.TELA POLIESTER MATTIZ GREY', 11825, 0, '30000546', 73, NULL),
(207, 'SECRET. DE FORMACION Y CAPACITACION PARA LA IGUALDAD-PARALANTE PORTATIL MOONKI-SOUND MS 1600b', 37490, 0, '100000056', 74, NULL),
(208, 'MOVILIDAD-EXTINTOR DE POLVO ABC DE 1KG DE CAPACIDAD', 6800, 0, '300010621', 75, NULL),
(209, 'cortinas roller black out', 41820, 0, '600001072', 76, NULL),
(210, 'ADQ. DE MUEBLES LIC PRIVADA 6-22 - MUEBLE DE GUARDADO', 28800, 0, '1000200000635', 77, NULL),
(211, 'CAJONERA RODANTE - ADQ LIC PRIVADA 6-22', 24700, 0, '2000200000635', 78, NULL),
(212, 'ESCRITORIO DE COMPUTACION - LIC PRIVADA 6-22', 24300, 0, '3000200000635', 79, NULL),
(213, 'ESCRITORIO EN L - LIC PRIVADA 6-22', 36500, 0, '4000200000635', 80, NULL),
(214, 'BIBLIOTECA SIN ESTANTES - LIC PRIVADA 6-22', 21200, 0, '5000200000635', 81, NULL),
(215, 'SILLA MODELO LINK - LIC PRIVADA 6/22', 38500, 0, '6000200000635', 82, NULL),
(216, 'SILLA GERENCIAL MODELO PANAMA - LIC PRIV 6-22', 56250, 0, '7000200000635', 83, NULL),
(217, 'PERCHERO DE PIE NEGRO', 5060, 0, '800002489', 84, NULL),
(218, '2 UNIDADES UPS 3KVA ONLINE CON BAT INTERNAS Y BANCO DE BATERIAS', 679824.74, 0, '300002388', 85, NULL),
(219, '1 UPS 6KVA ONLINE + BANCO DE BATERIAS', 422449.98, 0, '300002388', 85, NULL),
(220, 'ATS RACKEABLE', 201463.25, 0, '300002388', 85, NULL),
(221, 'casa de amparo', 0, 0, '10000001', 28, NULL),
(222, '2 RACK EASY ER6212 42U C/ACCESORIOS MARCA APC', 1344861.2, 0, '400003323', 86, NULL),
(223, '1 ORGANIZADOR VERTICAL C/ANILLAS METALICAS', 14400.2, 0, '400003323', 86, NULL),
(224, 'Computadoras desarrollo', 1, 0, '0', 1, NULL),
(225, 'EQUIPO DE VIDEOCONFERENCIA LOGITECH MEETUP + MICRÓFONO EXPANSION', 280061.25, 0, '300001295', 87, NULL),
(226, 'MONITOR LG 20MK400H', 49990, 0, '300001938', 88, NULL),
(227, 'GAZEBO 3 X 3 CON LONA PAREDES ESTRUCTURA DE HIERRO Y LOGO IMPRESO', 252680, 0, '100000146', 89, NULL),
(228, 'Notebook Lenovo V14 G2 ITL', 199495.5, 0, '400003346', 90, NULL),
(229, 'PERCHERO DE PARED  /  CESTOS DE BASURA', 1640, 0, '200000306', 91, NULL),
(230, 'silla baja dina', 29500, 0, '1000006828', 92, NULL),
(231, 'silla luna fija', 11300, 0, '1001000006828', 93, NULL),
(232, 'PUESTO DE TRABAJO EN FORMA L , PERCHERO DE PIE, CESTO PAPELERO', 78550, 0, '200000678', 94, NULL),
(233, 'MICRÓFONO VOCAL DINÁMICO', 2437, 0, '1700000349', 95, NULL),
(234, 'AURICULARES INALAMBRICOS CON MICROFONO JBL LIVE FREE NC+ TWS BLUETOOTH BLACK', 28700, 0, '400004314', 96, NULL),
(235, 'GADNIC Proyector Starpro WiFi 7000Lum HDMI x2 USB VGA - PROJ038W', 141141, 0, '600025519', 97, NULL),
(236, 'CROWN MUSTANG NUKE8 - Doble woofer 8', 35783, 0, '600025519', 97, NULL),
(237, 'LIBROS PARA KERMES EN PUTOS VIOLETAS', 31680, 0, '500004300', 71, NULL),
(238, 'LEY Nº12510 COMENTADA Y EMPLEO PUBLICO', 14501, 0, '400006866', 98, NULL),
(239, 'HORNO ELECTRICO CON ANAFE', 55500, 0, '17000000368', 99, NULL),
(240, 'adquisicion de cafetera y pavas electricas', 14332.33, 0, '1700000495', 100, NULL),
(241, 'GAZEBO CON ESTRUCTURA DE HIERRO DE 3X3 ARMABLE CON FALDONES IMPRESOS CON LOGO INSTITUCIONAL', 115000, 0, '300000001', 101, NULL),
(242, 'ARMARIO BAJO MEDIDAS 90.45.85H', 47500, 0, '200000971', 102, NULL),
(243, 'ADQUISICION DE PANEL DE VIDRIO Y CALOVENTOR - SEDE CORRIENTES MESA DE ENTRADA', 29379.5, 0, '1700000526', 103, NULL),
(244, '1 ORGANIZADOR VERTICAL C/ANILLAS METALICAS', 14400.2, 0, '400003323', 86, NULL),
(245, 'Computadoras desarrollo', 1, 0, '0', 1, NULL),
(246, 'EQUIPO DE VIDEOCONFERENCIA LOGITECH MEETUP + MICRÓFONO EXPANSION', 280061.25, 0, '300001295', 87, NULL),
(247, 'MONITOR LG 20MK400H', 49990, 0, '300001938', 88, NULL),
(248, 'GAZEBO 3 X 3 CON LONA PAREDES ESTRUCTURA DE HIERRO Y LOGO IMPRESO', 252680, 0, '100000146', 89, NULL),
(249, 'Notebook Lenovo V14 G2 ITL', 199495.5, 0, '400003346', 90, NULL),
(250, 'PERCHERO DE PARED  /  CESTOS DE BASURA', 1640, 0, '200000306', 91, NULL),
(251, 'silla baja dina', 29500, 0, '1000006828', 92, NULL),
(252, 'silla luna fija', 11300, 0, '1001000006828', 93, NULL),
(253, 'PUESTO DE TRABAJO EN FORMA L , PERCHERO DE PIE, CESTO PAPELERO', 78550, 0, '200000678', 94, NULL),
(254, 'MICRÓFONO VOCAL DINÁMICO', 2437, 0, '1700000349', 95, NULL),
(255, 'AURICULARES INALAMBRICOS CON MICROFONO JBL LIVE FREE NC+ TWS BLUETOOTH BLACK', 28700, 0, '400004314', 96, NULL),
(256, 'GADNIC Proyector Starpro WiFi 7000Lum HDMI x2 USB VGA - PROJ038W', 141141, 0, '600025519', 97, NULL),
(257, 'CROWN MUSTANG NUKE8 - Doble woofer 8', 35783, 0, '600025519', 97, NULL),
(258, 'LIBROS PARA KERMES EN PUTOS VIOLETAS', 31680, 0, '500004300', 71, NULL),
(259, 'LEY Nº12510 COMENTADA Y EMPLEO PUBLICO', 14501, 0, '400006866', 98, NULL),
(260, 'HORNO ELECTRICO CON ANAFE', 55500, 0, '17000000368', 99, NULL),
(261, 'adquisicion de cafetera y pavas electricas', 14332.33, 0, '1700000495', 100, NULL),
(262, 'GAZEBO CON ESTRUCTURA DE HIERRO DE 3X3 ARMABLE CON FALDONES IMPRESOS CON LOGO INSTITUCIONAL', 115000, 0, '300000001', 101, NULL),
(263, 'ARMARIO BAJO MEDIDAS 90.45.85H', 47500, 0, '200000971', 102, NULL),
(264, 'ADQUISICION DE PANEL DE VIDRIO Y CALOVENTOR - SEDE CORRIENTES MESA DE ENTRADA', 29379.5, 0, '1700000526', 103, NULL);

--
-- Disparadores `detalle_factura`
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
								val_old = OLD.observacion,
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
								val_new = NEW.observacion,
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
								END IF;IF !(OLD.observacion <=> NEW.observacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'detalle_factura',
										campo = 'observacion',
										registro_id = NEW.id_detalle_factura,
										val_old = OLD.observacion,
										val_new = NEW.observacion,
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
  MODIFY `id_detalle_factura` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=265;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
