-- phpMyAdmin SQL Dump
-- version 4.9.5deb2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 16-06-2023 a las 10:16:20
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
  `cabecera_factura_id_cabecera_factura` int NOT NULL,
  `id_proveedor` int DEFAULT NULL,
  `observacion` double NOT NULL,
  `fecha` date NOT NULL,
  `importe_unitario` double NOT NULL,
  `descripcion` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `tipoAdquisicion` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `montoTotal` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Volcado de datos para la tabla `factura`
--

INSERT INTO `detalle_factura` (`descripcion`, `importe_unitario`, `cantidad`, `observacion`, `cabecera_factura_id_cabecera_factura`, `fecha_baja`) VALUES
('All in one HP', 0, 0, 0, 4, NULL),
('CX LC727-08', 0, 0, 1, 5, NULL),
('-', 0, 0, 3, 6, NULL),
('7 telefonos ip yealink w52', 25247.25, 0, 3183, 7, NULL),
('5 CAMARAS WEB USB', 4308, 0, 2747, 8, NULL),
('AURICULAR NAXIDO ty-750 C/M Y ADAPTADOR', 2300, 0, 998, 9, NULL),
('10 PC CX SERIE ATX SLIM, GABINETE SLIM', 53175.89, 0, 200001421, 10, NULL),
('TABLET LENOVO M10 FHD PLUS', 42721.22, 0, 200001421, 11, NULL),
('WebCam Logitech C920sPro', 12000, 0, 400006654, 12, NULL),
('Camara Logitech c920s', 10500, 0, 100000164, 13, NULL),
('Notebooks Lenovo - Acompañar', 0, 0, 4, 14, NULL),
('Token mTOKEN CRYPTOID', 3238.9, 0, 400002521, 15, NULL),
('6 Tablets Lenovo TB-X606x', 48321, 0, 400002798, 16, NULL),
('4 WindowsPro SNGL', 28713, 0, 400002760, 17, NULL),
('COMBO CPU MOTHER RAM', 40300, 0, 400003191, 18, NULL),
('Router wireless TP-LINK 4ports TL-WR941HP HI POWER 3 ANTENAS 9DBI', 7500, 0, 400003265, 19, NULL),
('ROUTER 4P TP-LINK WR94', 7300, 0, 500000016, 20, NULL),
('WEBCAM VIDLOK XIAOMI 1080P', 3751, 0, 400003191, 21, NULL),
('Cable USB Printer', 363, 0, 500000016, 22, NULL),
('LIBRO LEY 12510 DE ADMINISTRACION, EFICIENCIA Y CONTROL DE LA PROVINCIA DE SANTA FE', 1900, 0, 5211, 23, NULL),
('INECO SRL', 69000, 0, 2600001589, 24, NULL),
('AIRES ACONDICIONADOS JUAN DE GARAY 2967', 60099.99, 0, 600001117, 25, NULL),
('2 (dos) SWITCH 1930-24G 4SFP+ POE 370W (JL684A)', 104638.75, 0, 400003061, 26, NULL),
('aire acondicionado surrey 18.000 frigorias frio calor', 350000, 0, 2100000033, 27, NULL),
('7 NOTEBOOK DELL PANTALLA 15.6´´ MODELO LATITUD 3520 PROCESADOR I5-1135G7 MEMORIA RAM 8GB 2400 DISCO ESTADO SOLIDO 256GB', 136545.78, 0, 200002032, 28, NULL),
('34 WEBCAM VIDLOK BY XIAOMI -Video llamada full hd 1080p -Hasta 1920x1080 píxeles -La última versión de skype -30 fps -Corrección automática de poca luz -Enchufe usb de alta velocidad 2. 0 -Incluye micrófono', 3751.16, 0, 200002032, 29, NULL),
('15 PARLANTES GENIUS SP-Q160 USB GRIS', 1197.77, 0, 200002032, 30, NULL),
('16 ESCRITORIOS PARA JUAN DE GARAY 2967', 15217, 0, 100006166, 31, NULL),
('MUEBLES ADQUIRIDOS POR DESARROLLO SOCIAL', 0, 0, 100000001, 32, NULL),
('ADQ DE MUEBLE PARA ARCHIVO PERSONAL', 26500, 0, 200000419, 33, NULL),
('Auriculares Adata XPG Emix H20 RGB por 34 unidades', 5456, 0, 200000491, 34, NULL),
('10 PC CX SLIM CONFIG. ESPECIAL CORE i3 9300 4GB SSD 240GB MONITOR 19\"', 70184, 0, 200000491, 35, NULL),
('TV SMART 65\" 4K PHILIPS 65PUD7906/77', 143000, 0, 2000001766, 36, NULL),
('muebles corrientes 2879 adquiridos por otra jurisdiccion', 0, 0, 10000001, 37, NULL),
('ADQ POR HABILITACION - ESTABILIZADOR CELULAR GYMBAL GADNIC', 26390, 0, 100010980, 38, NULL),
('ADQ RESOLUCION 80/22 - MUEBLE A MEDIDA SALA DE VIODECONFERENCIA', 197500, 0, 200000507, 39, NULL),
('PROVISION E INSTALACIONDE SISTEMA DE ALARMA', 110500, 0, 300023203, 40, NULL),
('Teléfono IP inalámbrico YEALINK W60P', 29947.5, 0, 200003882, 41, NULL),
('CALEFACTOR LILIANA CONVECTORY CFB17 TURBO', 11500, 0, 500000722, 42, NULL),
('adquisicion por habilitacion caloventores para eempa reconquista', 16000, 0, 1190030598, 43, NULL),
('adq de caloventores para eempa rosario', 12899, 0, 200001909, 44, NULL),
('Muebles adquiridos por otros ministerios', 0, 0, 100000001, 45, NULL),
('Adquisicion y Colocacion de 5 cortinas roller', 10400, 0, 300000503, 46, NULL),
('San Jose 1701', 0, 0, 100000001, 47, NULL),
('Computadora CX Intel i5-placa de video 2GB VGA, 8GB RAM, SSD 256, HD 2TB', 86663, 0, 200001421, 48, NULL),
('MESA DONNET DE 1.60 POR 0.80 PATAS DE CAÑO NEGRO Y TAPA DE MADERA COLOR MARRON', 28500, 0, 5542, 49, NULL),
('CRIQUE BOTELLA 2T CROSSMAN', 4366.7, 0, 800007165, 50, NULL),
('ESCRITORIO ECO 120x60 cm 2 CAJ', 16370, 0, 1000006496, 51, NULL),
('4 Micrófonos inalámbricos UHF doble de mano ROSS MU-626', 25182, 0, 10400001155, 52, NULL),
('SILLAS DE ESCRITORIO', 20772, 0, 1000006541, 53, NULL),
('TABLET X-VIEW 10\'\' TUNGSTEN MAX 32+2G GRIS OSCURO', 36000, 0, 11900031950, 54, NULL),
('MESA GARDEN LIFE 180 - MULTIUSO PLEGABLE PLASTICA C/ESTRIBO', 31320, 0, 2500007514, 55, NULL),
('AIRE ACONDICIONADO - RECONQUISTA', 96600, 0, 170000219, 56, NULL),
('adq de 3 calefactores longvie ee2 elec 2000 watts', 17290, 0, 1100000435, 57, NULL),
('REFLECTOR LED 10W', 1033.3, 0, 800007600, 58, NULL),
('2 tablet X-VIEW 10\'\' TUNGSTEN MAX 32+2G GRIS OSCURO', 36000, 0, 11900032847, 59, NULL),
('CAMINO DE MESA', 3300, 0, 300000012, 60, NULL),
('CORTINAS PARA OFICINA', 30000, 0, 200000108, 61, NULL),
('HELADERA EXHIBIDORA BRIKET MASTER 3200', 47999, 0, 2000001497, 62, NULL),
('EXTINTOR MELISAM ABC 5 KG', 13200, 0, 1100021282, 63, NULL),
('ADQUISICION DE MUEBLES VARIOS RESOLUCION 126-22', 348475, 0, 400002717, 64, NULL),
('2 TABLET LENOVO 10.3\" 32GB 3GB TB-X6C6F', 38675, 0, 400003839, 65, NULL),
('RECONQUISTA-ROUTER WIRLESS TP LINK 4 PORTS', 8000, 0, 4000003439, 66, NULL),
('CASA DE AMPARO-TERMOTANQUE LONGVIE T3050P 50LTS COLOR BLANCO', 57000, 0, 500000936, 67, NULL),
('ADQ DE BANDERAS DE CEREMONIA CON ASTA, PEDESTAL Y MOÑOS', 160150, 0, 6989, 68, NULL),
('ADQ DE MUEBLES A MEDIDA CON INTEGRACION DE TV', 73550, 0, 1521, 69, NULL),
('ADQ DE CORTINAS ROLLER', 12568, 0, 300000410, 70, NULL),
('ADQ DE RULETAS', 25400, 0, 100000028, 71, NULL),
('ADQ. DE LIBROS \"LAS MALAS\" Y \"SOY UNA TONTA POR QUERERTE\"', 2945, 0, 1200001329, 72, NULL),
('LENTE CANON EF 75-300 f4-5,6 III', 74999, 0, 100005542, 73, NULL),
('PIZARRA OLAMI ECO DESING', 2775.98, 0, 900003853, 74, NULL),
('PAVA ELECTRICA LILIANA AP975 TEMPOMATE NEGRA 220V 1.7L', 10495, 0, 200011569, 75, NULL),
('Notebook DELL Latitude 3420 i7', 237278, 0, 400001237, 76, NULL),
('adquisicion de mesa plegable', 33490, 0, 2500008297, 77, NULL),
('JUEGOS DIDACTICOS PARA EVENTOS ATR', 23274.05, 0, 100000053, 78, NULL),
('JUEGOS DIDACTICOS PARA EVENTOS ATR', 23274.05, 0, 100000053, 79, NULL),
('OFICINAS CORRIENTES-DESTRUCTORA DE PAPEL WINNER III S', 80000, 0, 200003958, 80, NULL),
('2 TABLET LENOVO 10.3\" 32GB 3GB TB-X6C6F', 39122, 0, 400003944, 81, NULL),
('OFICINA SUBSEC. POLITICA DE IGUALDAD Y GENERO-PAVA ELECTRICA 1.7L CON SELECTOR DE TEMPERATURA', 9299, 0, 1700000280, 82, NULL),
('3 Reloj control asistencia ZK Mod. F22', 100320, 0, 200002301, 83, NULL),
('adquisicion de libros - diversos autores y titulos', 990, 0, 500004300, 84, NULL),
('adquisicion de libros - diversos autores y titulos', 990, 0, 500004300, 85, NULL),
('MINI PC ASUS 4GB SSD 240', 54498.6, 0, 100000061, 86, NULL),
('CORTINAS ENROLLABLES VERTILUX SISTEMA 15/32. ACCIONAMIENTO A CADENA PLASTICA.TELA POLIESTER MATTIZ GREY', 11825, 0, 30000546, 87, NULL),
('SECRET. DE FORMACION Y CAPACITACION PARA LA IGUALDAD-PARALANTE PORTATIL MOONKI-SOUND MS 1600b', 37490, 0, 100000056, 88, NULL),
('MOVILIDAD-EXTINTOR DE POLVO ABC DE 1KG DE CAPACIDAD', 6800, 0, 300010621, 89, NULL),
('cortinas roller black out', 41820, 0, 600001072, 90, NULL),
('ADQ. DE MUEBLES LIC PRIVADA 6-22 - MUEBLE DE GUARDADO', 28800, 0, 1000200000635, 91, NULL),
('CAJONERA RODANTE - ADQ LIC PRIVADA 6-22', 24700, 0, 2000200000635, 92, NULL),
('ESCRITORIO DE COMPUTACION - LIC PRIVADA 6-22', 24300, 0, 3000200000635, 93, NULL),
('ESCRITORIO EN L - LIC PRIVADA 6-22', 36500, 0, 4000200000635, 94, NULL),
('BIBLIOTECA SIN ESTANTES - LIC PRIVADA 6-22', 21200, 0, 5000200000635, 95, NULL),
('SILLA MODELO LINK - LIC PRIVADA 6/22', 38500, 0, 6000200000635, 96, NULL),
('SILLA GERENCIAL MODELO PANAMA - LIC PRIV 6-22', 56250, 0, 7000200000635, 97, NULL),
('PERCHERO DE PIE NEGRO', 5060, 0, 800002489, 98, NULL),
('2 UNIDADES UPS 3KVA ONLINE CON BAT INTERNAS Y BANCO DE BATERIAS', 679824.74, 0, 300002388, 99, NULL),
('1 UPS 6KVA ONLINE + BANCO DE BATERIAS', 422449.98, 0, 300002388, 100, NULL),
('ATS RACKEABLE', 201463.25, 0, 300002388, 101, NULL),
('casa de amparo', 0, 0, 10000001, 102, NULL),
('2 RACK EASY ER6212 42U C/ACCESORIOS MARCA APC', 1344861.2, 0, 400003323, 103, NULL),
('1 ORGANIZADOR VERTICAL C/ANILLAS METALICAS', 14400.2, 0, 400003323, 104, NULL),
('Computadoras desarrollo', 1, 0, 0, 105, NULL),
('EQUIPO DE VIDEOCONFERENCIA LOGITECH MEETUP + MICRÓFONO EXPANSION', 280061.25, 0, 300001295, 106, NULL),
('MONITOR LG 20MK400H', 49990, 0, 300001938, 107, NULL),
('GAZEBO 3 X 3 CON LONA PAREDES ESTRUCTURA DE HIERRO Y LOGO IMPRESO', 252680, 0, 100000146, 108, NULL),
('Notebook Lenovo V14 G2 ITL', 199495.5, 0, 400003346, 109, NULL),
('PERCHERO DE PARED  /  CESTOS DE BASURA', 1640, 0, 200000306, 110, NULL),
('silla baja dina', 29500, 0, 1000006828, 111, NULL),
('silla luna fija', 11300, 0, 1001000006828, 112, NULL),
('PUESTO DE TRABAJO EN FORMA L , PERCHERO DE PIE, CESTO PAPELERO', 78550, 0, 200000678, 113, NULL),
('MICRÓFONO VOCAL DINÁMICO', 2437, 0, 1700000349, 114, NULL),
('AURICULARES INALAMBRICOS CON MICROFONO JBL LIVE FREE NC+ TWS BLUETOOTH BLACK', 28700, 0, 400004314, 115, NULL),
('GADNIC Proyector Starpro WiFi 7000Lum HDMI x2 USB VGA - PROJ038W', 141141, 0, 600025519, 116, NULL),
('CROWN MUSTANG NUKE8 - Doble woofer 8', 35783, 0, 600025519, 117, NULL),
('LIBROS PARA KERMES EN PUTOS VIOLETAS', 31680, 0, 500004300, 118, NULL),
('LEY Nº12510 COMENTADA Y EMPLEO PUBLICO', 14501, 0, 400006866, 119, NULL),
('HORNO ELECTRICO CON ANAFE', 55500, 0, 17000000368, 120, NULL),
('adquisicion de cafetera y pavas electricas', 14332.33, 0, 1700000495, 121, NULL),
('GAZEBO CON ESTRUCTURA DE HIERRO DE 3X3 ARMABLE CON FALDONES IMPRESOS CON LOGO INSTITUCIONAL', 115000, 0, 300000001, 122, NULL),
('ARMARIO BAJO MEDIDAS 90.45.85H', 47500, 0, 200000971, 123, NULL),
('ADQUISICION DE PANEL DE VIDRIO Y CALOVENTOR - SEDE CORRIENTES MESA DE ENTRADA', 29379.5, 0, 1700000526, 124, NULL);

