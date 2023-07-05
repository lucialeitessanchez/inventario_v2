-- phpMyAdmin SQL Dump
-- version 4.9.5deb2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 12-06-2023 a las 12:37:11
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
-- Estructura de tabla para la tabla `rama`
--

CREATE TABLE `rama` (
  `id_rama` int NOT NULL,
  `rama` varchar(255) DEFAULT NULL,
  `unidad_medida` varchar(45) NOT NULL,
  `sub_clasificacion` enum('Insumo informatico','Consumible') DEFAULT NULL,
  `tipo_id_tipo` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `rama`
--

INSERT INTO `rama` (`id_rama`, `rama`, `unidad_medida`, `sub_clasificacion`, `tipo_id_tipo`) VALUES
(1, 'IP-Inalámbrico', 'sd', NULL, 4),
(2, 'IP-Fijo', 'sd', NULL, 4),
(3, 'Línea-comun', 'sd', NULL, 4),
(4, 'Camara-web', 'sd', NULL, 5),
(5, 'Sin transformador', 'sd', NULL, 6),
(6, 'All in one', 'sd', NULL, 7),
(7, 'Notebook', 'sd', NULL, 7),
(8, 'de escritorio', 'sd', NULL, 7),
(9, 'vincha con micrófono + adaptador', 'sd', NULL, 11),
(10, 'Token', 'sd', NULL, 12),
(11, 'Proyector', 'sd', NULL, 12),
(12, 'Tablet', 'sd', NULL, 7),
(13, 'Licencia', 'sd', NULL, 12),
(14, 'Modem 4G con USB', 'sd', NULL, 12),
(15, 'Con transformador', 'sd', NULL, 6),
(16, 'Router', 'sd', NULL, 12),
(17, 'USB', 'sd', NULL, 9),
(18, 'Cable', 'sd', NULL, 12),
(19, 'Libro', 'sd', NULL, 13),
(20, 'Aire Acondicionado', 'sd', NULL, 14),
(21, 'SWITCH', 'sd', NULL, 12),
(22, 'vincha con micrófono USB', 'sd', NULL, 11),
(23, 'Escritorio', 'sd', NULL, 1),
(24, 'Silla fija', 'sd', NULL, 1),
(25, 'Silla giratoria', 'sd', NULL, 1),
(26, 'Abrochadora de papeles', 'sd', NULL, 13),
(27, 'Perforadora', 'sd', NULL, 13),
(28, 'Armario', 'sd', NULL, 1),
(29, 'Estanteria', 'sd', NULL, 1),
(30, 'Perchero', 'sd', NULL, 1),
(31, 'Parlante usb', 'sd', NULL, 2),
(32, 'Televisor smart', 'sd', NULL, 14),
(33, 'Impresora', 'sd', NULL, 12),
(34, 'Ventilador de techo', 'sd', NULL, 14),
(35, 'Ventilador de pie', 'sd', NULL, 14),
(36, 'Cortinas verticales', 'sd', NULL, 3),
(37, 'Cortinas roller', 'sd', NULL, 3),
(38, 'Carrito plegable', 'sd', NULL, 3),
(39, 'Estabilizador 3 ejes - de celular', 'sd', NULL, 12),
(40, 'mesa ratona', 'sd', NULL, 1),
(41, 'Luz de emergencia', 'sd', NULL, 14),
(42, 'Parlante bluetooth con cargador', 'sd', NULL, 2),
(43, 'ALARMA', 'sd', NULL, 14),
(44, 'Calefactor/caloventor', 'sd', NULL, 14),
(45, 'Mantel/Camino', 'sd', NULL, 3),
(46, 'Heladera/Frigobar', 'sd', NULL, 14),
(47, 'Gato hidraulico', 'sd', NULL, 15),
(48, 'Gato mecanico', 'sd', NULL, 15),
(49, 'Bandera de ceremonia con asta y pedestal', 'sd', NULL, 3),
(50, 'Pizarron', 'sd', NULL, 13),
(51, 'Mesa de reunion/trabajo', 'sd', NULL, 1),
(52, 'Microfono inalambrico doble con receptor', 'sd', NULL, 2),
(53, 'Cocina', 'sd', NULL, 16),
(54, 'Cocina Industrial', 'sd', NULL, 16),
(55, 'Pava electrica', 'sd', NULL, 16),
(56, 'Microondas', 'sd', NULL, 16),
(57, 'reflector LED', 'sd', NULL, 19);

--
-- Disparadores `rama`
--
DELIMITER $$
CREATE TRIGGER `rama_delete` BEFORE DELETE ON `rama` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'rama',
								campo = 'rama',
								registro_id = OLD.id_rama,
								val_old = OLD.rama,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'rama',
								campo = 'unidad_medida',
								registro_id = OLD.id_rama,
								val_old = OLD.unidad_medida,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'rama',
								campo = 'sub_clasificacion',
								registro_id = OLD.id_rama,
								val_old = OLD.sub_clasificacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'rama',
								campo = 'tipo_id_tipo',
								registro_id = OLD.id_rama,
								val_old = OLD.tipo_id_tipo,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `rama_insert` AFTER INSERT ON `rama` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'rama',
								campo = 'rama',
								registro_id = NEW.id_rama,
								val_old = NULL,
								val_new = NEW.rama,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'rama',
								campo = 'unidad_medida',
								registro_id = NEW.id_rama,
								val_old = NULL,
								val_new = NEW.unidad_medida,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'rama',
								campo = 'sub_clasificacion',
								registro_id = NEW.id_rama,
								val_old = NULL,
								val_new = NEW.sub_clasificacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'rama',
								campo = 'tipo_id_tipo',
								registro_id = NEW.id_rama,
								val_old = NULL,
								val_new = NEW.tipo_id_tipo,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `rama_update` BEFORE UPDATE ON `rama` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.rama <=> NEW.rama) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'rama',
										campo = 'rama',
										registro_id = NEW.id_rama,
										val_old = OLD.rama,
										val_new = NEW.rama,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.unidad_medida <=> NEW.unidad_medida) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'rama',
										campo = 'unidad_medida',
										registro_id = NEW.id_rama,
										val_old = OLD.unidad_medida,
										val_new = NEW.unidad_medida,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.sub_clasificacion <=> NEW.sub_clasificacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'rama',
										campo = 'sub_clasificacion',
										registro_id = NEW.id_rama,
										val_old = OLD.sub_clasificacion,
										val_new = NEW.sub_clasificacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.tipo_id_tipo <=> NEW.tipo_id_tipo) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'rama',
										campo = 'tipo_id_tipo',
										registro_id = NEW.id_rama,
										val_old = OLD.tipo_id_tipo,
										val_new = NEW.tipo_id_tipo,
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
-- Indices de la tabla `rama`
--
ALTER TABLE `rama`
  ADD PRIMARY KEY (`id_rama`),
  ADD KEY `fk_rama_tipo1_idx` (`tipo_id_tipo`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `rama`
--
ALTER TABLE `rama`
  MODIFY `id_rama` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=58;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `rama`
--
ALTER TABLE `rama`
  ADD CONSTRAINT `fk_rama_tipo1` FOREIGN KEY (`tipo_id_tipo`) REFERENCES `tipo` (`id_tipo`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
