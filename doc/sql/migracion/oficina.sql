-- phpMyAdmin SQL Dump
-- version 4.9.5deb2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 12-06-2023 a las 12:33:40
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
-- Estructura de tabla para la tabla `oficina`
--

CREATE TABLE `oficina` (
  `id_oficina` int NOT NULL,
  `nombre_oficina` varchar(255) NOT NULL,
  `ubicacion_id_ubicacion` int NOT NULL,
  `area_id_area` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `oficina`
--

INSERT INTO `oficina` (`id_oficina`, `nombre_oficina`, `ubicacion_id_ubicacion`, `area_id_area`) VALUES
(1, 'DGA - Dpto Presupuesto Contable', 8, 3),
(2, 'DGA - Revisiva', 8, 3),
(3, 'DGA - Dto Personal y Sueldos', 8, 3),
(4, 'DGA - Dto Personal y Sueldos - Informes y Legajos', 8, 3),
(5, 'DGA - Dto Tesoreria, Habilitación y Mov. de Fondos', 8, 3),
(6, 'DGA - Dto Tesoreria, Habilitación y Mov. de Fondos - Habilitación', 8, 3),
(7, 'DGA - Dto Tesoreria, Habilitación y Mov. de Fondos - Oficina de Compras', 8, 3),
(8, 'DGA - Archivo', 1, 3),
(9, 'Subsec. Legal y Técnica, Gestión de la información - Mesa de Entradas', 1, 5),
(10, 'Recepción', 1, 4),
(11, 'Secretaría de Planificación y Coord. Adm. Legal y Técnica', 1, 3),
(12, 'Subsec. Legal y Técnica y Gestión de la Información', 1, 5),
(13, 'Subsec. de Planificación, Evaluación y Coop. estratégica de Políticas de Igualdad', 1, 8),
(14, 'Dir. Gral. Asuntos Jurídicos y Despacho', 1, 5),
(15, 'Dir. Gral. Asuntos Jurídicos - Dictamen', 1, 5),
(17, 'Archivo Jurisdiccional', 1, 0),
(18, 'Sectorial Informática', 1, 3),
(19, 'Sectorial Informática - Anexo', 8, 3),
(20, 'Secretaría de Mujeres, Género y Diversidad', 1, 2),
(21, 'SubSec. de Fortalecimiento territorial en Igualdad, Género y Diversidad', 1, 10),
(22, 'SubSec de Políticas contra la Violencia por razones de Género', 1, 9),
(23, 'Casa de Amparo \'Gabriela Ulloa\'', 7, 2),
(24, 'SubSec. de Políticas de Igualdad y Género', 1, 6),
(25, 'Dir. Pcial. Promoción de Derechos para la Igualdad', 1, 12),
(27, 'Secretaría de Formación y Capacitación para la Igualdad', 1, 7),
(28, 'Dir. Pcial. Capacitación en Género y Diversidad', 1, 13),
(29, 'SubSec. de Planificación estratégica de contenidos', 1, 11),
(30, 'Agencia ATR Santa Fe - Juventudes', 1, 1),
(31, 'Delegación Rosario - Mesa de Entradas', 3, 0),
(32, 'DGA Rosario', 3, 0),
(33, 'DGA Rosario - Compras y Habilitación', 3, 0),
(34, 'DGA Rosario - Personal', 3, 0),
(35, 'DGA Reconquista - Mesa de Entradas', 4, 0),
(36, 'Casa LGTBIQ', 5, 12),
(37, 'Choferes', 1, 4),
(38, 'Subsec. Legal y Técnica y Gestión de la Información - Despacho', 1, 5),
(39, 'Subsec. Legal y Técnica y Gestión de la Información - Notificaciones', 1, 5),
(40, 'Subsec. Legal y Técnica y Gestión de la Información - Mesa de Entradas', 1, 5),
(41, 'Mantenimiento', 1, 4),
(42, 'Dir. Gral. Asuntos Jurídicos y Despacho – Redacción', 1, 5),
(43, 'Subsec. Legal y Técnica, Gestión de la información – Mesa de Entradas – Despacho', 1, 5),
(44, 'Secretaría Privada', 1, 1),
(45, 'Sectorial Informática - Rosario', 3, 3),
(46, 'MGIyD', 1, 1),
(99, 'SIN DATO', 1, 0),
(100, 'DIREC. PROV. SISTEMA DE PROTECCION CONTRA LAS VIOENCIAS - CENTRO NORTE', 2, 9);

--
-- Disparadores `oficina`
--
DELIMITER $$
CREATE TRIGGER `oficina_delete` BEFORE DELETE ON `oficina` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'oficina',
								campo = 'nombre_oficina',
								registro_id = OLD.id_oficina,
								val_old = OLD.nombre_oficina,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'oficina',
								campo = 'ubicacion_id_ubicacion',
								registro_id = OLD.id_oficina,
								val_old = OLD.ubicacion_id_ubicacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'oficina',
								campo = 'area_id_area',
								registro_id = OLD.id_oficina,
								val_old = OLD.area_id_area,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `oficina_insert` AFTER INSERT ON `oficina` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'oficina',
								campo = 'nombre_oficina',
								registro_id = NEW.id_oficina,
								val_old = NULL,
								val_new = NEW.nombre_oficina,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'oficina',
								campo = 'ubicacion_id_ubicacion',
								registro_id = NEW.id_oficina,
								val_old = NULL,
								val_new = NEW.ubicacion_id_ubicacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'oficina',
								campo = 'area_id_area',
								registro_id = NEW.id_oficina,
								val_old = NULL,
								val_new = NEW.area_id_area,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `oficina_update` BEFORE UPDATE ON `oficina` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.nombre_oficina <=> NEW.nombre_oficina) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'oficina',
										campo = 'nombre_oficina',
										registro_id = NEW.id_oficina,
										val_old = OLD.nombre_oficina,
										val_new = NEW.nombre_oficina,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.ubicacion_id_ubicacion <=> NEW.ubicacion_id_ubicacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'oficina',
										campo = 'ubicacion_id_ubicacion',
										registro_id = NEW.id_oficina,
										val_old = OLD.ubicacion_id_ubicacion,
										val_new = NEW.ubicacion_id_ubicacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.area_id_area <=> NEW.area_id_area) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'oficina',
										campo = 'area_id_area',
										registro_id = NEW.id_oficina,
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
-- Indices de la tabla `oficina`
--
ALTER TABLE `oficina`
  ADD PRIMARY KEY (`id_oficina`),
  ADD KEY `fk_oficina_ubicacion1_idx` (`ubicacion_id_ubicacion`),
  ADD KEY `fk_oficina_area1_idx` (`area_id_area`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `oficina`
--
ALTER TABLE `oficina`
  MODIFY `id_oficina` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `oficina`
--
ALTER TABLE `oficina`
  ADD CONSTRAINT `fk_oficina_area1` FOREIGN KEY (`area_id_area`) REFERENCES `area` (`id_area`),
  ADD CONSTRAINT `fk_oficina_ubicacion1` FOREIGN KEY (`ubicacion_id_ubicacion`) REFERENCES `ubicacion` (`id_ubicacion`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
