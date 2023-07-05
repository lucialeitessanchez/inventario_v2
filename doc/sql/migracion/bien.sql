-- phpMyAdmin SQL Dump
-- version 4.9.5deb2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 12-06-2023 a las 12:01:47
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
-- Estructura de tabla para la tabla `bien`
--

CREATE TABLE `bien` (
  `id_bien` int NOT NULL,
  `fecha_adquisicion` date NOT NULL,
  `codigo` varchar(45) NOT NULL COMMENT 'codico unico generado por sistema',
  `nro_serie` varchar(45) DEFAULT NULL,
  `nro_sari` varchar(45) DEFAULT NULL,
  `nro_imei` varchar(45) DEFAULT NULL,
  `marca` varchar(100) DEFAULT NULL,
  `modelo` varchar(100) DEFAULT NULL,
  `estado` varchar(100) DEFAULT NULL COMMENT 'refiere a la condicion del bien de uso al momento de la adquisicion (Nuevo - Usado - Buen estado - Mal estado)\n',
  `color` varchar(45) DEFAULT NULL,
  `descripcion_observacion` varchar(255) DEFAULT NULL COMMENT 'alguna caracteristica mas del bien adquirido',
  `nro_licitacion` varchar(45) DEFAULT NULL,
  `expte_licitacion` varchar(45) DEFAULT NULL,
  `fecha_licitacion` date DEFAULT NULL,
  `nro_resolucion_comLicitacion` varchar(45) DEFAULT NULL,
  `nro_gestion_directa` varchar(45) DEFAULT NULL,
  `fecha_gestion_directa` date DEFAULT NULL,
  `expte_gestion_directa` varchar(45) DEFAULT NULL,
  `nro_resolucion_compDirecta` varchar(45) DEFAULT NULL,
  `iniciador` varchar(255) DEFAULT NULL,
  `observacion` varchar(255) DEFAULT NULL,
  `fecha_alta` datetime NOT NULL,
  `fecha_baja` datetime DEFAULT NULL COMMENT 'baja solo por error de carga',
  `cabecera_factura_id_cabecera_factura` int DEFAULT NULL,
  `rama_id_rama` int NOT NULL,
  `tipo_adquisicion_idtipo_adquisicion` int NOT NULL,
  `proveedor_id_proveedor` int NOT NULL,
  `ultimo_id_movimiento` int DEFAULT NULL,
  `cantidad` double DEFAULT NULL,
  `id_user` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Disparadores `bien`
--
DELIMITER $$
CREATE TRIGGER `bien_delete` BEFORE DELETE ON `bien` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'fecha_adquisicion',
								registro_id = OLD.id_bien,
								val_old = OLD.fecha_adquisicion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'codigo',
								registro_id = OLD.id_bien,
								val_old = OLD.codigo,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'nro_serie',
								registro_id = OLD.id_bien,
								val_old = OLD.nro_serie,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'nro_sari',
								registro_id = OLD.id_bien,
								val_old = OLD.nro_sari,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'nro_imei',
								registro_id = OLD.id_bien,
								val_old = OLD.nro_imei,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'marca',
								registro_id = OLD.id_bien,
								val_old = OLD.marca,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'modelo',
								registro_id = OLD.id_bien,
								val_old = OLD.modelo,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'estado',
								registro_id = OLD.id_bien,
								val_old = OLD.estado,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'color',
								registro_id = OLD.id_bien,
								val_old = OLD.color,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'descripcion_observacion',
								registro_id = OLD.id_bien,
								val_old = OLD.descripcion_observacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'nro_licitacion',
								registro_id = OLD.id_bien,
								val_old = OLD.nro_licitacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'expte_licitacion',
								registro_id = OLD.id_bien,
								val_old = OLD.expte_licitacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'fecha_licitacion',
								registro_id = OLD.id_bien,
								val_old = OLD.fecha_licitacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'nro_resolucion_comLicitacion',
								registro_id = OLD.id_bien,
								val_old = OLD.nro_resolucion_comLicitacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'nro_gestion_directa',
								registro_id = OLD.id_bien,
								val_old = OLD.nro_gestion_directa,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'fecha_gestion_directa',
								registro_id = OLD.id_bien,
								val_old = OLD.fecha_gestion_directa,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'expte_gestion_directa',
								registro_id = OLD.id_bien,
								val_old = OLD.expte_gestion_directa,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'nro_resolucion_compDirecta',
								registro_id = OLD.id_bien,
								val_old = OLD.nro_resolucion_compDirecta,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'iniciador',
								registro_id = OLD.id_bien,
								val_old = OLD.iniciador,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'observacion',
								registro_id = OLD.id_bien,
								val_old = OLD.observacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'fecha_alta',
								registro_id = OLD.id_bien,
								val_old = OLD.fecha_alta,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'fecha_baja',
								registro_id = OLD.id_bien,
								val_old = OLD.fecha_baja,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'cabecera_factura_id_cabecera_factura',
								registro_id = OLD.id_bien,
								val_old = OLD.cabecera_factura_id_cabecera_factura,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'rama_id_rama',
								registro_id = OLD.id_bien,
								val_old = OLD.rama_id_rama,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'tipo_adquisicion_idtipo_adquisicion',
								registro_id = OLD.id_bien,
								val_old = OLD.tipo_adquisicion_idtipo_adquisicion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'proveedor_id_proveedor',
								registro_id = OLD.id_bien,
								val_old = OLD.proveedor_id_proveedor,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'ultimo_id_movimiento',
								registro_id = OLD.id_bien,
								val_old = OLD.ultimo_id_movimiento,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'cantidad',
								registro_id = OLD.id_bien,
								val_old = OLD.cantidad,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'id_user',
								registro_id = OLD.id_bien,
								val_old = OLD.id_user,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `bien_insert` AFTER INSERT ON `bien` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'fecha_adquisicion',
								registro_id = NEW.id_bien,
								val_old = NULL,
								val_new = NEW.fecha_adquisicion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'codigo',
								registro_id = NEW.id_bien,
								val_old = NULL,
								val_new = NEW.codigo,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'nro_serie',
								registro_id = NEW.id_bien,
								val_old = NULL,
								val_new = NEW.nro_serie,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'nro_sari',
								registro_id = NEW.id_bien,
								val_old = NULL,
								val_new = NEW.nro_sari,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'nro_imei',
								registro_id = NEW.id_bien,
								val_old = NULL,
								val_new = NEW.nro_imei,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'marca',
								registro_id = NEW.id_bien,
								val_old = NULL,
								val_new = NEW.marca,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'modelo',
								registro_id = NEW.id_bien,
								val_old = NULL,
								val_new = NEW.modelo,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'estado',
								registro_id = NEW.id_bien,
								val_old = NULL,
								val_new = NEW.estado,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'color',
								registro_id = NEW.id_bien,
								val_old = NULL,
								val_new = NEW.color,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'descripcion_observacion',
								registro_id = NEW.id_bien,
								val_old = NULL,
								val_new = NEW.descripcion_observacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'nro_licitacion',
								registro_id = NEW.id_bien,
								val_old = NULL,
								val_new = NEW.nro_licitacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'expte_licitacion',
								registro_id = NEW.id_bien,
								val_old = NULL,
								val_new = NEW.expte_licitacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'fecha_licitacion',
								registro_id = NEW.id_bien,
								val_old = NULL,
								val_new = NEW.fecha_licitacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'nro_resolucion_comLicitacion',
								registro_id = NEW.id_bien,
								val_old = NULL,
								val_new = NEW.nro_resolucion_comLicitacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'nro_gestion_directa',
								registro_id = NEW.id_bien,
								val_old = NULL,
								val_new = NEW.nro_gestion_directa,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'fecha_gestion_directa',
								registro_id = NEW.id_bien,
								val_old = NULL,
								val_new = NEW.fecha_gestion_directa,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'expte_gestion_directa',
								registro_id = NEW.id_bien,
								val_old = NULL,
								val_new = NEW.expte_gestion_directa,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'nro_resolucion_compDirecta',
								registro_id = NEW.id_bien,
								val_old = NULL,
								val_new = NEW.nro_resolucion_compDirecta,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'iniciador',
								registro_id = NEW.id_bien,
								val_old = NULL,
								val_new = NEW.iniciador,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'observacion',
								registro_id = NEW.id_bien,
								val_old = NULL,
								val_new = NEW.observacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'fecha_alta',
								registro_id = NEW.id_bien,
								val_old = NULL,
								val_new = NEW.fecha_alta,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'fecha_baja',
								registro_id = NEW.id_bien,
								val_old = NULL,
								val_new = NEW.fecha_baja,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'cabecera_factura_id_cabecera_factura',
								registro_id = NEW.id_bien,
								val_old = NULL,
								val_new = NEW.cabecera_factura_id_cabecera_factura,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'rama_id_rama',
								registro_id = NEW.id_bien,
								val_old = NULL,
								val_new = NEW.rama_id_rama,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'tipo_adquisicion_idtipo_adquisicion',
								registro_id = NEW.id_bien,
								val_old = NULL,
								val_new = NEW.tipo_adquisicion_idtipo_adquisicion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'proveedor_id_proveedor',
								registro_id = NEW.id_bien,
								val_old = NULL,
								val_new = NEW.proveedor_id_proveedor,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'ultimo_id_movimiento',
								registro_id = NEW.id_bien,
								val_old = NULL,
								val_new = NEW.ultimo_id_movimiento,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'cantidad',
								registro_id = NEW.id_bien,
								val_old = NULL,
								val_new = NEW.cantidad,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bien',
								campo = 'id_user',
								registro_id = NEW.id_bien,
								val_old = NULL,
								val_new = NEW.id_user,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `bien_update` BEFORE UPDATE ON `bien` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.fecha_adquisicion <=> NEW.fecha_adquisicion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bien',
										campo = 'fecha_adquisicion',
										registro_id = NEW.id_bien,
										val_old = OLD.fecha_adquisicion,
										val_new = NEW.fecha_adquisicion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.codigo <=> NEW.codigo) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bien',
										campo = 'codigo',
										registro_id = NEW.id_bien,
										val_old = OLD.codigo,
										val_new = NEW.codigo,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.nro_serie <=> NEW.nro_serie) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bien',
										campo = 'nro_serie',
										registro_id = NEW.id_bien,
										val_old = OLD.nro_serie,
										val_new = NEW.nro_serie,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.nro_sari <=> NEW.nro_sari) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bien',
										campo = 'nro_sari',
										registro_id = NEW.id_bien,
										val_old = OLD.nro_sari,
										val_new = NEW.nro_sari,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.nro_imei <=> NEW.nro_imei) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bien',
										campo = 'nro_imei',
										registro_id = NEW.id_bien,
										val_old = OLD.nro_imei,
										val_new = NEW.nro_imei,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.marca <=> NEW.marca) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bien',
										campo = 'marca',
										registro_id = NEW.id_bien,
										val_old = OLD.marca,
										val_new = NEW.marca,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.modelo <=> NEW.modelo) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bien',
										campo = 'modelo',
										registro_id = NEW.id_bien,
										val_old = OLD.modelo,
										val_new = NEW.modelo,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.estado <=> NEW.estado) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bien',
										campo = 'estado',
										registro_id = NEW.id_bien,
										val_old = OLD.estado,
										val_new = NEW.estado,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.color <=> NEW.color) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bien',
										campo = 'color',
										registro_id = NEW.id_bien,
										val_old = OLD.color,
										val_new = NEW.color,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.descripcion_observacion <=> NEW.descripcion_observacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bien',
										campo = 'descripcion_observacion',
										registro_id = NEW.id_bien,
										val_old = OLD.descripcion_observacion,
										val_new = NEW.descripcion_observacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.nro_licitacion <=> NEW.nro_licitacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bien',
										campo = 'nro_licitacion',
										registro_id = NEW.id_bien,
										val_old = OLD.nro_licitacion,
										val_new = NEW.nro_licitacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.expte_licitacion <=> NEW.expte_licitacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bien',
										campo = 'expte_licitacion',
										registro_id = NEW.id_bien,
										val_old = OLD.expte_licitacion,
										val_new = NEW.expte_licitacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_licitacion <=> NEW.fecha_licitacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bien',
										campo = 'fecha_licitacion',
										registro_id = NEW.id_bien,
										val_old = OLD.fecha_licitacion,
										val_new = NEW.fecha_licitacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.nro_resolucion_comLicitacion <=> NEW.nro_resolucion_comLicitacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bien',
										campo = 'nro_resolucion_comLicitacion',
										registro_id = NEW.id_bien,
										val_old = OLD.nro_resolucion_comLicitacion,
										val_new = NEW.nro_resolucion_comLicitacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.nro_gestion_directa <=> NEW.nro_gestion_directa) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bien',
										campo = 'nro_gestion_directa',
										registro_id = NEW.id_bien,
										val_old = OLD.nro_gestion_directa,
										val_new = NEW.nro_gestion_directa,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_gestion_directa <=> NEW.fecha_gestion_directa) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bien',
										campo = 'fecha_gestion_directa',
										registro_id = NEW.id_bien,
										val_old = OLD.fecha_gestion_directa,
										val_new = NEW.fecha_gestion_directa,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.expte_gestion_directa <=> NEW.expte_gestion_directa) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bien',
										campo = 'expte_gestion_directa',
										registro_id = NEW.id_bien,
										val_old = OLD.expte_gestion_directa,
										val_new = NEW.expte_gestion_directa,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.nro_resolucion_compDirecta <=> NEW.nro_resolucion_compDirecta) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bien',
										campo = 'nro_resolucion_compDirecta',
										registro_id = NEW.id_bien,
										val_old = OLD.nro_resolucion_compDirecta,
										val_new = NEW.nro_resolucion_compDirecta,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.iniciador <=> NEW.iniciador) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bien',
										campo = 'iniciador',
										registro_id = NEW.id_bien,
										val_old = OLD.iniciador,
										val_new = NEW.iniciador,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.observacion <=> NEW.observacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bien',
										campo = 'observacion',
										registro_id = NEW.id_bien,
										val_old = OLD.observacion,
										val_new = NEW.observacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_alta <=> NEW.fecha_alta) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bien',
										campo = 'fecha_alta',
										registro_id = NEW.id_bien,
										val_old = OLD.fecha_alta,
										val_new = NEW.fecha_alta,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_baja <=> NEW.fecha_baja) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bien',
										campo = 'fecha_baja',
										registro_id = NEW.id_bien,
										val_old = OLD.fecha_baja,
										val_new = NEW.fecha_baja,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.cabecera_factura_id_cabecera_factura <=> NEW.cabecera_factura_id_cabecera_factura) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bien',
										campo = 'cabecera_factura_id_cabecera_factura',
										registro_id = NEW.id_bien,
										val_old = OLD.cabecera_factura_id_cabecera_factura,
										val_new = NEW.cabecera_factura_id_cabecera_factura,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.rama_id_rama <=> NEW.rama_id_rama) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bien',
										campo = 'rama_id_rama',
										registro_id = NEW.id_bien,
										val_old = OLD.rama_id_rama,
										val_new = NEW.rama_id_rama,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.tipo_adquisicion_idtipo_adquisicion <=> NEW.tipo_adquisicion_idtipo_adquisicion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bien',
										campo = 'tipo_adquisicion_idtipo_adquisicion',
										registro_id = NEW.id_bien,
										val_old = OLD.tipo_adquisicion_idtipo_adquisicion,
										val_new = NEW.tipo_adquisicion_idtipo_adquisicion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.proveedor_id_proveedor <=> NEW.proveedor_id_proveedor) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bien',
										campo = 'proveedor_id_proveedor',
										registro_id = NEW.id_bien,
										val_old = OLD.proveedor_id_proveedor,
										val_new = NEW.proveedor_id_proveedor,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.ultimo_id_movimiento <=> NEW.ultimo_id_movimiento) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bien',
										campo = 'ultimo_id_movimiento',
										registro_id = NEW.id_bien,
										val_old = OLD.ultimo_id_movimiento,
										val_new = NEW.ultimo_id_movimiento,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.cantidad <=> NEW.cantidad) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bien',
										campo = 'cantidad',
										registro_id = NEW.id_bien,
										val_old = OLD.cantidad,
										val_new = NEW.cantidad,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.id_user <=> NEW.id_user) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bien',
										campo = 'id_user',
										registro_id = NEW.id_bien,
										val_old = OLD.id_user,
										val_new = NEW.id_user,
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
-- Indices de la tabla `bien`
--
ALTER TABLE `bien`
  ADD PRIMARY KEY (`id_bien`),
  ADD KEY `fk_bien_cabecera_factura1_idx` (`cabecera_factura_id_cabecera_factura`),
  ADD KEY `fk_bien_rama1_idx` (`rama_id_rama`),
  ADD KEY `fk_bien_tipo_adquisicion1_idx` (`tipo_adquisicion_idtipo_adquisicion`),
  ADD KEY `fk_bien_proveedor1_idx` (`proveedor_id_proveedor`),
  ADD KEY `fk_bien_user2_idx` (`id_user`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `bien`
--
ALTER TABLE `bien`
  MODIFY `id_bien` int NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `bien`
--
ALTER TABLE `bien`
  ADD CONSTRAINT `fk_bien_cabecera_factura1` FOREIGN KEY (`cabecera_factura_id_cabecera_factura`) REFERENCES `cabecera_factura` (`id_cabecera_factura`),
  ADD CONSTRAINT `fk_bien_proveedor1` FOREIGN KEY (`proveedor_id_proveedor`) REFERENCES `proveedor` (`id_proveedor`),
  ADD CONSTRAINT `fk_bien_rama1` FOREIGN KEY (`rama_id_rama`) REFERENCES `rama` (`id_rama`),
  ADD CONSTRAINT `fk_bien_tipo_adquisicion1` FOREIGN KEY (`tipo_adquisicion_idtipo_adquisicion`) REFERENCES `tipo_adquisicion` (`idtipo_adquisicion`),
  ADD CONSTRAINT `fk_bien_user2` FOREIGN KEY (`id_user`) REFERENCES `user` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
