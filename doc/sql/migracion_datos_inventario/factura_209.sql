-- phpMyAdmin SQL Dump
-- version 4.9.5deb2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 16-06-2023 a las 10:29:05
-- Versión del servidor: 8.0.33-0ubuntu0.20.04.2
-- Versión de PHP: 7.4.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `GestionBienes`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `factura`
--

CREATE TABLE `factura` (
  `id` int NOT NULL,
  `id_proveedor` int DEFAULT NULL,
  `numeroFactura` double NOT NULL,
  `fecha` date NOT NULL,
  `montoUnitario` double NOT NULL,
  `descripcion` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `tipoAdquisicion` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `montoTotal` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Volcado de datos para la tabla `factura`
--

INSERT INTO `factura` (`id`, `id_proveedor`, `numeroFactura`, `fecha`, `montoUnitario`, `descripcion`, `tipoAdquisicion`, `montoTotal`) VALUES
(4, 4, 0, '2019-12-01', 0, 'All in one HP', 'PRESTAMO INDEF', 0),
(5, 5, 1, '2019-12-01', 0, 'CX LC727-08', 'HEREDADO', 0),
(6, 6, 3, '2020-01-17', 0, '-', 'HEREDADO', 0),
(7, 7, 3183, '2020-12-22', 25247.25, '7 telefonos ip yealink w52', 'GESTION DIRECTA', 176730.75),
(8, 8, 2747, '2020-12-21', 4308, '5 CAMARAS WEB USB', 'GESTION DIRECTA', 21540),
(9, 9, 998, '2020-12-22', 2300, 'AURICULAR NAXIDO ty-750 C/M Y ADAPTADOR', 'GESTION DIRECTA', 27600),
(10, 10, 200001421, '2021-05-05', 53175.89, '10 PC CX SERIE ATX SLIM, GABINETE SLIM', 'LICITACION PRIVADA 1/20', 531758.9),
(11, 10, 200001421, '2021-05-05', 42721.22, 'TABLET LENOVO M10 FHD PLUS', 'LICITACION PRIVADA 1/20', 170884.88),
(12, 9, 400006654, '2021-06-01', 12000, 'WebCam Logitech C920sPro', 'GESTION DIRECTA', 12000),
(13, 13, 100000164, '2021-05-20', 10500, 'Camara Logitech c920s', 'GESTION DIRECTA', 10500),
(14, 14, 4, '2021-08-17', 0, 'Notebooks Lenovo - Acompañar', 'DONACION', 0),
(15, 15, 400002521, '2021-04-09', 3238.9, 'Token mTOKEN CRYPTOID', 'GESTION DIRECTA', 32389),
(16, 15, 400002798, '2021-09-09', 48321, '6 Tablets Lenovo TB-X606x', 'Licitacion Privada', 289926),
(17, 15, 400002760, '2021-08-05', 28713, '4 WindowsPro SNGL', 'GESTION DIRECTA', 114852),
(18, 16, 400003191, '2022-02-15', 40300, 'COMBO CPU MOTHER RAM', 'GASTO FUNCIONAMIENTO', 40300),
(19, 16, 400003265, '2022-03-14', 7500, 'Router wireless TP-LINK 4ports TL-WR941HP HI POWER 3 ANTENAS 9DBI', 'GESTION DIRECTA', 75000),
(20, 13, 500000016, '2022-03-23', 7300, 'ROUTER 4P TP-LINK WR94', 'GASTO FUNCIONAMIENTO', 11614),
(21, 13, 400003191, '2022-03-23', 3751, 'WEBCAM VIDLOK XIAOMI 1080P', 'GASTO FUNCIONAMIENTO', 11614),
(22, 13, 500000016, '2022-03-23', 363, 'Cable USB Printer', 'GASTO FUNCIONAMIENTO', 11614),
(23, 17, 5211, '2022-03-29', 1900, 'LIBRO LEY 12510 DE ADMINISTRACION, EFICIENCIA Y CONTROL DE LA PROVINCIA DE SANTA FE', 'POR HABILITACION', 1900),
(24, 18, 2600001589, '2022-03-29', 69000, 'INECO SRL', 'AIRES ACONIDICIONADOS PARA JUAN DE GARAY 2967', 207000),
(25, 19, 600001117, '2022-01-05', 60099.99, 'AIRES ACONDICIONADOS JUAN DE GARAY 2967', 'GESTION DIRECTA - RESOLUCION 7-21', 240400),
(26, 15, 400003061, '2022-05-05', 104638.75, '2 (dos) SWITCH 1930-24G 4SFP+ POE 370W (JL684A)', 'Gestión Directa', 209277.5),
(27, 18, 2100000033, '2022-04-29', 350000, 'aire acondicionado surrey 18.000 frigorias frio calor', 'resolucion 65/22', 350000),
(28, 10, 200002032, '2022-05-03', 136545.78, '7 NOTEBOOK DELL PANTALLA 15.6´´ MODELO LATITUD 3520 PROCESADOR I5-1135G7 MEMORIA RAM 8GB 2400 DISCO ESTADO SOLIDO 256GB', 'LICITACION PUBLICA 176/21', 955820.46),
(29, 10, 200002032, '2022-05-03', 3751.16, '34 WEBCAM VIDLOK BY XIAOMI -Video llamada full hd 1080p -Hasta 1920x1080 píxeles -La última versión de skype -30 fps -Corrección automática de poca luz -Enchufe usb de alta velocidad 2. 0 -Incluye micrófono', 'LICITACION PUBLICA 176/21', 127539.44),
(30, 10, 200002032, '2022-05-03', 1197.77, '15 PARLANTES GENIUS SP-Q160 USB GRIS', 'LICITACION PUBLICA 176/21', 17966.55),
(31, 28, 100006166, '2022-02-21', 15217, '16 ESCRITORIOS PARA JUAN DE GARAY 2967', 'COMPRA', 243472),
(32, 21, 100000001, '2022-02-21', 0, 'MUEBLES ADQUIRIDOS POR DESARROLLO SOCIAL', 'DESARROLLO SOCIAL', 0),
(33, 27, 200000419, '2022-01-02', 26500, 'ADQ DE MUEBLE PARA ARCHIVO PERSONAL', 'RESOLUCION 150/21', 26500),
(34, 29, 200000491, '2022-05-24', 5456, 'Auriculares Adata XPG Emix H20 RGB por 34 unidades', 'Licitacion Publica 176/21', 185504),
(35, 29, 200000491, '2022-05-25', 70184, '10 PC CX SLIM CONFIG. ESPECIAL CORE i3 9300 4GB SSD 240GB MONITOR 19\"', 'LICITACIÓN PÚBLICA 176/21', 701840),
(36, 30, 2000001766, '2022-05-05', 143000, 'TV SMART 65\" 4K PHILIPS 65PUD7906/77', 'COMPRA DIRECTA 73/22', 143000),
(37, 22, 10000001, '2020-01-01', 0, 'muebles corrientes 2879 adquiridos por otra jurisdiccion', 'por otro ministerio', 0),
(38, 31, 100010980, '2022-06-08', 26390, 'ADQ POR HABILITACION - ESTABILIZADOR CELULAR GYMBAL GADNIC', 'ADQ POR HABILITACION', 52780),
(39, 27, 200000507, '2022-06-08', 197500, 'ADQ RESOLUCION 80/22 - MUEBLE A MEDIDA SALA DE VIODECONFERENCIA', 'ADQ RESOLUCION 80/22 - MUEBLE A MEDIDA SALA DE VIDEOCONFERENCIA', 197500),
(40, 32, 300023203, '2022-06-06', 110500, 'PROVISION E INSTALACIONDE SISTEMA DE ALARMA', 'Gestión Directa', 110500),
(41, 7, 200003882, '2022-05-23', 29947.5, 'Teléfono IP inalámbrico YEALINK W60P', 'COMPRA DIRECTA 21/22', 209632.5),
(42, 33, 500000722, '2022-06-14', 11500, 'CALEFACTOR LILIANA CONVECTORY CFB17 TURBO', 'ADQ POR HABILITACION', 34500),
(43, 34, 1190030598, '2022-06-16', 16000, 'adquisicion por habilitacion caloventores para eempa reconquista', 'ADQ POR HABILITACION', 48000),
(44, 35, 200001909, '2022-06-15', 12899, 'adq de caloventores para eempa rosario', 'ADQ POR HABILITACION', 38697),
(45, 23, 100000001, '2020-01-01', 0, 'Muebles adquiridos por otros ministerios', 'muesbles adquiridos por otros ministerios', 0),
(46, 36, 300000503, '2022-06-21', 10400, 'Adquisicion y Colocacion de 5 cortinas roller', 'Res 088/2022', 52000),
(47, 5, 100000001, '2020-01-01', 0, 'San Jose 1701', 'heredado', 0),
(48, 10, 200001421, '2021-05-05', 86663, 'Computadora CX Intel i5-placa de video 2GB VGA, 8GB RAM, SSD 256, HD 2TB', 'LICITACION PRIVADA 1/20', 86663),
(49, 37, 5542, '2020-04-07', 28500, 'MESA DONNET DE 1.60 POR 0.80 PATAS DE CAÑO NEGRO Y TAPA DE MADERA COLOR MARRON', 'COMPRA POR HABILITACION', 57000),
(50, 38, 800007165, '2022-06-24', 4366.7, 'CRIQUE BOTELLA 2T CROSSMAN', 'COMPRA', 4366.7),
(51, 28, 1000006496, '2022-06-14', 16370, 'ESCRITORIO ECO 120x60 cm 2 CAJ', 'COMPRA', 65480),
(52, 44, 10400001155, '2021-03-25', 25182, '4 Micrófonos inalámbricos UHF doble de mano ROSS MU-626', 'LICITACION PRIVADA RES 33/21', 100728),
(53, 28, 1000006541, '2022-07-08', 20772, 'SILLAS DE ESCRITORIO', 'GESTION DIRECTA - RESOLUCION N° 80-22', 353124),
(54, 34, 11900031950, '2022-07-16', 36000, 'TABLET X-VIEW 10\'\' TUNGSTEN MAX 32+2G GRIS OSCURO', 'COMPRA POR HABILITACION', 72000),
(55, 37, 2500007514, '2022-08-02', 31320, 'MESA GARDEN LIFE 180 - MULTIUSO PLEGABLE PLASTICA C/ESTRIBO', 'ADQ POR HABILITACION', 62640),
(56, 30, 170000219, '2022-07-29', 96600, 'AIRE ACONDICIONADO - RECONQUISTA', 'COMPRA', 96600),
(57, 47, 1100000435, '2022-06-16', 17290, 'adq de 3 calefactores longvie ee2 elec 2000 watts', 'ADQ POR HABILITACION', 51870),
(58, 38, 800007600, '2022-08-16', 1033.3, 'REFLECTOR LED 10W', 'ADQ POR HABILITACION', 2066.6),
(59, 34, 11900032847, '2022-08-17', 36000, '2 tablet X-VIEW 10\'\' TUNGSTEN MAX 32+2G GRIS OSCURO', 'Compra por Habilitacion', 72000),
(60, 48, 300000012, '2022-12-01', 3300, 'CAMINO DE MESA', 'COMPRA', 3300),
(61, 49, 200000108, '2022-09-03', 30000, 'CORTINAS PARA OFICINA', 'COMPRA', 30000),
(62, 30, 2000001497, '2022-03-18', 47999, 'HELADERA EXHIBIDORA BRIKET MASTER 3200', 'COMPRA', 47999),
(63, 51, 1100021282, '2022-03-07', 13200, 'EXTINTOR MELISAM ABC 5 KG', 'COMPRA', 26400),
(64, 27, 400002717, '2022-08-17', 348475, 'ADQUISICION DE MUEBLES VARIOS RESOLUCION 126-22', 'GESTION DIRECTA - RESOLUCION 126-22', 348475),
(65, 16, 400003839, '2022-09-09', 38675, '2 TABLET LENOVO 10.3\" 32GB 3GB TB-X6C6F', 'COMPRA POR HABILITACION', 77350),
(66, 16, 4000003439, '2022-05-03', 8000, 'RECONQUISTA-ROUTER WIRLESS TP LINK 4 PORTS', 'COMPRA POR HABILITACION', 8000),
(67, 33, 500000936, '2022-06-27', 57000, 'CASA DE AMPARO-TERMOTANQUE LONGVIE T3050P 50LTS COLOR BLANCO', 'COMPRA POR HABILITACION', 57000),
(68, 53, 6989, '2020-06-01', 160150, 'ADQ DE BANDERAS DE CEREMONIA CON ASTA, PEDESTAL Y MOÑOS', 'GESTION DIRECTA RES 73/20', 16015),
(69, 54, 1521, '2021-02-08', 73550, 'ADQ DE MUEBLES A MEDIDA CON INTEGRACION DE TV', 'GESTION DIRECTA RES 15-21 SEIYG', 147100),
(70, 36, 300000410, '2020-07-02', 12568, 'ADQ DE CORTINAS ROLLER', 'GESTION DIRECTA RES 51-20 SEIYG', 62840),
(71, 55, 100000028, '2022-07-21', 25400, 'ADQ DE RULETAS', 'GESTION DIRECTA RES 141-22', 152400),
(72, 56, 1200001329, '2022-09-27', 2945, 'ADQ. DE LIBROS \"LAS MALAS\" Y \"SOY UNA TONTA POR QUERERTE\"', 'HABILITACION', 17670),
(73, 57, 100005542, '2022-09-21', 74999, 'LENTE CANON EF 75-300 f4-5,6 III', 'HABILITACION', 74999),
(74, 58, 900003853, '2022-09-28', 2775.98, 'PIZARRA OLAMI ECO DESING', 'COMPRA POR HABILITACION', 2775.98),
(75, 31, 200011569, '2022-09-22', 10495, 'PAVA ELECTRICA LILIANA AP975 TEMPOMATE NEGRA 220V 1.7L', 'COMPRA POR HABILITACION', 10495),
(76, 59, 400001237, '2022-08-31', 237278, 'Notebook DELL Latitude 3420 i7', 'LICITACIÓN PÚBLICA 176/21', 711834),
(77, 37, 2500008297, '2022-10-12', 33490, 'adquisicion de mesa plegable', 'por habilitacion', 33490),
(78, 60, 100000053, '2022-09-22', 23274.05, 'JUEGOS DIDACTICOS PARA EVENTOS ATR', 'POR HABILITACION', 23274.05),
(79, 60, 100000053, '2022-09-22', 23274.05, 'JUEGOS DIDACTICOS PARA EVENTOS ATR', 'POR HABILITACION', 23274.05),
(80, 61, 200003958, '2022-10-13', 80000, 'OFICINAS CORRIENTES-DESTRUCTORA DE PAPEL WINNER III S', 'COMPRA POR HABILITACION', 80000),
(81, 16, 400003944, '2022-10-18', 39122, '2 TABLET LENOVO 10.3\" 32GB 3GB TB-X6C6F', 'COMPRA POR HABILITACION', 78244),
(82, 30, 1700000280, '2022-10-26', 9299, 'OFICINA SUBSEC. POLITICA DE IGUALDAD Y GENERO-PAVA ELECTRICA 1.7L CON SELECTOR DE TEMPERATURA', 'COMPRA POR HABILITACION', 18598),
(83, 62, 200002301, '2022-09-29', 100320, '3 Reloj control asistencia ZK Mod. F22', 'GESTION DIRECTA 219/22', 300960),
(84, 26, 500004300, '2022-10-26', 990, 'adquisicion de libros - diversos autores y titulos', 'por habilitacion', 31680),
(85, 26, 500004300, '2022-10-26', 990, 'adquisicion de libros - diversos autores y titulos', 'por habilitacion', 31680),
(86, 64, 100000061, '2022-11-15', 54498.6, 'MINI PC ASUS 4GB SSD 240', 'CAJA CHICA', 54498.6),
(87, 36, 30000546, '2022-11-18', 11825, 'CORTINAS ENROLLABLES VERTILUX SISTEMA 15/32. ACCIONAMIENTO A CADENA PLASTICA.TELA POLIESTER MATTIZ GREY', 'COMPRA POR HABILITACION', 47300),
(88, 64, 100000056, '2022-10-31', 37490, 'SECRET. DE FORMACION Y CAPACITACION PARA LA IGUALDAD-PARALANTE PORTATIL MOONKI-SOUND MS 1600b', 'COMPRA POR HABILITACION', 37490),
(89, 66, 300010621, '2022-11-10', 6800, 'MOVILIDAD-EXTINTOR DE POLVO ABC DE 1KG DE CAPACIDAD', 'COMPRA POR HABILITACION', 6800),
(90, 67, 600001072, '2022-11-07', 41820, 'cortinas roller black out', 'por habilitacion', 41820),
(91, 27, 1000200000635, '2022-12-05', 28800, 'ADQ. DE MUEBLES LIC PRIVADA 6-22 - MUEBLE DE GUARDADO', 'LIC PRIVADA 6/22', 259200),
(92, 27, 2000200000635, '2022-12-05', 24700, 'CAJONERA RODANTE - ADQ LIC PRIVADA 6-22', 'LIC PRIVADA 6-12', 74100),
(93, 27, 3000200000635, '2022-12-05', 24300, 'ESCRITORIO DE COMPUTACION - LIC PRIVADA 6-22', 'LIC PRIVADA 6-22', 24300),
(94, 27, 4000200000635, '2022-12-05', 36500, 'ESCRITORIO EN L - LIC PRIVADA 6-22', 'LIC PRIVADA 6-12', 36500),
(95, 27, 5000200000635, '2022-12-05', 21200, 'BIBLIOTECA SIN ESTANTES - LIC PRIVADA 6-22', 'LIC PRIVADA 6-22', 21200),
(96, 27, 6000200000635, '2022-12-05', 38500, 'SILLA MODELO LINK - LIC PRIVADA 6/22', 'LIC PRIVADA 6-22', 38500),
(97, 27, 7000200000635, '2022-12-05', 56250, 'SILLA GERENCIAL MODELO PANAMA - LIC PRIV 6-22', 'LIC PRIVADA 6-22', 168750),
(98, 68, 800002489, '2022-12-06', 5060, 'PERCHERO DE PIE NEGRO', 'LIC PRIVADA 6-22', 5060),
(99, 69, 300002388, '2022-12-12', 679824.74, '2 UNIDADES UPS 3KVA ONLINE CON BAT INTERNAS Y BANCO DE BATERIAS', 'POR LICITACION PRIVADA', 1303737.97),
(100, 69, 300002388, '2022-12-12', 422449.98, '1 UPS 6KVA ONLINE + BANCO DE BATERIAS', 'POR LICITACION PRIVADA', 1303737.97),
(101, 69, 300002388, '2022-12-12', 201463.25, 'ATS RACKEABLE', 'POR LICITACION PRIVADA', 1303737.97),
(102, 24, 10000001, '2020-01-01', 0, 'casa de amparo', 'casa de amparo', 0),
(103, 15, 400003323, '2022-12-13', 1344861.2, '2 RACK EASY ER6212 42U C/ACCESORIOS MARCA APC', 'POR LICITACION PRIVADA', 1359261.4),
(104, 15, 400003323, '2022-12-13', 14400.2, '1 ORGANIZADOR VERTICAL C/ANILLAS METALICAS', 'POR LICITACION PRIVADA', 1359261.4),
(105, 10, 0, '2022-12-21', 1, 'Computadoras desarrollo', 'LICITACION PRIVADA 1/20', 2),
(106, 70, 300001295, '2022-11-23', 280061.25, 'EQUIPO DE VIDEOCONFERENCIA LOGITECH MEETUP + MICRÓFONO EXPANSION', 'COMPRA DIRECTA 64/22', 280061.25),
(107, 9, 300001938, '2022-12-29', 49990, 'MONITOR LG 20MK400H', 'Directa', 49990),
(108, 71, 100000146, '2022-12-22', 252680, 'GAZEBO 3 X 3 CON LONA PAREDES ESTRUCTURA DE HIERRO Y LOGO IMPRESO', 'GESTION DIRECTA RES 316/22', 252680),
(109, 15, 400003346, '2023-01-04', 199495.5, 'Notebook Lenovo V14 G2 ITL', 'COMPRA DIRECTA 87/22', 398991),
(110, 72, 200000306, '2023-01-05', 1640, 'PERCHERO DE PARED  /  CESTOS DE BASURA', 'Lic Priv 06/22', 9240),
(111, 28, 1000006828, '2022-12-13', 29500, 'silla baja dina', 'lic pri 6/22 - res 291/22', 472000),
(112, 28, 1001000006828, '2022-12-13', 11300, 'silla luna fija', 'lic priv 6/22 - res 291-22', 180800),
(113, 27, 200000678, '2022-12-29', 78550, 'PUESTO DE TRABAJO EN FORMA L , PERCHERO DE PIE, CESTO PAPELERO', 'COMPRA POR HABILITACION', 78550),
(114, 30, 1700000349, '2022-12-26', 2437, 'MICRÓFONO VOCAL DINÁMICO', 'CONTRATACIÓN DIRECTA 88/22', 2437),
(115, 16, 400004314, '2023-03-07', 28700, 'AURICULARES INALAMBRICOS CON MICROFONO JBL LIVE FREE NC+ TWS BLUETOOTH BLACK', 'COMPRA DIRECTA', 28700),
(116, 73, 600025519, '2023-01-07', 141141, 'GADNIC Proyector Starpro WiFi 7000Lum HDMI x2 USB VGA - PROJ038W', 'COMPRA DIRECTA 88/22', 184998),
(117, 73, 600025519, '2023-01-07', 35783, 'CROWN MUSTANG NUKE8 - Doble woofer 8', 'COMPRA DIRECTA 88/22', 184998),
(118, 63, 500004300, '2022-10-26', 31680, 'LIBROS PARA KERMES EN PUTOS VIOLETAS', 'COMPRA POR HABILITACION', 31680),
(119, 17, 400006866, '2023-03-17', 14501, 'LEY Nº12510 COMENTADA Y EMPLEO PUBLICO', 'COMPRA POR HABILITACION', 14501),
(120, 30, 17000000368, '2023-12-29', 55500, 'HORNO ELECTRICO CON ANAFE', 'POR HABILITACION', 55500),
(121, 30, 1700000495, '2023-04-27', 14332.33, 'adquisicion de cafetera y pavas electricas', 'POR HABILITACION', 42997),
(122, 75, 300000001, '2023-05-05', 115000, 'GAZEBO CON ESTRUCTURA DE HIERRO DE 3X3 ARMABLE CON FALDONES IMPRESOS CON LOGO INSTITUCIONAL', 'GESTION DIRECTA', 230000),
(123, 27, 200000971, '2023-05-31', 47500, 'ARMARIO BAJO MEDIDAS 90.45.85H', 'POR HABILITACION', 47500),
(124, 30, 1700000526, '2023-06-13', 29379.5, 'ADQUISICION DE PANEL DE VIDRIO Y CALOVENTOR - SEDE CORRIENTES MESA DE ENTRADA', 'POR HABILITACION', 58759);

--
-- Disparadores `factura`
--
DELIMITER $$
CREATE TRIGGER `factura_delete` BEFORE DELETE ON `factura` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO GestionBienes_auditoria SET
								accion = @accion,
								tabla = 'factura',
								campo = 'id_proveedor',
								registro_id = OLD.id,
								val_old = OLD.id_proveedor,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO GestionBienes_auditoria SET
								accion = @accion,
								tabla = 'factura',
								campo = 'numeroFactura',
								registro_id = OLD.id,
								val_old = OLD.numeroFactura,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO GestionBienes_auditoria SET
								accion = @accion,
								tabla = 'factura',
								campo = 'fecha',
								registro_id = OLD.id,
								val_old = OLD.fecha,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO GestionBienes_auditoria SET
								accion = @accion,
								tabla = 'factura',
								campo = 'montoUnitario',
								registro_id = OLD.id,
								val_old = OLD.montoUnitario,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO GestionBienes_auditoria SET
								accion = @accion,
								tabla = 'factura',
								campo = 'descripcion',
								registro_id = OLD.id,
								val_old = OLD.descripcion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO GestionBienes_auditoria SET
								accion = @accion,
								tabla = 'factura',
								campo = 'tipoAdquisicion',
								registro_id = OLD.id,
								val_old = OLD.tipoAdquisicion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO GestionBienes_auditoria SET
								accion = @accion,
								tabla = 'factura',
								campo = 'montoTotal',
								registro_id = OLD.id,
								val_old = OLD.montoTotal,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `factura_insert` AFTER INSERT ON `factura` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO GestionBienes_auditoria SET
								accion = @accion,
								tabla = 'factura',
								campo = 'id_proveedor',
								registro_id = NEW.id,
								val_old = NULL,
								val_new = NEW.id_proveedor,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO GestionBienes_auditoria SET
								accion = @accion,
								tabla = 'factura',
								campo = 'numeroFactura',
								registro_id = NEW.id,
								val_old = NULL,
								val_new = NEW.numeroFactura,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO GestionBienes_auditoria SET
								accion = @accion,
								tabla = 'factura',
								campo = 'fecha',
								registro_id = NEW.id,
								val_old = NULL,
								val_new = NEW.fecha,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO GestionBienes_auditoria SET
								accion = @accion,
								tabla = 'factura',
								campo = 'montoUnitario',
								registro_id = NEW.id,
								val_old = NULL,
								val_new = NEW.montoUnitario,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO GestionBienes_auditoria SET
								accion = @accion,
								tabla = 'factura',
								campo = 'descripcion',
								registro_id = NEW.id,
								val_old = NULL,
								val_new = NEW.descripcion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO GestionBienes_auditoria SET
								accion = @accion,
								tabla = 'factura',
								campo = 'tipoAdquisicion',
								registro_id = NEW.id,
								val_old = NULL,
								val_new = NEW.tipoAdquisicion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO GestionBienes_auditoria SET
								accion = @accion,
								tabla = 'factura',
								campo = 'montoTotal',
								registro_id = NEW.id,
								val_old = NULL,
								val_new = NEW.montoTotal,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `factura_update` BEFORE UPDATE ON `factura` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.id_proveedor <=> NEW.id_proveedor) THEN
								INSERT INTO GestionBienes_auditoria SET
										accion = @accion,
										tabla = 'factura',
										campo = 'id_proveedor',
										registro_id = NEW.id,
										val_old = OLD.id_proveedor,
										val_new = NEW.id_proveedor,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.numeroFactura <=> NEW.numeroFactura) THEN
								INSERT INTO GestionBienes_auditoria SET
										accion = @accion,
										tabla = 'factura',
										campo = 'numeroFactura',
										registro_id = NEW.id,
										val_old = OLD.numeroFactura,
										val_new = NEW.numeroFactura,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha <=> NEW.fecha) THEN
								INSERT INTO GestionBienes_auditoria SET
										accion = @accion,
										tabla = 'factura',
										campo = 'fecha',
										registro_id = NEW.id,
										val_old = OLD.fecha,
										val_new = NEW.fecha,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.montoUnitario <=> NEW.montoUnitario) THEN
								INSERT INTO GestionBienes_auditoria SET
										accion = @accion,
										tabla = 'factura',
										campo = 'montoUnitario',
										registro_id = NEW.id,
										val_old = OLD.montoUnitario,
										val_new = NEW.montoUnitario,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.descripcion <=> NEW.descripcion) THEN
								INSERT INTO GestionBienes_auditoria SET
										accion = @accion,
										tabla = 'factura',
										campo = 'descripcion',
										registro_id = NEW.id,
										val_old = OLD.descripcion,
										val_new = NEW.descripcion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.tipoAdquisicion <=> NEW.tipoAdquisicion) THEN
								INSERT INTO GestionBienes_auditoria SET
										accion = @accion,
										tabla = 'factura',
										campo = 'tipoAdquisicion',
										registro_id = NEW.id,
										val_old = OLD.tipoAdquisicion,
										val_new = NEW.tipoAdquisicion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.montoTotal <=> NEW.montoTotal) THEN
								INSERT INTO GestionBienes_auditoria SET
										accion = @accion,
										tabla = 'factura',
										campo = 'montoTotal',
										registro_id = NEW.id,
										val_old = OLD.montoTotal,
										val_new = NEW.montoTotal,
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
-- Indices de la tabla `factura`
--
ALTER TABLE `factura`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_F9EBA00996F5D4E9` (`id_proveedor`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `factura`
--
ALTER TABLE `factura`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=125;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `factura`
--
ALTER TABLE `factura`
  ADD CONSTRAINT `FK_F9EBA00996F5D4E9` FOREIGN KEY (`id_proveedor`) REFERENCES `proveedor` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