--
-- Disparadores `factura`
--
-- Parece que su tabla utiliza disparadores («triggers»);
-- exportar los alias no podría funcionar correctamente en todos los casos.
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
								registro_id = OLD.`cabecera_factura_id_cabecera_factura`,
								val_old = OLD.id_proveedor,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO GestionBienes_auditoria SET
								accion = @accion,
								tabla = 'factura',
								campo = 'numeroFactura',
								registro_id = OLD.`cabecera_factura_id_cabecera_factura`,
								val_old = OLD.`observacion`,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO GestionBienes_auditoria SET
								accion = @accion,
								tabla = 'factura',
								campo = 'fecha',
								registro_id = OLD.`cabecera_factura_id_cabecera_factura`,
								val_old = OLD.fecha,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO GestionBienes_auditoria SET
								accion = @accion,
								tabla = 'factura',
								campo = 'montoUnitario',
								registro_id = OLD.`cabecera_factura_id_cabecera_factura`,
								val_old = OLD.`importe_unitario`,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO GestionBienes_auditoria SET
								accion = @accion,
								tabla = 'factura',
								campo = 'descripcion',
								registro_id = OLD.`cabecera_factura_id_cabecera_factura`,
								val_old = OLD.descripcion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO GestionBienes_auditoria SET
								accion = @accion,
								tabla = 'factura',
								campo = 'tipoAdquisicion',
								registro_id = OLD.`cabecera_factura_id_cabecera_factura`,
								val_old = OLD.tipoAdquisicion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO GestionBienes_auditoria SET
								accion = @accion,
								tabla = 'factura',
								campo = 'montoTotal',
								registro_id = OLD.`cabecera_factura_id_cabecera_factura`,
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
								registro_id = NEW.`cabecera_factura_id_cabecera_factura`,
								val_old = NULL,
								val_new = NEW.id_proveedor,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO GestionBienes_auditoria SET
								accion = @accion,
								tabla = 'factura',
								campo = 'numeroFactura',
								registro_id = NEW.`cabecera_factura_id_cabecera_factura`,
								val_old = NULL,
								val_new = NEW.`observacion`,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO GestionBienes_auditoria SET
								accion = @accion,
								tabla = 'factura',
								campo = 'fecha',
								registro_id = NEW.`cabecera_factura_id_cabecera_factura`,
								val_old = NULL,
								val_new = NEW.fecha,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO GestionBienes_auditoria SET
								accion = @accion,
								tabla = 'factura',
								campo = 'montoUnitario',
								registro_id = NEW.`cabecera_factura_id_cabecera_factura`,
								val_old = NULL,
								val_new = NEW.`importe_unitario`,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO GestionBienes_auditoria SET
								accion = @accion,
								tabla = 'factura',
								campo = 'descripcion',
								registro_id = NEW.`cabecera_factura_id_cabecera_factura`,
								val_old = NULL,
								val_new = NEW.descripcion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO GestionBienes_auditoria SET
								accion = @accion,
								tabla = 'factura',
								campo = 'tipoAdquisicion',
								registro_id = NEW.`cabecera_factura_id_cabecera_factura`,
								val_old = NULL,
								val_new = NEW.tipoAdquisicion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO GestionBienes_auditoria SET
								accion = @accion,
								tabla = 'factura',
								campo = 'montoTotal',
								registro_id = NEW.`cabecera_factura_id_cabecera_factura`,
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
										registro_id = NEW.`cabecera_factura_id_cabecera_factura`,
										val_old = OLD.id_proveedor,
										val_new = NEW.id_proveedor,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.`observacion` <=> NEW.`observacion`) THEN
								INSERT INTO GestionBienes_auditoria SET
										accion = @accion,
										tabla = 'factura',
										campo = 'numeroFactura',
										registro_id = NEW.`cabecera_factura_id_cabecera_factura`,
										val_old = OLD.`observacion`,
										val_new = NEW.`observacion`,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha <=> NEW.fecha) THEN
								INSERT INTO GestionBienes_auditoria SET
										accion = @accion,
										tabla = 'factura',
										campo = 'fecha',
										registro_id = NEW.`cabecera_factura_id_cabecera_factura`,
										val_old = OLD.fecha,
										val_new = NEW.fecha,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.`importe_unitario` <=> NEW.`importe_unitario`) THEN
								INSERT INTO GestionBienes_auditoria SET
										accion = @accion,
										tabla = 'factura',
										campo = 'montoUnitario',
										registro_id = NEW.`cabecera_factura_id_cabecera_factura`,
										val_old = OLD.`importe_unitario`,
										val_new = NEW.`importe_unitario`,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.descripcion <=> NEW.descripcion) THEN
								INSERT INTO GestionBienes_auditoria SET
										accion = @accion,
										tabla = 'factura',
										campo = 'descripcion',
										registro_id = NEW.`cabecera_factura_id_cabecera_factura`,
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
										registro_id = NEW.`cabecera_factura_id_cabecera_factura`,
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
										registro_id = NEW.`cabecera_factura_id_cabecera_factura`,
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
  ADD PRIMARY KEY (`cabecera_factura_id_cabecera_factura`),
  ADD KEY `IDX_F9EBA00996F5D4E9` (`id_proveedor`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `factura`
--
ALTER TABLE `factura`
  MODIFY `cabecera_factura_id_cabecera_factura` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=125;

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
