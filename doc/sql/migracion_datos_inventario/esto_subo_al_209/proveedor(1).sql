-- phpMyAdmin SQL Dump
-- version 4.9.5deb2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 21-06-2023 a las 09:13:01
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
-- Estructura de tabla para la tabla `proveedor`
--

CREATE TABLE `proveedor` (
  `id_proveedor` int NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `cuil` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `direccion` varchar(255) DEFAULT NULL,
  `telefono` varchar(45) DEFAULT NULL,
  `email` varchar(45) DEFAULT NULL,
  `organismo_publico` varchar(45) NOT NULL,
  `localidad_id` int NOT NULL,
  `fecha_baja` date DEFAULT NULL COMMENT 'baja por error de carga'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `proveedor`
--

INSERT INTO `proveedor` (`id_proveedor`, `nombre`, `cuil`, `direccion`, `telefono`, `email`, `organismo_publico`, `localidad_id`, `fecha_baja`) VALUES
(4, 'STG - Secretaria de Tecnologias para la Gestión', '30999007046', 'San Martín 2466', '0', 'dipai@santafe.gov.ar', '1', 322, NULL),
(5, 'CASA LGTBI', '307167378413', 'San Jose 1701', '0', 'seigualdadygenero@santafe.gob.ar', '1', 322, NULL),
(6, 'Heredado Secretaría de Estado de la Energia', '30712161384', 'Francisco Miguens 260', '0', 'ministeriodegestionpublica@santafe.gov.ar', '1', 322, NULL),
(7, 'COMUNICAR S C', '30699837020', 'RIVADAVIA 3010', '0', 'comuincarsc2@gmail.com', '0', 322, NULL),
(8, 'PROJECT COMPUTACION', '20077099256', 'VUCETICH 634', '0', 'danielc@project-computacion.com.ar', '0', 284, NULL),
(9, 'SISCOMP', '30709518662', '25 de Mayo 2701', '0', 'casacentral@siscomp.com.ar', '0', 322, NULL),
(10, 'TEM sistemas', '20242147341', 'Francia 5189', '0', 'info@temsistemas.com', '0', 322, NULL),
(13, 'PERRONE CRISTIAN', '20325081172', 'Tucuman 2568', '0', '-', '0', 284, NULL),
(14, 'MINISTERIO DE LAS MUJERES, GENEROS Y DIVERSIDAD', '30716736209', 'Balcarce 186', '0', ' ', '1', 385, NULL),
(15, 'ICOP', '30554803586', 'Primera  Junta 3057', '0', 'info@icop.com.ar', '0', 322, NULL),
(16, 'FLEMATTI JUAN MANUEL', '20294832948', '1 DE MAYO 1899', '0', '---', '0', 322, NULL),
(17, 'LIBRERIA CIVICA DE WAGNER JAVIER', '23146342019', 'SAN MARTIN 1900', '0', 'info@libreriacivica.com.ar', '0', 322, NULL),
(18, 'INECO SRL', '30613552991', 'DR ZAVALLA 1175', '0', 'ineco@arnet.com.ar', '0', 322, NULL),
(19, 'HETZER REFRIGERACION SA', '30596968380', '25 DE MAYO 3775', '0', 'hetzersa@hetzersa.com.ar', '0', 322, NULL),
(21, 'SEDE JUAN DE GARAY 2967', '307167378412', 'SEDE JUAN DE GARAY 2967', '0', 'mjlovaisa@santafe.gov.ar', '1', 322, NULL),
(22, 'SEDE CORRIENTES 2879', '307167378411', 'CORRIENTES 2879', '0', 'mjlovaisa@santafe.gov.ar', '1', 322, NULL),
(23, 'SEDE SALTA 2549', '307167378414', 'SALTA 2549', '0', 'mjlovaisa@santafe.gov.ar', '1', 322, NULL),
(24, 'SEDE CASA DE AMPARO', '307167378415', 'GRAND BOURG', '0', 'mjlovaisa@santafe.gov.ar', '1', 322, NULL),
(26, 'SEDE ROSARIO', '307167378416', 'SANTA FE 1950 - CASA DE GOBIERNO', '0', 'mjlovaisa@santafe.gov.ar', '1', 284, NULL),
(27, 'LA OFICINA AMOBLAMIENTOS', '33710316789', '9 DE JULIO 1901', '0', 'martin@laoficinamuebles.com.ar', '0', 322, NULL),
(28, 'OFFICE CENTER DE JOSE LUIS GARCIA DE HOYOS', '23117232409', 'MARCIAL CANDIOTI 3259', '0', '4553394- info@ocenter.com.ar', '0', 322, NULL),
(29, 'PAPIRO INFORMATICA', '20226827359', 'San Luis 2550', '0', 'info@papiroinformatica.com.ar', '0', 284, NULL),
(30, 'SELEX - Mueble y Hogar', '30708610808', 'San Martin 1792', '0', '--', '0', 97, NULL),
(31, 'ALMACEN DE INSUMOS DE GIUZIO GUILLERMO', '20301658592', 'CALCENA 1557', '0', 'info@almacendeinsumos.com.ar', '0', 322, NULL),
(32, 'ARIES INGENIERIA S.A.', '30709282510', 'PJE. IRALA 3756', '0', 'NO-TIENE', '0', 322, NULL),
(33, 'DUILIO HOGAR', '306783341327', 'AV GRAL PAZ 5144', '0', 'duiliohogar@hotmail.com', '0', 322, NULL),
(34, 'CASA LUI CHEMES SRL', '30716737841', 'OBLIGADO 1068', '0', 'gladiscp68@gmail.com', '0', 278, NULL),
(35, 'FERRETERIA HEREÑU SRL', '30714442291', 'CORRIENTES 5069', '0', 'aherenu@hotmail.com', '0', 284, NULL),
(36, 'DEKORA de Schnidrig Javier Horacio', '20184550475', 'ARISTOBULO DEL VALLE 5271', '0', 'info@dekorasantafe.com.ar', '0', 322, NULL),
(37, 'BODRONE', '30711226393', 'BLAS PARERA 7888', '0', 'compras.bodrone@gmail.com', '0', 322, NULL),
(38, 'MARIUTTI HNO SRL', '30708588071', 'FRANCIA 2399', '0', 'VENTAS@MARIUTTI.COM.AR', '0', 322, NULL),
(44, 'AUDIOIMPORT - Maria de Los Angeles Casco Fiduciaria', '30710356536', 'Fryda Schultz de Mantovani 1550', '0', 'audioimport@gmail.com', '0', 322, NULL),
(45, 'MINISTERIO DESARROLLO SOCIAL', '33678412649', 'ALTE BROWN 6998', '0', '-', '1', 322, NULL),
(47, 'CASA BONIS SRL', '30711970815', 'ITUZAINGO Y 25 DE MAYO', '0', 'maximopaz@casabonis.com.ar', '0', 226, NULL),
(48, 'CENCHA EVELYN YAMILA', '24360000644', 'SAN MARTIN 2035 DPTO 8', '0', 'CASAMAJA7@GMAIL.COM', '0', 322, NULL),
(49, 'LARREDAMENTO', '23044194074', 'SAN MARTIN 3334 PB', '0', '-', '0', 322, NULL),
(51, 'PARPAL', '30708739126', 'URQUIZA 3398', '0', '-', '0', 322, NULL),
(52, 'OTROS', '1', 'CALLE Y NRO', '0', 'sin dato', '1', 322, NULL),
(53, 'CASA ESPADAS SRL', '30708976411', 'SAN MARTIN 1467', '0', 'info@casaespadas.com', '0', 284, NULL),
(54, 'CONCEPTO MUEBLES DE MARTIN CONDE', '20285245576', 'SALVADOR DEL CARRIL 2420', '0', 'info@conceptomuebles.com', '0', 322, NULL),
(55, 'LOPEZ JUAN MANUEL', '23264600189', 'ITURRASPE 2880', '0', 'juanmalopez0018@gmail.com', '0', 322, NULL),
(56, 'YARDIN MAURO HECTOR', '20144024142', 'SAN MARTIN 2551', '0', '.', '0', 322, NULL),
(57, 'PERNA CARMELO GABRIEL', '20222806012', 'GRAL PAZ 5474', '0', 'admspecial@hotmail.es', '0', 322, NULL),
(58, 'AFFRANCHINO  MARIA CLAUDIA', '27208535027', 'SALVADOR CAPUTTO 3204', '0', '-', '0', 322, NULL),
(59, 'Excelcom SA', '30692381781', '25 de mayo 1736', '0', 'administracion@excelcom.com.ar', '0', 322, NULL),
(60, 'VEGA JULIETA VALERIA', '27368770561', 'FIEDRICH 983', '0', 'milagrosmonserrat17@gmail.com', '0', 386, NULL),
(61, 'DIGITAL SANTA FE / LEVI LEONARDO DANIEL', '20183516494', 'MARIANO COMAS 3483', '0', '-', '0', 322, NULL),
(62, 'Multitel - Carnevale Ricardo Daniel', '20143976433', 'Republica de Siria 3785', '0', 'info@multitel.com.ar', '0', 322, NULL),
(63, 'COOPERATIVA DE TRABAJO CHIRIMBOTE', '30715502468', 'LLERENA 2579', '0', 'fochoa@santafe.gov.ar', '0', 385, NULL),
(64, 'MAERO MIRIAM MIRTA', '27149756723', 'ALVAREZ THOMAS 1572', '0', 'NO TIENE', '0', 368, NULL),
(66, 'SUC DE DAVID PERMAN SRL', '33517783329', '25 DE MAYO 1502', '0', '-', '0', 322, NULL),
(67, 'TODO CORT SRL', '30711402175', 'CORRIENTES 920', '0', 'fochoa@santafe.gov.ar', '0', 284, NULL),
(68, 'IAPIP', '30674151426', 'URUGUAY 2631', '0', 'ventasiapipsantafe@santafe.gov.ar', '0', 322, NULL),
(69, 'KATODO SRL', '30707868402', 'SANTIAGO DE CHILE 1868', '0', 'SIN DATO', '0', 322, NULL),
(70, 'Proxy solucicones informáticas S.H.', '30714290491', 'Psaje Martinez 2666 - Oficina 1', '0', 'hernan.claret@proxysantafe.com.ar', '0', 322, NULL),
(71, 'IDEUP SRL', '30714840866', 'SAN LUIS 3818', '0', 'contacto.ideup@gmail.com', '0', 284, NULL),
(72, 'Angel Javier Quiñones', '20312576423', 'Manuel Padilla 2435', '0', '-', '0', 322, NULL),
(73, 'Tecnofull-shop', '20325607662', 'Ituzaingo 1359', '0', 'compras@tecnofullshop.com', '0', 322, NULL),
(75, 'GAMBINI CRISTIAN DAMIAN', '20310660192', 'ESTANISLAO ZEBALLOS 897', '0', '-', '0', 322, NULL);

--
-- Disparadores `proveedor`
--
DELIMITER $$
CREATE TRIGGER `proveedor_delete` BEFORE DELETE ON `proveedor` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'proveedor',
								campo = 'nombre',
								registro_id = OLD.id_proveedor,
								val_old = OLD.nombre,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'proveedor',
								campo = 'cuil',
								registro_id = OLD.id_proveedor,
								val_old = OLD.cuil,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'proveedor',
								campo = 'direccion',
								registro_id = OLD.id_proveedor,
								val_old = OLD.direccion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'proveedor',
								campo = 'telefono',
								registro_id = OLD.id_proveedor,
								val_old = OLD.telefono,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'proveedor',
								campo = 'email',
								registro_id = OLD.id_proveedor,
								val_old = OLD.email,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'proveedor',
								campo = 'organismo_publico',
								registro_id = OLD.id_proveedor,
								val_old = OLD.organismo_publico,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'proveedor',
								campo = 'localidad_id',
								registro_id = OLD.id_proveedor,
								val_old = OLD.localidad_id,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'proveedor',
								campo = 'fecha_baja',
								registro_id = OLD.id_proveedor,
								val_old = OLD.fecha_baja,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `proveedor_insert` AFTER INSERT ON `proveedor` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'proveedor',
								campo = 'nombre',
								registro_id = NEW.id_proveedor,
								val_old = NULL,
								val_new = NEW.nombre,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'proveedor',
								campo = 'cuil',
								registro_id = NEW.id_proveedor,
								val_old = NULL,
								val_new = NEW.cuil,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'proveedor',
								campo = 'direccion',
								registro_id = NEW.id_proveedor,
								val_old = NULL,
								val_new = NEW.direccion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'proveedor',
								campo = 'telefono',
								registro_id = NEW.id_proveedor,
								val_old = NULL,
								val_new = NEW.telefono,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'proveedor',
								campo = 'email',
								registro_id = NEW.id_proveedor,
								val_old = NULL,
								val_new = NEW.email,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'proveedor',
								campo = 'organismo_publico',
								registro_id = NEW.id_proveedor,
								val_old = NULL,
								val_new = NEW.organismo_publico,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'proveedor',
								campo = 'localidad_id',
								registro_id = NEW.id_proveedor,
								val_old = NULL,
								val_new = NEW.localidad_id,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'proveedor',
								campo = 'fecha_baja',
								registro_id = NEW.id_proveedor,
								val_old = NULL,
								val_new = NEW.fecha_baja,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `proveedor_update` BEFORE UPDATE ON `proveedor` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.nombre <=> NEW.nombre) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'proveedor',
										campo = 'nombre',
										registro_id = NEW.id_proveedor,
										val_old = OLD.nombre,
										val_new = NEW.nombre,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.cuil <=> NEW.cuil) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'proveedor',
										campo = 'cuil',
										registro_id = NEW.id_proveedor,
										val_old = OLD.cuil,
										val_new = NEW.cuil,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.direccion <=> NEW.direccion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'proveedor',
										campo = 'direccion',
										registro_id = NEW.id_proveedor,
										val_old = OLD.direccion,
										val_new = NEW.direccion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.telefono <=> NEW.telefono) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'proveedor',
										campo = 'telefono',
										registro_id = NEW.id_proveedor,
										val_old = OLD.telefono,
										val_new = NEW.telefono,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.email <=> NEW.email) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'proveedor',
										campo = 'email',
										registro_id = NEW.id_proveedor,
										val_old = OLD.email,
										val_new = NEW.email,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.organismo_publico <=> NEW.organismo_publico) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'proveedor',
										campo = 'organismo_publico',
										registro_id = NEW.id_proveedor,
										val_old = OLD.organismo_publico,
										val_new = NEW.organismo_publico,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.localidad_id <=> NEW.localidad_id) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'proveedor',
										campo = 'localidad_id',
										registro_id = NEW.id_proveedor,
										val_old = OLD.localidad_id,
										val_new = NEW.localidad_id,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_baja <=> NEW.fecha_baja) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'proveedor',
										campo = 'fecha_baja',
										registro_id = NEW.id_proveedor,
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
-- Indices de la tabla `proveedor`
--
ALTER TABLE `proveedor`
  ADD PRIMARY KEY (`id_proveedor`),
  ADD KEY `fk_proveedor_localidad1_idx` (`localidad_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `proveedor`
--
ALTER TABLE `proveedor`
  MODIFY `id_proveedor` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=76;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `proveedor`
--
ALTER TABLE `proveedor`
  ADD CONSTRAINT `fk_proveedor_localidad1` FOREIGN KEY (`localidad_id`) REFERENCES `localidad` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
