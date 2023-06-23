-- phpMyAdmin SQL Dump
-- version 4.9.5deb2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 21-06-2023 a las 09:15:57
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
-- Estructura de tabla para la tabla `user`
--

CREATE TABLE `user` (
  `id` int NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `oficina_id_oficina` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `user`
--

INSERT INTO `user` (`id`, `username`, `password`, `email`, `is_active`, `oficina_id_oficina`) VALUES
(1, 'prueba', '$2y$13$oCDQVTTkAciL2SEjZJylCenA9UcrMsnmpnDuVez5B1TVgtm9.n2Xm', 'verovero@gmail.com', 1, 19),
(2, 'german holub', '$2y$13$82XzgQdTJrVEsa5HZE3sxeJ.4VxApfTmQrGmVICF2qEk1oJdJfHvi', 'gholub@santafe.gov.ar', 1, 9),
(3, 'lucia leitessanchez', '$2y$13$cWU.vpj.fW4TNPOVgWVRseK1kayHSQuSWsGm8PxLfWTm1g6gwMtBO', 'lleites@santafe.gov.ar', 1, 18),
(4, 'agustin ramello', '$2y$13$funOyeXOIDpyqokkWml.JOtxFbrzkxPLi4KfjfWcmsS7I48BTl1F6', 'aramello@santafe.gov.ar', 1, 9),
(5, 'cristina melnik', '$2y$13$P/T7QqbwO3HV6mFaAlKxAu3lg1HOmY2v2y4w7iUvF59azAw/wHSBa', 'cristinamelnik@hotmail.com', 1, 9),
(6, 'carina gonzalez', '$2y$13$4LskaSxu/7.IS8Zrxb4GQOh59hZB.FAHpjw.2sugukiGMEmfkza/W', 'carina.gonzalez023@gmail.com', 0, 9),
(7, 'fabiana ochoa', '$2y$13$B5i7x7oivn9Brdx57Kpzt./bK8qJqtSJYQvXEo8DEmEEWZZ4H4hAe', 'fochoa@santafe.gov.ar', 1, 9),
(8, 'gustavo silvetti', '$2y$13$EZ3TwIg1ry3voVXGQjd8xOaJRWvQIpiFixlTW7O.GMmqkkQNl71D6', 'gsilvetti@santafe.gov.ar', 1, 9),
(9, 'veronica vazquez', '$2y$13$BUhyciggxpVUTVhsVfXj..Iem4l1HWgLQA5lDXvNBM4qNy0uEgGDy', 'vvazquez@santafe.gov.ar', 1, 19),
(10, 'marcela boiko', '$2y$13$FZD2l0MGlei1tFHP5CXawedQYglKHdCpFPlwVqlA1dA2g0x0q9h7G', 'mboiko@santafe.gov.ar', 1, 9),
(11, 'jesus blason', '$2y$13$2UnNyJ1q2n36f3au1nWlhOnBAwGe51iS/Bkne5SDCfW55PWrExmAC', 'jblason@santafe.gob.ar', 1, 9),
(12, 'paula gastaldi', '$2y$13$MZLdnyQ6rUYImKW5/.ZVaeTRGAqMIugtOTNDb.EPSxl3fKs8dsOWm', 'pgastaldi@santafe.gov.ar', 1, 9),
(13, 'Barbara Yelpo', '$2y$13$OBG.r74oGFl1oYpB3b3.we6XF37grcwcRAahrQFYIa3VquolHbzkW', 'bry-lapaz@hotmail.com', 1, 9),
(14, 'Gabriel Palud', '$2y$13$EpIic2jdWSyGXwvCpLmWoe6yM7FzyCDwlhPiqfhuoJG0Xx4T0vJQi', 'gpalud@santafe.gov.ar', 0, 9),
(15, 'Marisol Gutierrez', '$2y$13$i94oxTLkM64pWNMBAibVFuI7LBi6cOUcDxTSmA2fXQXsWMd2FLiUe', 'mgutierrez@santafe.gov.ar', 0, 9),
(16, 'prueba2', '$2y$13$40NDKdDkGiGhPc0M2SYXe.W116xeMv0UOQKl0C5kJazqIXZUo3J6a', 'prueba2@gmail.com', 0, 1),
(21, 'jimena lovaisa', '$2y$13$jWDfAunvTi1KFf4NsbkcleC/m9uWJ5QzxejxPsO6RrBrTo/rqrBBq', 'jime@santafe.gov.ar', 1, 5),
(22, 'prueba5', '$2y$13$1uZrX6NqFyaYXyDbG/AIvewc4fPXw6sAp1XbI43P5J3fC9p4RxFnq', 'prueba5@gmail.com', 1, 19);

--
-- Disparadores `user`
--
DELIMITER $$
CREATE TRIGGER `user_delete` BEFORE DELETE ON `user` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'user',
								campo = 'username',
								registro_id = OLD.id,
								val_old = OLD.username,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'user',
								campo = 'password',
								registro_id = OLD.id,
								val_old = OLD.password,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'user',
								campo = 'email',
								registro_id = OLD.id,
								val_old = OLD.email,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'user',
								campo = 'is_active',
								registro_id = OLD.id,
								val_old = OLD.is_active,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'user',
								campo = 'oficina_id_oficina',
								registro_id = OLD.id,
								val_old = OLD.oficina_id_oficina,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `user_insert` AFTER INSERT ON `user` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'user',
								campo = 'username',
								registro_id = NEW.id,
								val_old = NULL,
								val_new = NEW.username,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'user',
								campo = 'password',
								registro_id = NEW.id,
								val_old = NULL,
								val_new = NEW.password,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'user',
								campo = 'email',
								registro_id = NEW.id,
								val_old = NULL,
								val_new = NEW.email,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'user',
								campo = 'is_active',
								registro_id = NEW.id,
								val_old = NULL,
								val_new = NEW.is_active,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'user',
								campo = 'oficina_id_oficina',
								registro_id = NEW.id,
								val_old = NULL,
								val_new = NEW.oficina_id_oficina,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `user_update` BEFORE UPDATE ON `user` FOR EACH ROW BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.username <=> NEW.username) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'user',
										campo = 'username',
										registro_id = NEW.id,
										val_old = OLD.username,
										val_new = NEW.username,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.password <=> NEW.password) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'user',
										campo = 'password',
										registro_id = NEW.id,
										val_old = OLD.password,
										val_new = NEW.password,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.email <=> NEW.email) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'user',
										campo = 'email',
										registro_id = NEW.id,
										val_old = OLD.email,
										val_new = NEW.email,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.is_active <=> NEW.is_active) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'user',
										campo = 'is_active',
										registro_id = NEW.id,
										val_old = OLD.is_active,
										val_new = NEW.is_active,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.oficina_id_oficina <=> NEW.oficina_id_oficina) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'user',
										campo = 'oficina_id_oficina',
										registro_id = NEW.id,
										val_old = OLD.oficina_id_oficina,
										val_new = NEW.oficina_id_oficina,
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
-- Indices de la tabla `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_user_oficina1_idx` (`oficina_id_oficina`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `user`
--
ALTER TABLE `user`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `user`
--
ALTER TABLE `user`
  ADD CONSTRAINT `fk_user_oficina1` FOREIGN KEY (`oficina_id_oficina`) REFERENCES `oficina` (`id_oficina`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
