USE inventario_bienesv2;
 CREATE TABLE IF NOT EXISTS `inventario_auditoria` (
			  `aud_id` int(11) unsigned NOT NULL auto_increment,
			  `accion` varchar(25) collate utf8_spanish_ci default NULL,
			  `tabla` varchar(45) collate utf8_spanish_ci NOT NULL,
			  `campo` varchar(45) collate utf8_spanish_ci default NULL,
			  `registro_id` int(11) unsigned default NULL,
			  `val_old` varchar(255) collate utf8_spanish_ci default NULL,
			  `val_new` varchar(255) collate utf8_spanish_ci default NULL,
			  `usuario` varchar(45) collate utf8_spanish_ci default NULL,
			  `dir_ip` varchar(20) collate utf8_spanish_ci default NULL,
			  `marca` datetime default NULL,
			  PRIMARY KEY  (`aud_id`)
			) ENGINE=InnoDB CHARSET=utf8 COLLATE=utf8_spanish_ci 
			AUTO_INCREMENT=1 ;
			
