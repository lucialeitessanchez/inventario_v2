-- phpMyAdmin SQL Dump
-- version 4.9.5deb2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 21-06-2023 a las 09:13:53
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
-- Estructura de tabla para la tabla `responsable`
--

CREATE TABLE `responsable` (
  `id_responsable` int NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `dni` int DEFAULT NULL,
  `funcionario` tinyint DEFAULT NULL,
  `cargo` varchar(255) DEFAULT NULL,
  `oficina_id_oficina` int NOT NULL,
  `fecha_baja` datetime DEFAULT NULL,
  `area_id_area` int DEFAULT NULL,
  `user_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `responsable`
--

INSERT INTO `responsable` (`id_responsable`, `nombre`, `dni`, `funcionario`, `cargo`, `oficina_id_oficina`, `fecha_baja`, `area_id_area`, `user_id`) VALUES
(1, 'López Sandra', 18264918, 0, 'Municipios y comunas', 99, NULL, 15, NULL),
(2, 'Lentini Leonardo ', 24411066, 0, 'Informatica', 19, NULL, 3, NULL),
(3, 'Tarre Carolina', 26120724, 0, 'Directora Despacho', 14, NULL, 15, NULL),
(4, 'Robledo Alejandra', 28241492, 0, 'Redacción Despacho', 42, NULL, 15, NULL),
(5, 'Rodriguez Magalí ', 28939733, 0, 'Jurídica', 12, NULL, 15, NULL),
(6, 'Delvo Marcela', 31879117, 1, 'Secretaria Privada', 44, NULL, 4, NULL),
(7, 'Urgorri Miriam', 16550295, 0, 'Genérico', 99, NULL, 15, NULL),
(8, 'Cardozo Florencia ', 321654123, 0, '', 99, NULL, 15, NULL),
(9, 'Beck Liliana', 43231456, 0, 'Asistente social', 99, NULL, 15, NULL),
(10, 'De la Mata Esteban', 26289625, 0, 'Mesa de entradas', 40, NULL, 15, NULL),
(11, 'Alvarez Tania ', 36888292, 1, 'Legal y técnica', 11, NULL, 15, NULL),
(12, 'Marinaro Florencia', 1, 1, 'Ministra de Igualdad, Género y Diversidad', 46, NULL, 1, NULL),
(13, 'Lucas Maurice', 98765321, 1, '', 99, NULL, 15, NULL),
(14, 'Ramirez Camila ', 30961899, 0, '', 99, NULL, 15, NULL),
(15, 'Salas Maria Florencia ', 30961899, 0, 'Becaria', 99, NULL, 15, NULL),
(16, 'Boiko Maximiliano', 28148053, 0, 'Movilidad', 37, NULL, 15, NULL),
(17, 'Muiños Emanuel', 28736157, 0, 'Jefe Movilidad', 37, NULL, 15, NULL),
(18, 'Lovaisa Jimena', 30812238, 0, 'DGA tesorería, habilitación y manejo de fondos', 5, NULL, 3, 21),
(19, 'Gutierrez Marisol', 29113649, 0, 'DGA Habilitación', 6, NULL, 15, NULL),
(20, 'Palud Gabriel', 29233736, 0, 'DGA Habilitación', 6, NULL, 15, NULL),
(21, 'Zen Mariela', 28764096, 0, 'DGA Contable, presupuestos y revisiva', 1, NULL, 3, NULL),
(22, 'Potente Alejandra ', 28102660, 0, 'Personal y Sueldos', 3, NULL, 15, NULL),
(23, 'Blason Jesús', 30961899, 0, 'DGA Habilitacion', 6, NULL, 15, NULL),
(24, 'Arena Celia ', 37445758, 0, 'Secretaria de Estado', 99, '2022-08-24 09:02:22', 15, NULL),
(25, 'Ortiz Nancy', 17181275, 0, 'DGA Directora', 47, NULL, 15, NULL),
(26, 'Borgogno Luciano', 25803714, 0, 'DGA Subdirector', 99, NULL, 15, NULL),
(27, 'Leopold Daniela', 29520351, 0, 'DGA Personal', 3, NULL, 15, NULL),
(28, 'Trabuchi Melisa ', 0, 1, 'SECRETARIA DE PLANIFICACIÓN Y COORDINACION ADMINISTRATIVA, LEGAL Y TÉCNICA', 11, NULL, 1, NULL),
(29, 'Nardi Sandra ', 20180700, 0, 'Recepción', 10, NULL, 15, NULL),
(30, 'Soria Dora ', 22627227, 0, 'Recepción', 10, NULL, 15, NULL),
(31, 'Martinez Kerz Ignacio ', 1234325, 1, 'Desarollo Social', 99, NULL, 15, NULL),
(32, 'Monserrat Milagros ', 37260827, 0, 'ATR Juventudes', 30, NULL, 15, NULL),
(33, 'Diaz Daiana', 1, 1, 'Subsecretaria de planificación estratégica de contenidos', 29, NULL, 11, NULL),
(34, 'Campello Ángel', 1, 0, 'Informatica', 45, NULL, 15, NULL),
(35, 'Grossi Ornella', 34934823, 1, 'Subsecretaria de Políticas contra la violencia por razones de género', 22, NULL, 9, NULL),
(36, 'Battilana Lorena', 34934821, 1, 'Subsecretaria de Relaciones Instucionales', 99, NULL, 15, NULL),
(37, 'Zalazar Soledad', 1, 1, 'Subsecretaría de Fortalecimiento territorial en igualdad, género y diversidad', 21, NULL, 10, NULL),
(38, 'Melnik Cristina ', 27413434, 0, 'Politicas de igualdad y Diversidad - Casa LGTBI', 36, NULL, 15, NULL),
(39, 'Tacari Nerea', 1, 1, 'Subsecretaria de Políticas de Igualdad y Diversidad', 24, NULL, 6, NULL),
(40, 'Fusco Sabrina ', 35468690, 0, 'Domo Micaela', 99, NULL, 15, NULL),
(41, 'Barbara Yelpo', 26607377, 0, 'Casa de Amparo', 23, NULL, 15, NULL),
(42, 'Rodriguez Sol Marina', 33424684, 1, 'Directorade capacitación en género y diversidad', 28, NULL, 13, NULL),
(43, 'Espinosa Mariano', 35137908, 1, 'Director de Promoción de derechos para la igualdad', 25, NULL, 12, NULL),
(44, 'Mezio Laura ', 28764793, 0, 'Directora Casa Aparo', 23, NULL, 15, NULL),
(45, 'Arselli Nicolás', 30501881, 1, 'Secretaria Privada', 44, NULL, 4, NULL),
(46, 'Ramello Agustín', 37396350, 0, 'Informática', 19, NULL, 15, NULL),
(47, 'Silvetti Gustavo', 27148391, 0, 'Informática', 19, NULL, 15, NULL),
(48, 'Holub Germán', 38723216, 0, 'Informática', 18, NULL, 15, NULL),
(49, 'Fucksmann Hugo', 35092092, 0, 'Informática', 18, NULL, 15, NULL),
(50, 'Leites Sánchez Lucía', 37445758, 0, 'Informática', 19, NULL, 15, 3),
(51, 'García Lurdes', 95874519, 0, 'Mesa de Entradas - Despacho', 38, NULL, 15, NULL),
(52, 'Marraiso Nelvis', 25157494, 0, 'Notificación - Despacho', 39, NULL, 15, NULL),
(53, 'Perotti Josefina', 36191667, 0, 'Jurídica', 12, NULL, 15, NULL),
(54, 'Mernes Celeste', 42561380, 0, 'Becaria', 99, NULL, 15, NULL),
(55, 'Rolón Agustina', 39128074, 0, 'Secretaría privada', 44, NULL, 15, NULL),
(56, 'Caviglioli María Rosa', 14397621, 0, 'Recepción', 10, NULL, 15, NULL),
(57, 'Vergara Gustavo', 28731210, 0, 'Mantenimiento', 41, NULL, 15, NULL),
(58, 'Costa Victoria', 35548333, 0, 'DGA tesorería, habilitación y manejo de fondos	\r\n', 5, NULL, 15, NULL),
(59, 'Ramos Mariana', 30945311, 1, 'DGA Contable, presupuestos y revisiva', 1, NULL, 3, NULL),
(60, 'Gastaldi Paula', 39631097, 0, 'DGA Habilitación', 6, NULL, 15, NULL),
(61, 'Bode Gustavo', 16850122, 1, 'Secretario de Planificación y coordinación administrativa legal y técnica', 11, NULL, 3, NULL),
(62, 'Mantaras Victoria', 1, 1, 'Secretaria de Mujeres, Género y Diversidad', 20, NULL, 2, NULL),
(63, 'Fabbri Luciano', 1, 1, 'Secretario de Formación y capacitación para la igualdad', 27, NULL, 7, NULL),
(64, 'Bellini María Eva', 1, 1, 'Subsecretaria de Planificación evaluación y cooperación estratégica de políticas de igualdad', 13, NULL, 8, NULL),
(65, 'Gil Marina', 1, 1, 'Subsecretaria Legal y Técnica y Gestión de la información', 12, NULL, 5, NULL),
(66, 'Depósito Informático', 0, 0, '----------', 99, NULL, 15, NULL),
(67, 'Didier María Soledad', 3, 1, 'Responsable salta', 99, NULL, 1, NULL),
(68, 'Barissini María Virginia', 31700793, 0, 'Guardia violencia', 22, NULL, 15, NULL),
(69, 'Gonzalez Carina', 33568517, 0, 'Administrativa salta', 99, NULL, 15, NULL),
(70, 'Sealengue María Elisa', 31272633, 0, 'Guardia violencia', 22, NULL, 15, NULL),
(71, 'Juan Pablo casita', 2, 0, 'casita', 36, NULL, 15, NULL),
(72, 'Escudero Patricia', 16880125, 0, 'Equipo fortalecimiento', 99, NULL, 15, NULL),
(73, 'Diego Gionblanco', 35650483, 0, 'becario', 99, NULL, 15, NULL),
(74, 'Sobrado Natalia', 21887284, 0, 'casita', 36, NULL, 15, NULL),
(75, 'Grosso Alejandra', 20403053, 0, 'Asistente social', 99, NULL, 15, NULL),
(76, 'Boiko Marcela', 16813242, 0, 'Asistente social', 99, NULL, 15, NULL),
(77, 'Fusi Alicia', 27793694, 0, 'amparo', 23, NULL, 15, NULL),
(78, 'Gustavino mariangeles', 4, 0, 'amparo', 23, NULL, 15, NULL),
(79, 'Quinteros Magalí', 26985644, 0, '-', 99, NULL, 15, NULL),
(80, 'Faccioli Melisa', 33212568, 0, 'Equipo de Sol Rodriguez', 99, NULL, 15, NULL),
(81, 'Ahumada Gabriela ', NULL, 0, NULL, 25, NULL, 12, NULL),
(82, 'Moscatelli Julia ', 30379903, 0, 'Secretaria de Formacion y capacitacion para la igualdad - Equipo de Promoción de Derechos', 0, NULL, 15, 9),
(83, 'Teglia Paulina ', 36189711, 0, 'Secretaria de Formacion y capacitacion para la igualdad - Equipo de Promoción de Derechos', 0, NULL, 15, 9),
(84, 'Jungues Laura', NULL, 0, NULL, 25, NULL, 12, NULL),
(85, 'Gonzalez Nadia', NULL, NULL, NULL, 20, NULL, NULL, NULL),
(86, 'Ferrero Antonela ', 30916755, 0, 'Secretaría de Formación y Capacitación para la Igualdad - Equipo de Promoción de Derechos', 0, NULL, 15, 9),
(87, 'Arteaga Victoria ', 31115566, 0, 'Secretaría de Formación y Capacitación para la Igualdad - Equipo de Promoción de Derechos', 0, NULL, 15, 9),
(88, 'Emanuele Patricia ', 28727296, 0, 'Secretaría de Formación y Capacitación para la Igualdad - Equipo de Promoción de Derechos', 0, NULL, 15, 9),
(89, 'Panziera Andy ', 5, 0, 'Secretaría de Formación y Capacitación para la Igualdad - Equipo de Promoción de Derechos', 0, NULL, 15, 9),
(90, 'Taborda Jesus ', 36000519, 0, 'Becario', 0, NULL, 15, 9),
(91, 'Maria Delia Leiva', 22901617, 0, 'Sec. Privada', 0, NULL, 15, 9),
(92, 'Verrengia Maria Victoria', 37446629, 0, 'Diseñadora Gráfica', 0, NULL, 15, 9),
(93, 'Marcolini Aldana Celina', 35448312, 0, 'Equipo de comunicación', 0, NULL, 15, 9),
(94, 'GRASS LUCIA', 30554534, 0, 'Dccion Pcial capacitación en género y diversidad', 0, NULL, 15, 9),
(95, 'TAVELLA AGOSTINA', 33038956, 0, 'Dccion Pcial capacitación en género y diversidad', 0, NULL, 15, 9),
(96, 'BUSTOS BARONI MILAGROS', 25519893, 0, 'Dccion Pcial capacitación en género y diversidad', 0, NULL, 15, 9),
(97, 'Ghiselli Fernanda ', 24631722, 1, 'Directora Provincial del Sistema de Protección Integral contra las Violencias Sur', 0, NULL, 15, 9),
(98, 'DALLASTA LUCIANA', 27245155, 1, 'DIRECTORA', 22, NULL, 9, NULL),
(99, 'Haller María Belén', 38769924, 0, 'Capacitadora en género', 0, NULL, 15, 9),
(100, 'BARONI FRANCO', 37333647, 0, 'SIN DATO', 0, NULL, 15, 9),
(101, 'CALAMANTE LEANDRO', 29848888, 0, 'SIN DATO', 0, NULL, 15, 9),
(102, 'Vazquez Veronica ', 25157100, 0, 'Informatica', 0, NULL, 15, 9),
(103, 'Oro Alejandra Paola ', 23640624, 0, 'Observatorio de Violencias y Desigualdades', 0, NULL, 15, 9),
(104, 'Lazzarotto Diana', 28882117, 0, 'Casa de Amparo', 0, NULL, 15, 9),
(105, 'Rucci Daniela', 29848995, 0, 'Casa de Amparo', 0, NULL, 15, 9),
(106, 'Tarragona Daniela', 20319320, 0, 'Casa de Amparo', 0, NULL, 15, 9),
(107, 'Legeniuk Marina', 23394420, 0, 'Casa de Amparo', 0, NULL, 15, 9),
(108, 'Vargas Carolina', 24050314, 0, 'Casa de Amparo', 0, NULL, 15, 9),
(109, 'Duffek Carina', 21718683, 0, 'Casa de Amparo', 0, NULL, 15, 9),
(110, 'Chamorro Graciela', 18069759, 0, 'Casa de Amparo', 0, NULL, 15, 9),
(111, 'Monzón Vanesa', 34563555, 0, 'Casa de Amparo', 0, NULL, 15, 9),
(112, 'Lopez Sofía', 31516038, 0, 'Casa de Amparo', 0, NULL, 15, 9),
(113, 'Monteleone Eliana', 29848717, 0, 'Casa de Amparo', 0, NULL, 15, 9),
(114, 'Zuviria Marcela', 23825181, 0, 'Casa de Amparo', 0, NULL, 15, 9),
(115, 'Belotti Soledad', 23160793, 1, 'Secretaria de planificación y coordinación administrativa legal y técnica', 0, NULL, 15, 9),
(116, 'Andres Ronsin Carina ', 21722789, 0, '--', 0, NULL, 15, 9),
(117, 'Alessiato Antonela ', 31566713, 1, 'Subsecretaria de Políticas contra la violencia por cuestiones de género', 0, NULL, 15, 9),
(118, 'Scalenghe María Elisa', 31272633, NULL, NULL, 100, NULL, NULL, NULL);

--
-- Disparadores `responsable`
--
DELIMITER $$
CREATE TRIGGER `responsable_delete` BEFORE DELETE ON `responsable` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'responsable',
								campo = 'nombre',
								registro_id = OLD.id_responsable,
								val_old = OLD.nombre,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'responsable',
								campo = 'dni',
								registro_id = OLD.id_responsable,
								val_old = OLD.dni,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'responsable',
								campo = 'funcionario',
								registro_id = OLD.id_responsable,
								val_old = OLD.funcionario,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'responsable',
								campo = 'cargo',
								registro_id = OLD.id_responsable,
								val_old = OLD.cargo,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'responsable',
								campo = 'oficina_id_oficina',
								registro_id = OLD.id_responsable,
								val_old = OLD.oficina_id_oficina,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'responsable',
								campo = 'fecha_baja',
								registro_id = OLD.id_responsable,
								val_old = OLD.fecha_baja,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'responsable',
								campo = 'area_id_area',
								registro_id = OLD.id_responsable,
								val_old = OLD.area_id_area,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `responsable_insert` AFTER INSERT ON `responsable` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'responsable',
								campo = 'nombre',
								registro_id = NEW.id_responsable,
								val_old = NULL,
								val_new = NEW.nombre,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'responsable',
								campo = 'dni',
								registro_id = NEW.id_responsable,
								val_old = NULL,
								val_new = NEW.dni,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'responsable',
								campo = 'funcionario',
								registro_id = NEW.id_responsable,
								val_old = NULL,
								val_new = NEW.funcionario,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'responsable',
								campo = 'cargo',
								registro_id = NEW.id_responsable,
								val_old = NULL,
								val_new = NEW.cargo,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'responsable',
								campo = 'oficina_id_oficina',
								registro_id = NEW.id_responsable,
								val_old = NULL,
								val_new = NEW.oficina_id_oficina,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'responsable',
								campo = 'fecha_baja',
								registro_id = NEW.id_responsable,
								val_old = NULL,
								val_new = NEW.fecha_baja,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'responsable',
								campo = 'area_id_area',
								registro_id = NEW.id_responsable,
								val_old = NULL,
								val_new = NEW.area_id_area,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `responsable_update` BEFORE UPDATE ON `responsable` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.nombre <=> NEW.nombre) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'responsable',
										campo = 'nombre',
										registro_id = NEW.id_responsable,
										val_old = OLD.nombre,
										val_new = NEW.nombre,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.dni <=> NEW.dni) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'responsable',
										campo = 'dni',
										registro_id = NEW.id_responsable,
										val_old = OLD.dni,
										val_new = NEW.dni,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.funcionario <=> NEW.funcionario) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'responsable',
										campo = 'funcionario',
										registro_id = NEW.id_responsable,
										val_old = OLD.funcionario,
										val_new = NEW.funcionario,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.cargo <=> NEW.cargo) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'responsable',
										campo = 'cargo',
										registro_id = NEW.id_responsable,
										val_old = OLD.cargo,
										val_new = NEW.cargo,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.oficina_id_oficina <=> NEW.oficina_id_oficina) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'responsable',
										campo = 'oficina_id_oficina',
										registro_id = NEW.id_responsable,
										val_old = OLD.oficina_id_oficina,
										val_new = NEW.oficina_id_oficina,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_baja <=> NEW.fecha_baja) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'responsable',
										campo = 'fecha_baja',
										registro_id = NEW.id_responsable,
										val_old = OLD.fecha_baja,
										val_new = NEW.fecha_baja,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.area_id_area <=> NEW.area_id_area) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'responsable',
										campo = 'area_id_area',
										registro_id = NEW.id_responsable,
										val_old = OLD.area_id_area,
										val_new = NEW.area_id_area,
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
-- Indices de la tabla `responsable`
--
ALTER TABLE `responsable`
  ADD PRIMARY KEY (`id_responsable`),
  ADD KEY `fk_responsable_oficina1_idx` (`oficina_id_oficina`),
  ADD KEY `fk_responsable_area1_idx` (`area_id_area`),
  ADD KEY `fk_responsable_user1_idx` (`user_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `responsable`
--
ALTER TABLE `responsable`
  MODIFY `id_responsable` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=119;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
