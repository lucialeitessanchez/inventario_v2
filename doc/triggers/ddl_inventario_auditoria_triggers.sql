USE inventario_bienesv2;
DELIMITER $$

							CREATE TRIGGER area_update BEFORE UPDATE ON area
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.area <=> NEW.area) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'area',
										campo = 'area',
										registro_id = NEW.id_area,
										val_old = OLD.area,
										val_new = NEW.area,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.observacion <=> NEW.observacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'area',
										campo = 'observacion',
										registro_id = NEW.id_area,
										val_old = OLD.observacion,
										val_new = NEW.observacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_baja <=> NEW.fecha_baja) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'area',
										campo = 'fecha_baja',
										registro_id = NEW.id_area,
										val_old = OLD.fecha_baja,
										val_new = NEW.fecha_baja,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER area_insert AFTER INSERT ON area
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'area',
								campo = 'area',
								registro_id = NEW.id_area,
								val_old = NULL,
								val_new = NEW.area,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'area',
								campo = 'observacion',
								registro_id = NEW.id_area,
								val_old = NULL,
								val_new = NEW.observacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'area',
								campo = 'fecha_baja',
								registro_id = NEW.id_area,
								val_old = NULL,
								val_new = NEW.fecha_baja,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER area_delete BEFORE DELETE ON area
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'area',
								campo = 'area',
								registro_id = OLD.id_area,
								val_old = OLD.area,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'area',
								campo = 'observacion',
								registro_id = OLD.id_area,
								val_old = OLD.observacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'area',
								campo = 'fecha_baja',
								registro_id = OLD.id_area,
								val_old = OLD.fecha_baja,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER asignacion_update BEFORE UPDATE ON asignacion
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.fecha_asignacion <=> NEW.fecha_asignacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'asignacion',
										campo = 'fecha_asignacion',
										registro_id = NEW.idasignacion,
										val_old = OLD.fecha_asignacion,
										val_new = NEW.fecha_asignacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.movimiento_id_movimiento <=> NEW.movimiento_id_movimiento) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'asignacion',
										campo = 'movimiento_id_movimiento',
										registro_id = NEW.idasignacion,
										val_old = OLD.movimiento_id_movimiento,
										val_new = NEW.movimiento_id_movimiento,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.apenom_quien_entrego <=> NEW.apenom_quien_entrego) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'asignacion',
										campo = 'apenom_quien_entrego',
										registro_id = NEW.idasignacion,
										val_old = OLD.apenom_quien_entrego,
										val_new = NEW.apenom_quien_entrego,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.apenom_receptor_firmante <=> NEW.apenom_receptor_firmante) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'asignacion',
										campo = 'apenom_receptor_firmante',
										registro_id = NEW.idasignacion,
										val_old = OLD.apenom_receptor_firmante,
										val_new = NEW.apenom_receptor_firmante,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.observacion <=> NEW.observacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'asignacion',
										campo = 'observacion',
										registro_id = NEW.idasignacion,
										val_old = OLD.observacion,
										val_new = NEW.observacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER asignacion_insert AFTER INSERT ON asignacion
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'asignacion',
								campo = 'fecha_asignacion',
								registro_id = NEW.idasignacion,
								val_old = NULL,
								val_new = NEW.fecha_asignacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'asignacion',
								campo = 'movimiento_id_movimiento',
								registro_id = NEW.idasignacion,
								val_old = NULL,
								val_new = NEW.movimiento_id_movimiento,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'asignacion',
								campo = 'apenom_quien_entrego',
								registro_id = NEW.idasignacion,
								val_old = NULL,
								val_new = NEW.apenom_quien_entrego,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'asignacion',
								campo = 'apenom_receptor_firmante',
								registro_id = NEW.idasignacion,
								val_old = NULL,
								val_new = NEW.apenom_receptor_firmante,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'asignacion',
								campo = 'observacion',
								registro_id = NEW.idasignacion,
								val_old = NULL,
								val_new = NEW.observacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER asignacion_delete BEFORE DELETE ON asignacion
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'asignacion',
								campo = 'fecha_asignacion',
								registro_id = OLD.idasignacion,
								val_old = OLD.fecha_asignacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'asignacion',
								campo = 'movimiento_id_movimiento',
								registro_id = OLD.idasignacion,
								val_old = OLD.movimiento_id_movimiento,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'asignacion',
								campo = 'apenom_quien_entrego',
								registro_id = OLD.idasignacion,
								val_old = OLD.apenom_quien_entrego,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'asignacion',
								campo = 'apenom_receptor_firmante',
								registro_id = OLD.idasignacion,
								val_old = OLD.apenom_receptor_firmante,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'asignacion',
								campo = 'observacion',
								registro_id = OLD.idasignacion,
								val_old = OLD.observacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER bi_activo_update BEFORE UPDATE ON bi_activo
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.motivo <=> NEW.motivo) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_activo',
										campo = 'motivo',
										registro_id = NEW.id_bi_activo,
										val_old = OLD.motivo,
										val_new = NEW.motivo,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.responsable_indica_cambio <=> NEW.responsable_indica_cambio) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_activo',
										campo = 'responsable_indica_cambio',
										registro_id = NEW.id_bi_activo,
										val_old = OLD.responsable_indica_cambio,
										val_new = NEW.responsable_indica_cambio,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.responsable_superior_firmante <=> NEW.responsable_superior_firmante) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_activo',
										campo = 'responsable_superior_firmante',
										registro_id = NEW.id_bi_activo,
										val_old = OLD.responsable_superior_firmante,
										val_new = NEW.responsable_superior_firmante,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.observacion <=> NEW.observacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_activo',
										campo = 'observacion',
										registro_id = NEW.id_bi_activo,
										val_old = OLD.observacion,
										val_new = NEW.observacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.movimiento_id_movimiento <=> NEW.movimiento_id_movimiento) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_activo',
										campo = 'movimiento_id_movimiento',
										registro_id = NEW.id_bi_activo,
										val_old = OLD.movimiento_id_movimiento,
										val_new = NEW.movimiento_id_movimiento,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.bi_inactivo_id_bi_inactivo <=> NEW.bi_inactivo_id_bi_inactivo) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_activo',
										campo = 'bi_inactivo_id_bi_inactivo',
										registro_id = NEW.id_bi_activo,
										val_old = OLD.bi_inactivo_id_bi_inactivo,
										val_new = NEW.bi_inactivo_id_bi_inactivo,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER bi_activo_insert AFTER INSERT ON bi_activo
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_activo',
								campo = 'motivo',
								registro_id = NEW.id_bi_activo,
								val_old = NULL,
								val_new = NEW.motivo,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_activo',
								campo = 'responsable_indica_cambio',
								registro_id = NEW.id_bi_activo,
								val_old = NULL,
								val_new = NEW.responsable_indica_cambio,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_activo',
								campo = 'responsable_superior_firmante',
								registro_id = NEW.id_bi_activo,
								val_old = NULL,
								val_new = NEW.responsable_superior_firmante,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_activo',
								campo = 'observacion',
								registro_id = NEW.id_bi_activo,
								val_old = NULL,
								val_new = NEW.observacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_activo',
								campo = 'movimiento_id_movimiento',
								registro_id = NEW.id_bi_activo,
								val_old = NULL,
								val_new = NEW.movimiento_id_movimiento,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_activo',
								campo = 'bi_inactivo_id_bi_inactivo',
								registro_id = NEW.id_bi_activo,
								val_old = NULL,
								val_new = NEW.bi_inactivo_id_bi_inactivo,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER bi_activo_delete BEFORE DELETE ON bi_activo
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_activo',
								campo = 'motivo',
								registro_id = OLD.id_bi_activo,
								val_old = OLD.motivo,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_activo',
								campo = 'responsable_indica_cambio',
								registro_id = OLD.id_bi_activo,
								val_old = OLD.responsable_indica_cambio,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_activo',
								campo = 'responsable_superior_firmante',
								registro_id = OLD.id_bi_activo,
								val_old = OLD.responsable_superior_firmante,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_activo',
								campo = 'observacion',
								registro_id = OLD.id_bi_activo,
								val_old = OLD.observacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_activo',
								campo = 'movimiento_id_movimiento',
								registro_id = OLD.id_bi_activo,
								val_old = OLD.movimiento_id_movimiento,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_activo',
								campo = 'bi_inactivo_id_bi_inactivo',
								registro_id = OLD.id_bi_activo,
								val_old = OLD.bi_inactivo_id_bi_inactivo,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER bi_baja_update BEFORE UPDATE ON bi_baja
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.fecha_baja <=> NEW.fecha_baja) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_baja',
										campo = 'fecha_baja',
										registro_id = NEW.id_bi_baja,
										val_old = OLD.fecha_baja,
										val_new = NEW.fecha_baja,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.motivo <=> NEW.motivo) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_baja',
										campo = 'motivo',
										registro_id = NEW.id_bi_baja,
										val_old = OLD.motivo,
										val_new = NEW.motivo,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.responsable_indica_baja <=> NEW.responsable_indica_baja) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_baja',
										campo = 'responsable_indica_baja',
										registro_id = NEW.id_bi_baja,
										val_old = OLD.responsable_indica_baja,
										val_new = NEW.responsable_indica_baja,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_form_stg <=> NEW.fecha_form_stg) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_baja',
										campo = 'fecha_form_stg',
										registro_id = NEW.id_bi_baja,
										val_old = OLD.fecha_form_stg,
										val_new = NEW.fecha_form_stg,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.observacion <=> NEW.observacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_baja',
										campo = 'observacion',
										registro_id = NEW.id_bi_baja,
										val_old = OLD.observacion,
										val_new = NEW.observacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.movimiento_id_movimiento <=> NEW.movimiento_id_movimiento) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_baja',
										campo = 'movimiento_id_movimiento',
										registro_id = NEW.id_bi_baja,
										val_old = OLD.movimiento_id_movimiento,
										val_new = NEW.movimiento_id_movimiento,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER bi_baja_insert AFTER INSERT ON bi_baja
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_baja',
								campo = 'fecha_baja',
								registro_id = NEW.id_bi_baja,
								val_old = NULL,
								val_new = NEW.fecha_baja,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_baja',
								campo = 'motivo',
								registro_id = NEW.id_bi_baja,
								val_old = NULL,
								val_new = NEW.motivo,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_baja',
								campo = 'responsable_indica_baja',
								registro_id = NEW.id_bi_baja,
								val_old = NULL,
								val_new = NEW.responsable_indica_baja,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_baja',
								campo = 'fecha_form_stg',
								registro_id = NEW.id_bi_baja,
								val_old = NULL,
								val_new = NEW.fecha_form_stg,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_baja',
								campo = 'observacion',
								registro_id = NEW.id_bi_baja,
								val_old = NULL,
								val_new = NEW.observacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_baja',
								campo = 'movimiento_id_movimiento',
								registro_id = NEW.id_bi_baja,
								val_old = NULL,
								val_new = NEW.movimiento_id_movimiento,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER bi_baja_delete BEFORE DELETE ON bi_baja
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_baja',
								campo = 'fecha_baja',
								registro_id = OLD.id_bi_baja,
								val_old = OLD.fecha_baja,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_baja',
								campo = 'motivo',
								registro_id = OLD.id_bi_baja,
								val_old = OLD.motivo,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_baja',
								campo = 'responsable_indica_baja',
								registro_id = OLD.id_bi_baja,
								val_old = OLD.responsable_indica_baja,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_baja',
								campo = 'fecha_form_stg',
								registro_id = OLD.id_bi_baja,
								val_old = OLD.fecha_form_stg,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_baja',
								campo = 'observacion',
								registro_id = OLD.id_bi_baja,
								val_old = OLD.observacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_baja',
								campo = 'movimiento_id_movimiento',
								registro_id = OLD.id_bi_baja,
								val_old = OLD.movimiento_id_movimiento,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER bi_daniado_update BEFORE UPDATE ON bi_daniado
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.fecha_retiro <=> NEW.fecha_retiro) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_daniado',
										campo = 'fecha_retiro',
										registro_id = NEW.id_bi_daniado,
										val_old = OLD.fecha_retiro,
										val_new = NEW.fecha_retiro,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.apenom_responsable_retiro <=> NEW.apenom_responsable_retiro) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_daniado',
										campo = 'apenom_responsable_retiro',
										registro_id = NEW.id_bi_daniado,
										val_old = OLD.apenom_responsable_retiro,
										val_new = NEW.apenom_responsable_retiro,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.apenom_responsable_entrega <=> NEW.apenom_responsable_entrega) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_daniado',
										campo = 'apenom_responsable_entrega',
										registro_id = NEW.id_bi_daniado,
										val_old = OLD.apenom_responsable_entrega,
										val_new = NEW.apenom_responsable_entrega,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.danio_detectado <=> NEW.danio_detectado) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_daniado',
										campo = 'danio_detectado',
										registro_id = NEW.id_bi_daniado,
										val_old = OLD.danio_detectado,
										val_new = NEW.danio_detectado,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.observacion <=> NEW.observacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_daniado',
										campo = 'observacion',
										registro_id = NEW.id_bi_daniado,
										val_old = OLD.observacion,
										val_new = NEW.observacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.movimiento_id_movimiento <=> NEW.movimiento_id_movimiento) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_daniado',
										campo = 'movimiento_id_movimiento',
										registro_id = NEW.id_bi_daniado,
										val_old = OLD.movimiento_id_movimiento,
										val_new = NEW.movimiento_id_movimiento,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_baja <=> NEW.fecha_baja) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_daniado',
										campo = 'fecha_baja',
										registro_id = NEW.id_bi_daniado,
										val_old = OLD.fecha_baja,
										val_new = NEW.fecha_baja,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER bi_daniado_insert AFTER INSERT ON bi_daniado
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_daniado',
								campo = 'fecha_retiro',
								registro_id = NEW.id_bi_daniado,
								val_old = NULL,
								val_new = NEW.fecha_retiro,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_daniado',
								campo = 'apenom_responsable_retiro',
								registro_id = NEW.id_bi_daniado,
								val_old = NULL,
								val_new = NEW.apenom_responsable_retiro,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_daniado',
								campo = 'apenom_responsable_entrega',
								registro_id = NEW.id_bi_daniado,
								val_old = NULL,
								val_new = NEW.apenom_responsable_entrega,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_daniado',
								campo = 'danio_detectado',
								registro_id = NEW.id_bi_daniado,
								val_old = NULL,
								val_new = NEW.danio_detectado,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_daniado',
								campo = 'observacion',
								registro_id = NEW.id_bi_daniado,
								val_old = NULL,
								val_new = NEW.observacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_daniado',
								campo = 'movimiento_id_movimiento',
								registro_id = NEW.id_bi_daniado,
								val_old = NULL,
								val_new = NEW.movimiento_id_movimiento,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_daniado',
								campo = 'fecha_baja',
								registro_id = NEW.id_bi_daniado,
								val_old = NULL,
								val_new = NEW.fecha_baja,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER bi_daniado_delete BEFORE DELETE ON bi_daniado
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_daniado',
								campo = 'fecha_retiro',
								registro_id = OLD.id_bi_daniado,
								val_old = OLD.fecha_retiro,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_daniado',
								campo = 'apenom_responsable_retiro',
								registro_id = OLD.id_bi_daniado,
								val_old = OLD.apenom_responsable_retiro,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_daniado',
								campo = 'apenom_responsable_entrega',
								registro_id = OLD.id_bi_daniado,
								val_old = OLD.apenom_responsable_entrega,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_daniado',
								campo = 'danio_detectado',
								registro_id = OLD.id_bi_daniado,
								val_old = OLD.danio_detectado,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_daniado',
								campo = 'observacion',
								registro_id = OLD.id_bi_daniado,
								val_old = OLD.observacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_daniado',
								campo = 'movimiento_id_movimiento',
								registro_id = OLD.id_bi_daniado,
								val_old = OLD.movimiento_id_movimiento,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_daniado',
								campo = 'fecha_baja',
								registro_id = OLD.id_bi_daniado,
								val_old = OLD.fecha_baja,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER bi_desuso_update BEFORE UPDATE ON bi_desuso
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.fecha_desuso <=> NEW.fecha_desuso) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_desuso',
										campo = 'fecha_desuso',
										registro_id = NEW.id_bi_desuso,
										val_old = OLD.fecha_desuso,
										val_new = NEW.fecha_desuso,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.diagnostico <=> NEW.diagnostico) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_desuso',
										campo = 'diagnostico',
										registro_id = NEW.id_bi_desuso,
										val_old = OLD.diagnostico,
										val_new = NEW.diagnostico,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.apenom_responsable_diagnostico <=> NEW.apenom_responsable_diagnostico) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_desuso',
										campo = 'apenom_responsable_diagnostico',
										registro_id = NEW.id_bi_desuso,
										val_old = OLD.apenom_responsable_diagnostico,
										val_new = NEW.apenom_responsable_diagnostico,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.observacion <=> NEW.observacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_desuso',
										campo = 'observacion',
										registro_id = NEW.id_bi_desuso,
										val_old = OLD.observacion,
										val_new = NEW.observacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.apenom_receptor_firmante <=> NEW.apenom_receptor_firmante) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_desuso',
										campo = 'apenom_receptor_firmante',
										registro_id = NEW.id_bi_desuso,
										val_old = OLD.apenom_receptor_firmante,
										val_new = NEW.apenom_receptor_firmante,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.movimiento_id_movimiento <=> NEW.movimiento_id_movimiento) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_desuso',
										campo = 'movimiento_id_movimiento',
										registro_id = NEW.id_bi_desuso,
										val_old = OLD.movimiento_id_movimiento,
										val_new = NEW.movimiento_id_movimiento,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_baja <=> NEW.fecha_baja) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_desuso',
										campo = 'fecha_baja',
										registro_id = NEW.id_bi_desuso,
										val_old = OLD.fecha_baja,
										val_new = NEW.fecha_baja,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER bi_desuso_insert AFTER INSERT ON bi_desuso
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_desuso',
								campo = 'fecha_desuso',
								registro_id = NEW.id_bi_desuso,
								val_old = NULL,
								val_new = NEW.fecha_desuso,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_desuso',
								campo = 'diagnostico',
								registro_id = NEW.id_bi_desuso,
								val_old = NULL,
								val_new = NEW.diagnostico,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_desuso',
								campo = 'apenom_responsable_diagnostico',
								registro_id = NEW.id_bi_desuso,
								val_old = NULL,
								val_new = NEW.apenom_responsable_diagnostico,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_desuso',
								campo = 'observacion',
								registro_id = NEW.id_bi_desuso,
								val_old = NULL,
								val_new = NEW.observacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_desuso',
								campo = 'apenom_receptor_firmante',
								registro_id = NEW.id_bi_desuso,
								val_old = NULL,
								val_new = NEW.apenom_receptor_firmante,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_desuso',
								campo = 'movimiento_id_movimiento',
								registro_id = NEW.id_bi_desuso,
								val_old = NULL,
								val_new = NEW.movimiento_id_movimiento,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_desuso',
								campo = 'fecha_baja',
								registro_id = NEW.id_bi_desuso,
								val_old = NULL,
								val_new = NEW.fecha_baja,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER bi_desuso_delete BEFORE DELETE ON bi_desuso
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_desuso',
								campo = 'fecha_desuso',
								registro_id = OLD.id_bi_desuso,
								val_old = OLD.fecha_desuso,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_desuso',
								campo = 'diagnostico',
								registro_id = OLD.id_bi_desuso,
								val_old = OLD.diagnostico,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_desuso',
								campo = 'apenom_responsable_diagnostico',
								registro_id = OLD.id_bi_desuso,
								val_old = OLD.apenom_responsable_diagnostico,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_desuso',
								campo = 'observacion',
								registro_id = OLD.id_bi_desuso,
								val_old = OLD.observacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_desuso',
								campo = 'apenom_receptor_firmante',
								registro_id = OLD.id_bi_desuso,
								val_old = OLD.apenom_receptor_firmante,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_desuso',
								campo = 'movimiento_id_movimiento',
								registro_id = OLD.id_bi_desuso,
								val_old = OLD.movimiento_id_movimiento,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_desuso',
								campo = 'fecha_baja',
								registro_id = OLD.id_bi_desuso,
								val_old = OLD.fecha_baja,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER bi_inactivo_update BEFORE UPDATE ON bi_inactivo
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.motivo <=> NEW.motivo) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_inactivo',
										campo = 'motivo',
										registro_id = NEW.id_bi_inactivo,
										val_old = OLD.motivo,
										val_new = NEW.motivo,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.responsable_indica_cambio <=> NEW.responsable_indica_cambio) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_inactivo',
										campo = 'responsable_indica_cambio',
										registro_id = NEW.id_bi_inactivo,
										val_old = OLD.responsable_indica_cambio,
										val_new = NEW.responsable_indica_cambio,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.responsable_superior_firmante <=> NEW.responsable_superior_firmante) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_inactivo',
										campo = 'responsable_superior_firmante',
										registro_id = NEW.id_bi_inactivo,
										val_old = OLD.responsable_superior_firmante,
										val_new = NEW.responsable_superior_firmante,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.observacion <=> NEW.observacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_inactivo',
										campo = 'observacion',
										registro_id = NEW.id_bi_inactivo,
										val_old = OLD.observacion,
										val_new = NEW.observacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.movimiento_id_movimiento <=> NEW.movimiento_id_movimiento) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_inactivo',
										campo = 'movimiento_id_movimiento',
										registro_id = NEW.id_bi_inactivo,
										val_old = OLD.movimiento_id_movimiento,
										val_new = NEW.movimiento_id_movimiento,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_baja <=> NEW.fecha_baja) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'bi_inactivo',
										campo = 'fecha_baja',
										registro_id = NEW.id_bi_inactivo,
										val_old = OLD.fecha_baja,
										val_new = NEW.fecha_baja,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER bi_inactivo_insert AFTER INSERT ON bi_inactivo
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_inactivo',
								campo = 'motivo',
								registro_id = NEW.id_bi_inactivo,
								val_old = NULL,
								val_new = NEW.motivo,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_inactivo',
								campo = 'responsable_indica_cambio',
								registro_id = NEW.id_bi_inactivo,
								val_old = NULL,
								val_new = NEW.responsable_indica_cambio,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_inactivo',
								campo = 'responsable_superior_firmante',
								registro_id = NEW.id_bi_inactivo,
								val_old = NULL,
								val_new = NEW.responsable_superior_firmante,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_inactivo',
								campo = 'observacion',
								registro_id = NEW.id_bi_inactivo,
								val_old = NULL,
								val_new = NEW.observacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_inactivo',
								campo = 'movimiento_id_movimiento',
								registro_id = NEW.id_bi_inactivo,
								val_old = NULL,
								val_new = NEW.movimiento_id_movimiento,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_inactivo',
								campo = 'fecha_baja',
								registro_id = NEW.id_bi_inactivo,
								val_old = NULL,
								val_new = NEW.fecha_baja,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER bi_inactivo_delete BEFORE DELETE ON bi_inactivo
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_inactivo',
								campo = 'motivo',
								registro_id = OLD.id_bi_inactivo,
								val_old = OLD.motivo,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_inactivo',
								campo = 'responsable_indica_cambio',
								registro_id = OLD.id_bi_inactivo,
								val_old = OLD.responsable_indica_cambio,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_inactivo',
								campo = 'responsable_superior_firmante',
								registro_id = OLD.id_bi_inactivo,
								val_old = OLD.responsable_superior_firmante,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_inactivo',
								campo = 'observacion',
								registro_id = OLD.id_bi_inactivo,
								val_old = OLD.observacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_inactivo',
								campo = 'movimiento_id_movimiento',
								registro_id = OLD.id_bi_inactivo,
								val_old = OLD.movimiento_id_movimiento,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'bi_inactivo',
								campo = 'fecha_baja',
								registro_id = OLD.id_bi_inactivo,
								val_old = OLD.fecha_baja,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER bien_update BEFORE UPDATE ON bien
							FOR EACH ROW
							BEGIN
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
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER bien_insert AFTER INSERT ON bien
							FOR EACH ROW
							BEGIN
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
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER bien_delete BEFORE DELETE ON bien
							FOR EACH ROW
							BEGIN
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
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER cabecera_factura_update BEFORE UPDATE ON cabecera_factura
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.nro_factura <=> NEW.nro_factura) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'cabecera_factura',
										campo = 'nro_factura',
										registro_id = NEW.id_cabecera_factura,
										val_old = OLD.nro_factura,
										val_new = NEW.nro_factura,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_factura <=> NEW.fecha_factura) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'cabecera_factura',
										campo = 'fecha_factura',
										registro_id = NEW.id_cabecera_factura,
										val_old = OLD.fecha_factura,
										val_new = NEW.fecha_factura,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.importe_total <=> NEW.importe_total) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'cabecera_factura',
										campo = 'importe_total',
										registro_id = NEW.id_cabecera_factura,
										val_old = OLD.importe_total,
										val_new = NEW.importe_total,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.observacion <=> NEW.observacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'cabecera_factura',
										campo = 'observacion',
										registro_id = NEW.id_cabecera_factura,
										val_old = OLD.observacion,
										val_new = NEW.observacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.proveedor_id_proveedor <=> NEW.proveedor_id_proveedor) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'cabecera_factura',
										campo = 'proveedor_id_proveedor',
										registro_id = NEW.id_cabecera_factura,
										val_old = OLD.proveedor_id_proveedor,
										val_new = NEW.proveedor_id_proveedor,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.usuario_alta <=> NEW.usuario_alta) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'cabecera_factura',
										campo = 'usuario_alta',
										registro_id = NEW.id_cabecera_factura,
										val_old = OLD.usuario_alta,
										val_new = NEW.usuario_alta,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_alta <=> NEW.fecha_alta) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'cabecera_factura',
										campo = 'fecha_alta',
										registro_id = NEW.id_cabecera_factura,
										val_old = OLD.fecha_alta,
										val_new = NEW.fecha_alta,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_baja <=> NEW.fecha_baja) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'cabecera_factura',
										campo = 'fecha_baja',
										registro_id = NEW.id_cabecera_factura,
										val_old = OLD.fecha_baja,
										val_new = NEW.fecha_baja,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER cabecera_factura_insert AFTER INSERT ON cabecera_factura
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cabecera_factura',
								campo = 'nro_factura',
								registro_id = NEW.id_cabecera_factura,
								val_old = NULL,
								val_new = NEW.nro_factura,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cabecera_factura',
								campo = 'fecha_factura',
								registro_id = NEW.id_cabecera_factura,
								val_old = NULL,
								val_new = NEW.fecha_factura,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cabecera_factura',
								campo = 'importe_total',
								registro_id = NEW.id_cabecera_factura,
								val_old = NULL,
								val_new = NEW.importe_total,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cabecera_factura',
								campo = 'observacion',
								registro_id = NEW.id_cabecera_factura,
								val_old = NULL,
								val_new = NEW.observacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cabecera_factura',
								campo = 'proveedor_id_proveedor',
								registro_id = NEW.id_cabecera_factura,
								val_old = NULL,
								val_new = NEW.proveedor_id_proveedor,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cabecera_factura',
								campo = 'usuario_alta',
								registro_id = NEW.id_cabecera_factura,
								val_old = NULL,
								val_new = NEW.usuario_alta,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cabecera_factura',
								campo = 'fecha_alta',
								registro_id = NEW.id_cabecera_factura,
								val_old = NULL,
								val_new = NEW.fecha_alta,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cabecera_factura',
								campo = 'fecha_baja',
								registro_id = NEW.id_cabecera_factura,
								val_old = NULL,
								val_new = NEW.fecha_baja,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER cabecera_factura_delete BEFORE DELETE ON cabecera_factura
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cabecera_factura',
								campo = 'nro_factura',
								registro_id = OLD.id_cabecera_factura,
								val_old = OLD.nro_factura,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cabecera_factura',
								campo = 'fecha_factura',
								registro_id = OLD.id_cabecera_factura,
								val_old = OLD.fecha_factura,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cabecera_factura',
								campo = 'importe_total',
								registro_id = OLD.id_cabecera_factura,
								val_old = OLD.importe_total,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cabecera_factura',
								campo = 'observacion',
								registro_id = OLD.id_cabecera_factura,
								val_old = OLD.observacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cabecera_factura',
								campo = 'proveedor_id_proveedor',
								registro_id = OLD.id_cabecera_factura,
								val_old = OLD.proveedor_id_proveedor,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cabecera_factura',
								campo = 'usuario_alta',
								registro_id = OLD.id_cabecera_factura,
								val_old = OLD.usuario_alta,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cabecera_factura',
								campo = 'fecha_alta',
								registro_id = OLD.id_cabecera_factura,
								val_old = OLD.fecha_alta,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'cabecera_factura',
								campo = 'fecha_baja',
								registro_id = OLD.id_cabecera_factura,
								val_old = OLD.fecha_baja,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER detalle_factura_update BEFORE UPDATE ON detalle_factura
							FOR EACH ROW
							BEGIN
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
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER detalle_factura_insert AFTER INSERT ON detalle_factura
							FOR EACH ROW
							BEGIN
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
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER detalle_factura_delete BEFORE DELETE ON detalle_factura
							FOR EACH ROW
							BEGIN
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
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER devolucion_update BEFORE UPDATE ON devolucion
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.fecha_devolucion <=> NEW.fecha_devolucion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'devolucion',
										campo = 'fecha_devolucion',
										registro_id = NEW.iddevolucion,
										val_old = OLD.fecha_devolucion,
										val_new = NEW.fecha_devolucion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.condicion_bi_devuelto <=> NEW.condicion_bi_devuelto) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'devolucion',
										campo = 'condicion_bi_devuelto',
										registro_id = NEW.iddevolucion,
										val_old = OLD.condicion_bi_devuelto,
										val_new = NEW.condicion_bi_devuelto,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.observacion <=> NEW.observacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'devolucion',
										campo = 'observacion',
										registro_id = NEW.iddevolucion,
										val_old = OLD.observacion,
										val_new = NEW.observacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.apenom_quien_devuelve <=> NEW.apenom_quien_devuelve) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'devolucion',
										campo = 'apenom_quien_devuelve',
										registro_id = NEW.iddevolucion,
										val_old = OLD.apenom_quien_devuelve,
										val_new = NEW.apenom_quien_devuelve,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.apenom_receptor_firmante <=> NEW.apenom_receptor_firmante) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'devolucion',
										campo = 'apenom_receptor_firmante',
										registro_id = NEW.iddevolucion,
										val_old = OLD.apenom_receptor_firmante,
										val_new = NEW.apenom_receptor_firmante,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.movimiento_id_movimiento <=> NEW.movimiento_id_movimiento) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'devolucion',
										campo = 'movimiento_id_movimiento',
										registro_id = NEW.iddevolucion,
										val_old = OLD.movimiento_id_movimiento,
										val_new = NEW.movimiento_id_movimiento,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.prestamo_id_prestamo <=> NEW.prestamo_id_prestamo) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'devolucion',
										campo = 'prestamo_id_prestamo',
										registro_id = NEW.iddevolucion,
										val_old = OLD.prestamo_id_prestamo,
										val_new = NEW.prestamo_id_prestamo,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_baja <=> NEW.fecha_baja) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'devolucion',
										campo = 'fecha_baja',
										registro_id = NEW.iddevolucion,
										val_old = OLD.fecha_baja,
										val_new = NEW.fecha_baja,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER devolucion_insert AFTER INSERT ON devolucion
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion',
								campo = 'fecha_devolucion',
								registro_id = NEW.iddevolucion,
								val_old = NULL,
								val_new = NEW.fecha_devolucion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion',
								campo = 'condicion_bi_devuelto',
								registro_id = NEW.iddevolucion,
								val_old = NULL,
								val_new = NEW.condicion_bi_devuelto,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion',
								campo = 'observacion',
								registro_id = NEW.iddevolucion,
								val_old = NULL,
								val_new = NEW.observacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion',
								campo = 'apenom_quien_devuelve',
								registro_id = NEW.iddevolucion,
								val_old = NULL,
								val_new = NEW.apenom_quien_devuelve,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion',
								campo = 'apenom_receptor_firmante',
								registro_id = NEW.iddevolucion,
								val_old = NULL,
								val_new = NEW.apenom_receptor_firmante,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion',
								campo = 'movimiento_id_movimiento',
								registro_id = NEW.iddevolucion,
								val_old = NULL,
								val_new = NEW.movimiento_id_movimiento,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion',
								campo = 'prestamo_id_prestamo',
								registro_id = NEW.iddevolucion,
								val_old = NULL,
								val_new = NEW.prestamo_id_prestamo,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion',
								campo = 'fecha_baja',
								registro_id = NEW.iddevolucion,
								val_old = NULL,
								val_new = NEW.fecha_baja,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER devolucion_delete BEFORE DELETE ON devolucion
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion',
								campo = 'fecha_devolucion',
								registro_id = OLD.iddevolucion,
								val_old = OLD.fecha_devolucion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion',
								campo = 'condicion_bi_devuelto',
								registro_id = OLD.iddevolucion,
								val_old = OLD.condicion_bi_devuelto,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion',
								campo = 'observacion',
								registro_id = OLD.iddevolucion,
								val_old = OLD.observacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion',
								campo = 'apenom_quien_devuelve',
								registro_id = OLD.iddevolucion,
								val_old = OLD.apenom_quien_devuelve,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion',
								campo = 'apenom_receptor_firmante',
								registro_id = OLD.iddevolucion,
								val_old = OLD.apenom_receptor_firmante,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion',
								campo = 'movimiento_id_movimiento',
								registro_id = OLD.iddevolucion,
								val_old = OLD.movimiento_id_movimiento,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion',
								campo = 'prestamo_id_prestamo',
								registro_id = OLD.iddevolucion,
								val_old = OLD.prestamo_id_prestamo,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion',
								campo = 'fecha_baja',
								registro_id = OLD.iddevolucion,
								val_old = OLD.fecha_baja,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER devolucion_reparador_update BEFORE UPDATE ON devolucion_reparador
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.condicion <=> NEW.condicion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'devolucion_reparador',
										campo = 'condicion',
										registro_id = NEW.id_devolucion_reparador,
										val_old = OLD.condicion,
										val_new = NEW.condicion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_devolucion <=> NEW.fecha_devolucion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'devolucion_reparador',
										campo = 'fecha_devolucion',
										registro_id = NEW.id_devolucion_reparador,
										val_old = OLD.fecha_devolucion,
										val_new = NEW.fecha_devolucion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.apenom_receptor <=> NEW.apenom_receptor) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'devolucion_reparador',
										campo = 'apenom_receptor',
										registro_id = NEW.id_devolucion_reparador,
										val_old = OLD.apenom_receptor,
										val_new = NEW.apenom_receptor,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.observacion <=> NEW.observacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'devolucion_reparador',
										campo = 'observacion',
										registro_id = NEW.id_devolucion_reparador,
										val_old = OLD.observacion,
										val_new = NEW.observacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.movimiento_id_movimiento <=> NEW.movimiento_id_movimiento) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'devolucion_reparador',
										campo = 'movimiento_id_movimiento',
										registro_id = NEW.id_devolucion_reparador,
										val_old = OLD.movimiento_id_movimiento,
										val_new = NEW.movimiento_id_movimiento,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.envio_reparacion_id_envio_reparacion <=> NEW.envio_reparacion_id_envio_reparacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'devolucion_reparador',
										campo = 'envio_reparacion_id_envio_reparacion',
										registro_id = NEW.id_devolucion_reparador,
										val_old = OLD.envio_reparacion_id_envio_reparacion,
										val_new = NEW.envio_reparacion_id_envio_reparacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER devolucion_reparador_insert AFTER INSERT ON devolucion_reparador
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion_reparador',
								campo = 'condicion',
								registro_id = NEW.id_devolucion_reparador,
								val_old = NULL,
								val_new = NEW.condicion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion_reparador',
								campo = 'fecha_devolucion',
								registro_id = NEW.id_devolucion_reparador,
								val_old = NULL,
								val_new = NEW.fecha_devolucion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion_reparador',
								campo = 'apenom_receptor',
								registro_id = NEW.id_devolucion_reparador,
								val_old = NULL,
								val_new = NEW.apenom_receptor,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion_reparador',
								campo = 'observacion',
								registro_id = NEW.id_devolucion_reparador,
								val_old = NULL,
								val_new = NEW.observacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion_reparador',
								campo = 'movimiento_id_movimiento',
								registro_id = NEW.id_devolucion_reparador,
								val_old = NULL,
								val_new = NEW.movimiento_id_movimiento,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion_reparador',
								campo = 'envio_reparacion_id_envio_reparacion',
								registro_id = NEW.id_devolucion_reparador,
								val_old = NULL,
								val_new = NEW.envio_reparacion_id_envio_reparacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER devolucion_reparador_delete BEFORE DELETE ON devolucion_reparador
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion_reparador',
								campo = 'condicion',
								registro_id = OLD.id_devolucion_reparador,
								val_old = OLD.condicion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion_reparador',
								campo = 'fecha_devolucion',
								registro_id = OLD.id_devolucion_reparador,
								val_old = OLD.fecha_devolucion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion_reparador',
								campo = 'apenom_receptor',
								registro_id = OLD.id_devolucion_reparador,
								val_old = OLD.apenom_receptor,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion_reparador',
								campo = 'observacion',
								registro_id = OLD.id_devolucion_reparador,
								val_old = OLD.observacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion_reparador',
								campo = 'movimiento_id_movimiento',
								registro_id = OLD.id_devolucion_reparador,
								val_old = OLD.movimiento_id_movimiento,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'devolucion_reparador',
								campo = 'envio_reparacion_id_envio_reparacion',
								registro_id = OLD.id_devolucion_reparador,
								val_old = OLD.envio_reparacion_id_envio_reparacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER doctrine_migration_versions_update BEFORE UPDATE ON doctrine_migration_versions
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.executed_at <=> NEW.executed_at) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'doctrine_migration_versions',
										campo = 'executed_at',
										registro_id = NEW.version,
										val_old = OLD.executed_at,
										val_new = NEW.executed_at,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.execution_time <=> NEW.execution_time) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'doctrine_migration_versions',
										campo = 'execution_time',
										registro_id = NEW.version,
										val_old = OLD.execution_time,
										val_new = NEW.execution_time,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER doctrine_migration_versions_insert AFTER INSERT ON doctrine_migration_versions
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'doctrine_migration_versions',
								campo = 'executed_at',
								registro_id = NEW.version,
								val_old = NULL,
								val_new = NEW.executed_at,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'doctrine_migration_versions',
								campo = 'execution_time',
								registro_id = NEW.version,
								val_old = NULL,
								val_new = NEW.execution_time,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER doctrine_migration_versions_delete BEFORE DELETE ON doctrine_migration_versions
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'doctrine_migration_versions',
								campo = 'executed_at',
								registro_id = OLD.version,
								val_old = OLD.executed_at,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'doctrine_migration_versions',
								campo = 'execution_time',
								registro_id = OLD.version,
								val_old = OLD.execution_time,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER egreso_stock_update BEFORE UPDATE ON egreso_stock
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.fecha_egreso <=> NEW.fecha_egreso) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'egreso_stock',
										campo = 'fecha_egreso',
										registro_id = NEW.id_egreso_stock,
										val_old = OLD.fecha_egreso,
										val_new = NEW.fecha_egreso,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.motivo <=> NEW.motivo) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'egreso_stock',
										campo = 'motivo',
										registro_id = NEW.id_egreso_stock,
										val_old = OLD.motivo,
										val_new = NEW.motivo,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.cantidad_egreso <=> NEW.cantidad_egreso) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'egreso_stock',
										campo = 'cantidad_egreso',
										registro_id = NEW.id_egreso_stock,
										val_old = OLD.cantidad_egreso,
										val_new = NEW.cantidad_egreso,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.observacion <=> NEW.observacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'egreso_stock',
										campo = 'observacion',
										registro_id = NEW.id_egreso_stock,
										val_old = OLD.observacion,
										val_new = NEW.observacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_alta <=> NEW.fecha_alta) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'egreso_stock',
										campo = 'fecha_alta',
										registro_id = NEW.id_egreso_stock,
										val_old = OLD.fecha_alta,
										val_new = NEW.fecha_alta,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.usuario_alta <=> NEW.usuario_alta) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'egreso_stock',
										campo = 'usuario_alta',
										registro_id = NEW.id_egreso_stock,
										val_old = OLD.usuario_alta,
										val_new = NEW.usuario_alta,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_baja <=> NEW.fecha_baja) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'egreso_stock',
										campo = 'fecha_baja',
										registro_id = NEW.id_egreso_stock,
										val_old = OLD.fecha_baja,
										val_new = NEW.fecha_baja,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.responsable_id_responsable <=> NEW.responsable_id_responsable) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'egreso_stock',
										campo = 'responsable_id_responsable',
										registro_id = NEW.id_egreso_stock,
										val_old = OLD.responsable_id_responsable,
										val_new = NEW.responsable_id_responsable,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.rama_id_rama <=> NEW.rama_id_rama) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'egreso_stock',
										campo = 'rama_id_rama',
										registro_id = NEW.id_egreso_stock,
										val_old = OLD.rama_id_rama,
										val_new = NEW.rama_id_rama,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER egreso_stock_insert AFTER INSERT ON egreso_stock
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'fecha_egreso',
								registro_id = NEW.id_egreso_stock,
								val_old = NULL,
								val_new = NEW.fecha_egreso,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'motivo',
								registro_id = NEW.id_egreso_stock,
								val_old = NULL,
								val_new = NEW.motivo,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'cantidad_egreso',
								registro_id = NEW.id_egreso_stock,
								val_old = NULL,
								val_new = NEW.cantidad_egreso,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'observacion',
								registro_id = NEW.id_egreso_stock,
								val_old = NULL,
								val_new = NEW.observacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'fecha_alta',
								registro_id = NEW.id_egreso_stock,
								val_old = NULL,
								val_new = NEW.fecha_alta,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'usuario_alta',
								registro_id = NEW.id_egreso_stock,
								val_old = NULL,
								val_new = NEW.usuario_alta,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'fecha_baja',
								registro_id = NEW.id_egreso_stock,
								val_old = NULL,
								val_new = NEW.fecha_baja,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'responsable_id_responsable',
								registro_id = NEW.id_egreso_stock,
								val_old = NULL,
								val_new = NEW.responsable_id_responsable,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'rama_id_rama',
								registro_id = NEW.id_egreso_stock,
								val_old = NULL,
								val_new = NEW.rama_id_rama,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER egreso_stock_delete BEFORE DELETE ON egreso_stock
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'fecha_egreso',
								registro_id = OLD.id_egreso_stock,
								val_old = OLD.fecha_egreso,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'motivo',
								registro_id = OLD.id_egreso_stock,
								val_old = OLD.motivo,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'cantidad_egreso',
								registro_id = OLD.id_egreso_stock,
								val_old = OLD.cantidad_egreso,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'observacion',
								registro_id = OLD.id_egreso_stock,
								val_old = OLD.observacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'fecha_alta',
								registro_id = OLD.id_egreso_stock,
								val_old = OLD.fecha_alta,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'usuario_alta',
								registro_id = OLD.id_egreso_stock,
								val_old = OLD.usuario_alta,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'fecha_baja',
								registro_id = OLD.id_egreso_stock,
								val_old = OLD.fecha_baja,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'responsable_id_responsable',
								registro_id = OLD.id_egreso_stock,
								val_old = OLD.responsable_id_responsable,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'egreso_stock',
								campo = 'rama_id_rama',
								registro_id = OLD.id_egreso_stock,
								val_old = OLD.rama_id_rama,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER envio_reparacion_update BEFORE UPDATE ON envio_reparacion
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.fecha_envio <=> NEW.fecha_envio) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'envio_reparacion',
										campo = 'fecha_envio',
										registro_id = NEW.id_envio_reparacion,
										val_old = OLD.fecha_envio,
										val_new = NEW.fecha_envio,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.tipo_reparacion <=> NEW.tipo_reparacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'envio_reparacion',
										campo = 'tipo_reparacion',
										registro_id = NEW.id_envio_reparacion,
										val_old = OLD.tipo_reparacion,
										val_new = NEW.tipo_reparacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_estimada_devolucion <=> NEW.fecha_estimada_devolucion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'envio_reparacion',
										campo = 'fecha_estimada_devolucion',
										registro_id = NEW.id_envio_reparacion,
										val_old = OLD.fecha_estimada_devolucion,
										val_new = NEW.fecha_estimada_devolucion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.domicilio_reparador <=> NEW.domicilio_reparador) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'envio_reparacion',
										campo = 'domicilio_reparador',
										registro_id = NEW.id_envio_reparacion,
										val_old = OLD.domicilio_reparador,
										val_new = NEW.domicilio_reparador,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.contacto_reparador <=> NEW.contacto_reparador) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'envio_reparacion',
										campo = 'contacto_reparador',
										registro_id = NEW.id_envio_reparacion,
										val_old = OLD.contacto_reparador,
										val_new = NEW.contacto_reparador,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.telefono <=> NEW.telefono) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'envio_reparacion',
										campo = 'telefono',
										registro_id = NEW.id_envio_reparacion,
										val_old = OLD.telefono,
										val_new = NEW.telefono,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.email <=> NEW.email) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'envio_reparacion',
										campo = 'email',
										registro_id = NEW.id_envio_reparacion,
										val_old = OLD.email,
										val_new = NEW.email,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.observacion <=> NEW.observacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'envio_reparacion',
										campo = 'observacion',
										registro_id = NEW.id_envio_reparacion,
										val_old = OLD.observacion,
										val_new = NEW.observacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_baja <=> NEW.fecha_baja) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'envio_reparacion',
										campo = 'fecha_baja',
										registro_id = NEW.id_envio_reparacion,
										val_old = OLD.fecha_baja,
										val_new = NEW.fecha_baja,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.movimiento_id_movimiento <=> NEW.movimiento_id_movimiento) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'envio_reparacion',
										campo = 'movimiento_id_movimiento',
										registro_id = NEW.id_envio_reparacion,
										val_old = OLD.movimiento_id_movimiento,
										val_new = NEW.movimiento_id_movimiento,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.bi_daniado_id_bi_daniado <=> NEW.bi_daniado_id_bi_daniado) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'envio_reparacion',
										campo = 'bi_daniado_id_bi_daniado',
										registro_id = NEW.id_envio_reparacion,
										val_old = OLD.bi_daniado_id_bi_daniado,
										val_new = NEW.bi_daniado_id_bi_daniado,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.reparador_id_reparador <=> NEW.reparador_id_reparador) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'envio_reparacion',
										campo = 'reparador_id_reparador',
										registro_id = NEW.id_envio_reparacion,
										val_old = OLD.reparador_id_reparador,
										val_new = NEW.reparador_id_reparador,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER envio_reparacion_insert AFTER INSERT ON envio_reparacion
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'fecha_envio',
								registro_id = NEW.id_envio_reparacion,
								val_old = NULL,
								val_new = NEW.fecha_envio,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'tipo_reparacion',
								registro_id = NEW.id_envio_reparacion,
								val_old = NULL,
								val_new = NEW.tipo_reparacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'fecha_estimada_devolucion',
								registro_id = NEW.id_envio_reparacion,
								val_old = NULL,
								val_new = NEW.fecha_estimada_devolucion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'domicilio_reparador',
								registro_id = NEW.id_envio_reparacion,
								val_old = NULL,
								val_new = NEW.domicilio_reparador,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'contacto_reparador',
								registro_id = NEW.id_envio_reparacion,
								val_old = NULL,
								val_new = NEW.contacto_reparador,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'telefono',
								registro_id = NEW.id_envio_reparacion,
								val_old = NULL,
								val_new = NEW.telefono,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'email',
								registro_id = NEW.id_envio_reparacion,
								val_old = NULL,
								val_new = NEW.email,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'observacion',
								registro_id = NEW.id_envio_reparacion,
								val_old = NULL,
								val_new = NEW.observacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'fecha_baja',
								registro_id = NEW.id_envio_reparacion,
								val_old = NULL,
								val_new = NEW.fecha_baja,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'movimiento_id_movimiento',
								registro_id = NEW.id_envio_reparacion,
								val_old = NULL,
								val_new = NEW.movimiento_id_movimiento,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'bi_daniado_id_bi_daniado',
								registro_id = NEW.id_envio_reparacion,
								val_old = NULL,
								val_new = NEW.bi_daniado_id_bi_daniado,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'reparador_id_reparador',
								registro_id = NEW.id_envio_reparacion,
								val_old = NULL,
								val_new = NEW.reparador_id_reparador,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER envio_reparacion_delete BEFORE DELETE ON envio_reparacion
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'fecha_envio',
								registro_id = OLD.id_envio_reparacion,
								val_old = OLD.fecha_envio,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'tipo_reparacion',
								registro_id = OLD.id_envio_reparacion,
								val_old = OLD.tipo_reparacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'fecha_estimada_devolucion',
								registro_id = OLD.id_envio_reparacion,
								val_old = OLD.fecha_estimada_devolucion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'domicilio_reparador',
								registro_id = OLD.id_envio_reparacion,
								val_old = OLD.domicilio_reparador,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'contacto_reparador',
								registro_id = OLD.id_envio_reparacion,
								val_old = OLD.contacto_reparador,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'telefono',
								registro_id = OLD.id_envio_reparacion,
								val_old = OLD.telefono,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'email',
								registro_id = OLD.id_envio_reparacion,
								val_old = OLD.email,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'observacion',
								registro_id = OLD.id_envio_reparacion,
								val_old = OLD.observacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'fecha_baja',
								registro_id = OLD.id_envio_reparacion,
								val_old = OLD.fecha_baja,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'movimiento_id_movimiento',
								registro_id = OLD.id_envio_reparacion,
								val_old = OLD.movimiento_id_movimiento,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'bi_daniado_id_bi_daniado',
								registro_id = OLD.id_envio_reparacion,
								val_old = OLD.bi_daniado_id_bi_daniado,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'envio_reparacion',
								campo = 'reparador_id_reparador',
								registro_id = OLD.id_envio_reparacion,
								val_old = OLD.reparador_id_reparador,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER ingreso_stock_update BEFORE UPDATE ON ingreso_stock
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.fecha_ingreso <=> NEW.fecha_ingreso) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'ingreso_stock',
										campo = 'fecha_ingreso',
										registro_id = NEW.id_ingreso_stock,
										val_old = OLD.fecha_ingreso,
										val_new = NEW.fecha_ingreso,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.cantidad_ingreso <=> NEW.cantidad_ingreso) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'ingreso_stock',
										campo = 'cantidad_ingreso',
										registro_id = NEW.id_ingreso_stock,
										val_old = OLD.cantidad_ingreso,
										val_new = NEW.cantidad_ingreso,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.observacion <=> NEW.observacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'ingreso_stock',
										campo = 'observacion',
										registro_id = NEW.id_ingreso_stock,
										val_old = OLD.observacion,
										val_new = NEW.observacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_alta <=> NEW.fecha_alta) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'ingreso_stock',
										campo = 'fecha_alta',
										registro_id = NEW.id_ingreso_stock,
										val_old = OLD.fecha_alta,
										val_new = NEW.fecha_alta,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.usuario_alta <=> NEW.usuario_alta) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'ingreso_stock',
										campo = 'usuario_alta',
										registro_id = NEW.id_ingreso_stock,
										val_old = OLD.usuario_alta,
										val_new = NEW.usuario_alta,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_baja <=> NEW.fecha_baja) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'ingreso_stock',
										campo = 'fecha_baja',
										registro_id = NEW.id_ingreso_stock,
										val_old = OLD.fecha_baja,
										val_new = NEW.fecha_baja,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.rama_id_rama <=> NEW.rama_id_rama) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'ingreso_stock',
										campo = 'rama_id_rama',
										registro_id = NEW.id_ingreso_stock,
										val_old = OLD.rama_id_rama,
										val_new = NEW.rama_id_rama,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER ingreso_stock_insert AFTER INSERT ON ingreso_stock
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ingreso_stock',
								campo = 'fecha_ingreso',
								registro_id = NEW.id_ingreso_stock,
								val_old = NULL,
								val_new = NEW.fecha_ingreso,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ingreso_stock',
								campo = 'cantidad_ingreso',
								registro_id = NEW.id_ingreso_stock,
								val_old = NULL,
								val_new = NEW.cantidad_ingreso,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ingreso_stock',
								campo = 'observacion',
								registro_id = NEW.id_ingreso_stock,
								val_old = NULL,
								val_new = NEW.observacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ingreso_stock',
								campo = 'fecha_alta',
								registro_id = NEW.id_ingreso_stock,
								val_old = NULL,
								val_new = NEW.fecha_alta,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ingreso_stock',
								campo = 'usuario_alta',
								registro_id = NEW.id_ingreso_stock,
								val_old = NULL,
								val_new = NEW.usuario_alta,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ingreso_stock',
								campo = 'fecha_baja',
								registro_id = NEW.id_ingreso_stock,
								val_old = NULL,
								val_new = NEW.fecha_baja,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ingreso_stock',
								campo = 'rama_id_rama',
								registro_id = NEW.id_ingreso_stock,
								val_old = NULL,
								val_new = NEW.rama_id_rama,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER ingreso_stock_delete BEFORE DELETE ON ingreso_stock
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ingreso_stock',
								campo = 'fecha_ingreso',
								registro_id = OLD.id_ingreso_stock,
								val_old = OLD.fecha_ingreso,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ingreso_stock',
								campo = 'cantidad_ingreso',
								registro_id = OLD.id_ingreso_stock,
								val_old = OLD.cantidad_ingreso,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ingreso_stock',
								campo = 'observacion',
								registro_id = OLD.id_ingreso_stock,
								val_old = OLD.observacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ingreso_stock',
								campo = 'fecha_alta',
								registro_id = OLD.id_ingreso_stock,
								val_old = OLD.fecha_alta,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ingreso_stock',
								campo = 'usuario_alta',
								registro_id = OLD.id_ingreso_stock,
								val_old = OLD.usuario_alta,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ingreso_stock',
								campo = 'fecha_baja',
								registro_id = OLD.id_ingreso_stock,
								val_old = OLD.fecha_baja,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ingreso_stock',
								campo = 'rama_id_rama',
								registro_id = OLD.id_ingreso_stock,
								val_old = OLD.rama_id_rama,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER inventario_auditoria_update BEFORE UPDATE ON inventario_auditoria
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.accion <=> NEW.accion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'inventario_auditoria',
										campo = 'accion',
										registro_id = NEW.aud_id,
										val_old = OLD.accion,
										val_new = NEW.accion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.tabla <=> NEW.tabla) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'inventario_auditoria',
										campo = 'tabla',
										registro_id = NEW.aud_id,
										val_old = OLD.tabla,
										val_new = NEW.tabla,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.campo <=> NEW.campo) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'inventario_auditoria',
										campo = 'campo',
										registro_id = NEW.aud_id,
										val_old = OLD.campo,
										val_new = NEW.campo,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.registro_id <=> NEW.registro_id) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'inventario_auditoria',
										campo = 'registro_id',
										registro_id = NEW.aud_id,
										val_old = OLD.registro_id,
										val_new = NEW.registro_id,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.val_old <=> NEW.val_old) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'inventario_auditoria',
										campo = 'val_old',
										registro_id = NEW.aud_id,
										val_old = OLD.val_old,
										val_new = NEW.val_old,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.val_new <=> NEW.val_new) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'inventario_auditoria',
										campo = 'val_new',
										registro_id = NEW.aud_id,
										val_old = OLD.val_new,
										val_new = NEW.val_new,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.usuario <=> NEW.usuario) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'inventario_auditoria',
										campo = 'usuario',
										registro_id = NEW.aud_id,
										val_old = OLD.usuario,
										val_new = NEW.usuario,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.dir_ip <=> NEW.dir_ip) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'inventario_auditoria',
										campo = 'dir_ip',
										registro_id = NEW.aud_id,
										val_old = OLD.dir_ip,
										val_new = NEW.dir_ip,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.marca <=> NEW.marca) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'inventario_auditoria',
										campo = 'marca',
										registro_id = NEW.aud_id,
										val_old = OLD.marca,
										val_new = NEW.marca,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER inventario_auditoria_insert AFTER INSERT ON inventario_auditoria
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'inventario_auditoria',
								campo = 'accion',
								registro_id = NEW.aud_id,
								val_old = NULL,
								val_new = NEW.accion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'inventario_auditoria',
								campo = 'tabla',
								registro_id = NEW.aud_id,
								val_old = NULL,
								val_new = NEW.tabla,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'inventario_auditoria',
								campo = 'campo',
								registro_id = NEW.aud_id,
								val_old = NULL,
								val_new = NEW.campo,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'inventario_auditoria',
								campo = 'registro_id',
								registro_id = NEW.aud_id,
								val_old = NULL,
								val_new = NEW.registro_id,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'inventario_auditoria',
								campo = 'val_old',
								registro_id = NEW.aud_id,
								val_old = NULL,
								val_new = NEW.val_old,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'inventario_auditoria',
								campo = 'val_new',
								registro_id = NEW.aud_id,
								val_old = NULL,
								val_new = NEW.val_new,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'inventario_auditoria',
								campo = 'usuario',
								registro_id = NEW.aud_id,
								val_old = NULL,
								val_new = NEW.usuario,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'inventario_auditoria',
								campo = 'dir_ip',
								registro_id = NEW.aud_id,
								val_old = NULL,
								val_new = NEW.dir_ip,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'inventario_auditoria',
								campo = 'marca',
								registro_id = NEW.aud_id,
								val_old = NULL,
								val_new = NEW.marca,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER inventario_auditoria_delete BEFORE DELETE ON inventario_auditoria
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'inventario_auditoria',
								campo = 'accion',
								registro_id = OLD.aud_id,
								val_old = OLD.accion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'inventario_auditoria',
								campo = 'tabla',
								registro_id = OLD.aud_id,
								val_old = OLD.tabla,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'inventario_auditoria',
								campo = 'campo',
								registro_id = OLD.aud_id,
								val_old = OLD.campo,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'inventario_auditoria',
								campo = 'registro_id',
								registro_id = OLD.aud_id,
								val_old = OLD.registro_id,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'inventario_auditoria',
								campo = 'val_old',
								registro_id = OLD.aud_id,
								val_old = OLD.val_old,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'inventario_auditoria',
								campo = 'val_new',
								registro_id = OLD.aud_id,
								val_old = OLD.val_new,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'inventario_auditoria',
								campo = 'usuario',
								registro_id = OLD.aud_id,
								val_old = OLD.usuario,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'inventario_auditoria',
								campo = 'dir_ip',
								registro_id = OLD.aud_id,
								val_old = OLD.dir_ip,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'inventario_auditoria',
								campo = 'marca',
								registro_id = OLD.aud_id,
								val_old = OLD.marca,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER localidad_update BEFORE UPDATE ON localidad
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.cod_pcia <=> NEW.cod_pcia) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'localidad',
										campo = 'cod_pcia',
										registro_id = NEW.id,
										val_old = OLD.cod_pcia,
										val_new = NEW.cod_pcia,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.nom_pcia <=> NEW.nom_pcia) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'localidad',
										campo = 'nom_pcia',
										registro_id = NEW.id,
										val_old = OLD.nom_pcia,
										val_new = NEW.nom_pcia,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.cod_dpto <=> NEW.cod_dpto) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'localidad',
										campo = 'cod_dpto',
										registro_id = NEW.id,
										val_old = OLD.cod_dpto,
										val_new = NEW.cod_dpto,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.nom_dpto <=> NEW.nom_dpto) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'localidad',
										campo = 'nom_dpto',
										registro_id = NEW.id,
										val_old = OLD.nom_dpto,
										val_new = NEW.nom_dpto,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.cod_ase <=> NEW.cod_ase) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'localidad',
										campo = 'cod_ase',
										registro_id = NEW.id,
										val_old = OLD.cod_ase,
										val_new = NEW.cod_ase,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.nombre <=> NEW.nombre) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'localidad',
										campo = 'nombre',
										registro_id = NEW.id,
										val_old = OLD.nombre,
										val_new = NEW.nombre,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.cod_agl <=> NEW.cod_agl) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'localidad',
										campo = 'cod_agl',
										registro_id = NEW.id,
										val_old = OLD.cod_agl,
										val_new = NEW.cod_agl,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.nomb_agl <=> NEW.nomb_agl) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'localidad',
										campo = 'nomb_agl',
										registro_id = NEW.id,
										val_old = OLD.nomb_agl,
										val_new = NEW.nomb_agl,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER localidad_insert AFTER INSERT ON localidad
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'localidad',
								campo = 'cod_pcia',
								registro_id = NEW.id,
								val_old = NULL,
								val_new = NEW.cod_pcia,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'localidad',
								campo = 'nom_pcia',
								registro_id = NEW.id,
								val_old = NULL,
								val_new = NEW.nom_pcia,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'localidad',
								campo = 'cod_dpto',
								registro_id = NEW.id,
								val_old = NULL,
								val_new = NEW.cod_dpto,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'localidad',
								campo = 'nom_dpto',
								registro_id = NEW.id,
								val_old = NULL,
								val_new = NEW.nom_dpto,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'localidad',
								campo = 'cod_ase',
								registro_id = NEW.id,
								val_old = NULL,
								val_new = NEW.cod_ase,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'localidad',
								campo = 'nombre',
								registro_id = NEW.id,
								val_old = NULL,
								val_new = NEW.nombre,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'localidad',
								campo = 'cod_agl',
								registro_id = NEW.id,
								val_old = NULL,
								val_new = NEW.cod_agl,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'localidad',
								campo = 'nomb_agl',
								registro_id = NEW.id,
								val_old = NULL,
								val_new = NEW.nomb_agl,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER localidad_delete BEFORE DELETE ON localidad
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'localidad',
								campo = 'cod_pcia',
								registro_id = OLD.id,
								val_old = OLD.cod_pcia,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'localidad',
								campo = 'nom_pcia',
								registro_id = OLD.id,
								val_old = OLD.nom_pcia,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'localidad',
								campo = 'cod_dpto',
								registro_id = OLD.id,
								val_old = OLD.cod_dpto,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'localidad',
								campo = 'nom_dpto',
								registro_id = OLD.id,
								val_old = OLD.nom_dpto,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'localidad',
								campo = 'cod_ase',
								registro_id = OLD.id,
								val_old = OLD.cod_ase,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'localidad',
								campo = 'nombre',
								registro_id = OLD.id,
								val_old = OLD.nombre,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'localidad',
								campo = 'cod_agl',
								registro_id = OLD.id,
								val_old = OLD.cod_agl,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'localidad',
								campo = 'nomb_agl',
								registro_id = OLD.id,
								val_old = OLD.nomb_agl,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER movimiento_update BEFORE UPDATE ON movimiento
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.fecha_movimiento <=> NEW.fecha_movimiento) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'movimiento',
										campo = 'fecha_movimiento',
										registro_id = NEW.id_movimiento,
										val_old = OLD.fecha_movimiento,
										val_new = NEW.fecha_movimiento,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.tipo_movimiento_idtipo_movimiento <=> NEW.tipo_movimiento_idtipo_movimiento) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'movimiento',
										campo = 'tipo_movimiento_idtipo_movimiento',
										registro_id = NEW.id_movimiento,
										val_old = OLD.tipo_movimiento_idtipo_movimiento,
										val_new = NEW.tipo_movimiento_idtipo_movimiento,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.bien_id_bien <=> NEW.bien_id_bien) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'movimiento',
										campo = 'bien_id_bien',
										registro_id = NEW.id_movimiento,
										val_old = OLD.bien_id_bien,
										val_new = NEW.bien_id_bien,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.oficina_id_oficina <=> NEW.oficina_id_oficina) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'movimiento',
										campo = 'oficina_id_oficina',
										registro_id = NEW.id_movimiento,
										val_old = OLD.oficina_id_oficina,
										val_new = NEW.oficina_id_oficina,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.ubicacion_id_ubicacion <=> NEW.ubicacion_id_ubicacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'movimiento',
										campo = 'ubicacion_id_ubicacion',
										registro_id = NEW.id_movimiento,
										val_old = OLD.ubicacion_id_ubicacion,
										val_new = NEW.ubicacion_id_ubicacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.estado_bien <=> NEW.estado_bien) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'movimiento',
										campo = 'estado_bien',
										registro_id = NEW.id_movimiento,
										val_old = OLD.estado_bien,
										val_new = NEW.estado_bien,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.observacion <=> NEW.observacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'movimiento',
										campo = 'observacion',
										registro_id = NEW.id_movimiento,
										val_old = OLD.observacion,
										val_new = NEW.observacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.usuario_alta <=> NEW.usuario_alta) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'movimiento',
										campo = 'usuario_alta',
										registro_id = NEW.id_movimiento,
										val_old = OLD.usuario_alta,
										val_new = NEW.usuario_alta,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_alta <=> NEW.fecha_alta) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'movimiento',
										campo = 'fecha_alta',
										registro_id = NEW.id_movimiento,
										val_old = OLD.fecha_alta,
										val_new = NEW.fecha_alta,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_baja <=> NEW.fecha_baja) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'movimiento',
										campo = 'fecha_baja',
										registro_id = NEW.id_movimiento,
										val_old = OLD.fecha_baja,
										val_new = NEW.fecha_baja,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.responsable_id_responsable_func <=> NEW.responsable_id_responsable_func) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'movimiento',
										campo = 'responsable_id_responsable_func',
										registro_id = NEW.id_movimiento,
										val_old = OLD.responsable_id_responsable_func,
										val_new = NEW.responsable_id_responsable_func,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.responsable_id_responsable_planta <=> NEW.responsable_id_responsable_planta) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'movimiento',
										campo = 'responsable_id_responsable_planta',
										registro_id = NEW.id_movimiento,
										val_old = OLD.responsable_id_responsable_planta,
										val_new = NEW.responsable_id_responsable_planta,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER movimiento_insert AFTER INSERT ON movimiento
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'fecha_movimiento',
								registro_id = NEW.id_movimiento,
								val_old = NULL,
								val_new = NEW.fecha_movimiento,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'tipo_movimiento_idtipo_movimiento',
								registro_id = NEW.id_movimiento,
								val_old = NULL,
								val_new = NEW.tipo_movimiento_idtipo_movimiento,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'bien_id_bien',
								registro_id = NEW.id_movimiento,
								val_old = NULL,
								val_new = NEW.bien_id_bien,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'oficina_id_oficina',
								registro_id = NEW.id_movimiento,
								val_old = NULL,
								val_new = NEW.oficina_id_oficina,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'ubicacion_id_ubicacion',
								registro_id = NEW.id_movimiento,
								val_old = NULL,
								val_new = NEW.ubicacion_id_ubicacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'estado_bien',
								registro_id = NEW.id_movimiento,
								val_old = NULL,
								val_new = NEW.estado_bien,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'observacion',
								registro_id = NEW.id_movimiento,
								val_old = NULL,
								val_new = NEW.observacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'usuario_alta',
								registro_id = NEW.id_movimiento,
								val_old = NULL,
								val_new = NEW.usuario_alta,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'fecha_alta',
								registro_id = NEW.id_movimiento,
								val_old = NULL,
								val_new = NEW.fecha_alta,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'fecha_baja',
								registro_id = NEW.id_movimiento,
								val_old = NULL,
								val_new = NEW.fecha_baja,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'responsable_id_responsable_func',
								registro_id = NEW.id_movimiento,
								val_old = NULL,
								val_new = NEW.responsable_id_responsable_func,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'responsable_id_responsable_planta',
								registro_id = NEW.id_movimiento,
								val_old = NULL,
								val_new = NEW.responsable_id_responsable_planta,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER movimiento_delete BEFORE DELETE ON movimiento
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'fecha_movimiento',
								registro_id = OLD.id_movimiento,
								val_old = OLD.fecha_movimiento,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'tipo_movimiento_idtipo_movimiento',
								registro_id = OLD.id_movimiento,
								val_old = OLD.tipo_movimiento_idtipo_movimiento,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'bien_id_bien',
								registro_id = OLD.id_movimiento,
								val_old = OLD.bien_id_bien,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'oficina_id_oficina',
								registro_id = OLD.id_movimiento,
								val_old = OLD.oficina_id_oficina,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'ubicacion_id_ubicacion',
								registro_id = OLD.id_movimiento,
								val_old = OLD.ubicacion_id_ubicacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'estado_bien',
								registro_id = OLD.id_movimiento,
								val_old = OLD.estado_bien,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'observacion',
								registro_id = OLD.id_movimiento,
								val_old = OLD.observacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'usuario_alta',
								registro_id = OLD.id_movimiento,
								val_old = OLD.usuario_alta,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'fecha_alta',
								registro_id = OLD.id_movimiento,
								val_old = OLD.fecha_alta,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'fecha_baja',
								registro_id = OLD.id_movimiento,
								val_old = OLD.fecha_baja,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'responsable_id_responsable_func',
								registro_id = OLD.id_movimiento,
								val_old = OLD.responsable_id_responsable_func,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'movimiento',
								campo = 'responsable_id_responsable_planta',
								registro_id = OLD.id_movimiento,
								val_old = OLD.responsable_id_responsable_planta,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER oficina_update BEFORE UPDATE ON oficina
							FOR EACH ROW
							BEGIN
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
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER oficina_insert AFTER INSERT ON oficina
							FOR EACH ROW
							BEGIN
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
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER oficina_delete BEFORE DELETE ON oficina
							FOR EACH ROW
							BEGIN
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
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER prestamo_update BEFORE UPDATE ON prestamo
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.movimiento_id_movimiento <=> NEW.movimiento_id_movimiento) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'prestamo',
										campo = 'movimiento_id_movimiento',
										registro_id = NEW.id_prestamo,
										val_old = OLD.movimiento_id_movimiento,
										val_new = NEW.movimiento_id_movimiento,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_prestamo <=> NEW.fecha_prestamo) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'prestamo',
										campo = 'fecha_prestamo',
										registro_id = NEW.id_prestamo,
										val_old = OLD.fecha_prestamo,
										val_new = NEW.fecha_prestamo,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_estimada_devolucion <=> NEW.fecha_estimada_devolucion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'prestamo',
										campo = 'fecha_estimada_devolucion',
										registro_id = NEW.id_prestamo,
										val_old = OLD.fecha_estimada_devolucion,
										val_new = NEW.fecha_estimada_devolucion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.condicion_bi_prestado <=> NEW.condicion_bi_prestado) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'prestamo',
										campo = 'condicion_bi_prestado',
										registro_id = NEW.id_prestamo,
										val_old = OLD.condicion_bi_prestado,
										val_new = NEW.condicion_bi_prestado,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.apenom_quien_entrego <=> NEW.apenom_quien_entrego) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'prestamo',
										campo = 'apenom_quien_entrego',
										registro_id = NEW.id_prestamo,
										val_old = OLD.apenom_quien_entrego,
										val_new = NEW.apenom_quien_entrego,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.apenom_receptor_firmante <=> NEW.apenom_receptor_firmante) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'prestamo',
										campo = 'apenom_receptor_firmante',
										registro_id = NEW.id_prestamo,
										val_old = OLD.apenom_receptor_firmante,
										val_new = NEW.apenom_receptor_firmante,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.observacion <=> NEW.observacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'prestamo',
										campo = 'observacion',
										registro_id = NEW.id_prestamo,
										val_old = OLD.observacion,
										val_new = NEW.observacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_baja <=> NEW.fecha_baja) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'prestamo',
										campo = 'fecha_baja',
										registro_id = NEW.id_prestamo,
										val_old = OLD.fecha_baja,
										val_new = NEW.fecha_baja,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER prestamo_insert AFTER INSERT ON prestamo
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'prestamo',
								campo = 'movimiento_id_movimiento',
								registro_id = NEW.id_prestamo,
								val_old = NULL,
								val_new = NEW.movimiento_id_movimiento,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'prestamo',
								campo = 'fecha_prestamo',
								registro_id = NEW.id_prestamo,
								val_old = NULL,
								val_new = NEW.fecha_prestamo,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'prestamo',
								campo = 'fecha_estimada_devolucion',
								registro_id = NEW.id_prestamo,
								val_old = NULL,
								val_new = NEW.fecha_estimada_devolucion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'prestamo',
								campo = 'condicion_bi_prestado',
								registro_id = NEW.id_prestamo,
								val_old = NULL,
								val_new = NEW.condicion_bi_prestado,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'prestamo',
								campo = 'apenom_quien_entrego',
								registro_id = NEW.id_prestamo,
								val_old = NULL,
								val_new = NEW.apenom_quien_entrego,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'prestamo',
								campo = 'apenom_receptor_firmante',
								registro_id = NEW.id_prestamo,
								val_old = NULL,
								val_new = NEW.apenom_receptor_firmante,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'prestamo',
								campo = 'observacion',
								registro_id = NEW.id_prestamo,
								val_old = NULL,
								val_new = NEW.observacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'prestamo',
								campo = 'fecha_baja',
								registro_id = NEW.id_prestamo,
								val_old = NULL,
								val_new = NEW.fecha_baja,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER prestamo_delete BEFORE DELETE ON prestamo
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'prestamo',
								campo = 'movimiento_id_movimiento',
								registro_id = OLD.id_prestamo,
								val_old = OLD.movimiento_id_movimiento,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'prestamo',
								campo = 'fecha_prestamo',
								registro_id = OLD.id_prestamo,
								val_old = OLD.fecha_prestamo,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'prestamo',
								campo = 'fecha_estimada_devolucion',
								registro_id = OLD.id_prestamo,
								val_old = OLD.fecha_estimada_devolucion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'prestamo',
								campo = 'condicion_bi_prestado',
								registro_id = OLD.id_prestamo,
								val_old = OLD.condicion_bi_prestado,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'prestamo',
								campo = 'apenom_quien_entrego',
								registro_id = OLD.id_prestamo,
								val_old = OLD.apenom_quien_entrego,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'prestamo',
								campo = 'apenom_receptor_firmante',
								registro_id = OLD.id_prestamo,
								val_old = OLD.apenom_receptor_firmante,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'prestamo',
								campo = 'observacion',
								registro_id = OLD.id_prestamo,
								val_old = OLD.observacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'prestamo',
								campo = 'fecha_baja',
								registro_id = OLD.id_prestamo,
								val_old = OLD.fecha_baja,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER proveedor_update BEFORE UPDATE ON proveedor
							FOR EACH ROW
							BEGIN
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
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER proveedor_insert AFTER INSERT ON proveedor
							FOR EACH ROW
							BEGIN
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
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER proveedor_delete BEFORE DELETE ON proveedor
							FOR EACH ROW
							BEGIN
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
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER rama_update BEFORE UPDATE ON rama
							FOR EACH ROW
							BEGIN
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
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER rama_insert AFTER INSERT ON rama
							FOR EACH ROW
							BEGIN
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
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER rama_delete BEFORE DELETE ON rama
							FOR EACH ROW
							BEGIN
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
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER reparador_update BEFORE UPDATE ON reparador
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.reparador <=> NEW.reparador) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'reparador',
										campo = 'reparador',
										registro_id = NEW.id_reparador,
										val_old = OLD.reparador,
										val_new = NEW.reparador,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.domicilio_reparador <=> NEW.domicilio_reparador) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'reparador',
										campo = 'domicilio_reparador',
										registro_id = NEW.id_reparador,
										val_old = OLD.domicilio_reparador,
										val_new = NEW.domicilio_reparador,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.contacto_reparador <=> NEW.contacto_reparador) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'reparador',
										campo = 'contacto_reparador',
										registro_id = NEW.id_reparador,
										val_old = OLD.contacto_reparador,
										val_new = NEW.contacto_reparador,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.telefono_reparador <=> NEW.telefono_reparador) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'reparador',
										campo = 'telefono_reparador',
										registro_id = NEW.id_reparador,
										val_old = OLD.telefono_reparador,
										val_new = NEW.telefono_reparador,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.email_reparador <=> NEW.email_reparador) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'reparador',
										campo = 'email_reparador',
										registro_id = NEW.id_reparador,
										val_old = OLD.email_reparador,
										val_new = NEW.email_reparador,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER reparador_insert AFTER INSERT ON reparador
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'reparador',
								campo = 'reparador',
								registro_id = NEW.id_reparador,
								val_old = NULL,
								val_new = NEW.reparador,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'reparador',
								campo = 'domicilio_reparador',
								registro_id = NEW.id_reparador,
								val_old = NULL,
								val_new = NEW.domicilio_reparador,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'reparador',
								campo = 'contacto_reparador',
								registro_id = NEW.id_reparador,
								val_old = NULL,
								val_new = NEW.contacto_reparador,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'reparador',
								campo = 'telefono_reparador',
								registro_id = NEW.id_reparador,
								val_old = NULL,
								val_new = NEW.telefono_reparador,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'reparador',
								campo = 'email_reparador',
								registro_id = NEW.id_reparador,
								val_old = NULL,
								val_new = NEW.email_reparador,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER reparador_delete BEFORE DELETE ON reparador
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'reparador',
								campo = 'reparador',
								registro_id = OLD.id_reparador,
								val_old = OLD.reparador,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'reparador',
								campo = 'domicilio_reparador',
								registro_id = OLD.id_reparador,
								val_old = OLD.domicilio_reparador,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'reparador',
								campo = 'contacto_reparador',
								registro_id = OLD.id_reparador,
								val_old = OLD.contacto_reparador,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'reparador',
								campo = 'telefono_reparador',
								registro_id = OLD.id_reparador,
								val_old = OLD.telefono_reparador,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'reparador',
								campo = 'email_reparador',
								registro_id = OLD.id_reparador,
								val_old = OLD.email_reparador,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER responsable_update BEFORE UPDATE ON responsable
							FOR EACH ROW
							BEGIN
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
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER responsable_insert AFTER INSERT ON responsable
							FOR EACH ROW
							BEGIN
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
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER responsable_delete BEFORE DELETE ON responsable
							FOR EACH ROW
							BEGIN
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
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER responsable_area_update BEFORE UPDATE ON responsable_area
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.responsable_id_responsable <=> NEW.responsable_id_responsable) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'responsable_area',
										campo = 'responsable_id_responsable',
										registro_id = NEW.id_responsable_area,
										val_old = OLD.responsable_id_responsable,
										val_new = NEW.responsable_id_responsable,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.area <=> NEW.area) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'responsable_area',
										campo = 'area',
										registro_id = NEW.id_responsable_area,
										val_old = OLD.area,
										val_new = NEW.area,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.cargo <=> NEW.cargo) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'responsable_area',
										campo = 'cargo',
										registro_id = NEW.id_responsable_area,
										val_old = OLD.cargo,
										val_new = NEW.cargo,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_baja <=> NEW.fecha_baja) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'responsable_area',
										campo = 'fecha_baja',
										registro_id = NEW.id_responsable_area,
										val_old = OLD.fecha_baja,
										val_new = NEW.fecha_baja,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER responsable_area_insert AFTER INSERT ON responsable_area
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'responsable_area',
								campo = 'responsable_id_responsable',
								registro_id = NEW.id_responsable_area,
								val_old = NULL,
								val_new = NEW.responsable_id_responsable,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'responsable_area',
								campo = 'area',
								registro_id = NEW.id_responsable_area,
								val_old = NULL,
								val_new = NEW.area,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'responsable_area',
								campo = 'cargo',
								registro_id = NEW.id_responsable_area,
								val_old = NULL,
								val_new = NEW.cargo,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'responsable_area',
								campo = 'fecha_baja',
								registro_id = NEW.id_responsable_area,
								val_old = NULL,
								val_new = NEW.fecha_baja,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER responsable_area_delete BEFORE DELETE ON responsable_area
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'responsable_area',
								campo = 'responsable_id_responsable',
								registro_id = OLD.id_responsable_area,
								val_old = OLD.responsable_id_responsable,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'responsable_area',
								campo = 'area',
								registro_id = OLD.id_responsable_area,
								val_old = OLD.area,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'responsable_area',
								campo = 'cargo',
								registro_id = OLD.id_responsable_area,
								val_old = OLD.cargo,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'responsable_area',
								campo = 'fecha_baja',
								registro_id = OLD.id_responsable_area,
								val_old = OLD.fecha_baja,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER retorno_bi_reparado_update BEFORE UPDATE ON retorno_bi_reparado
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.fecha_retorno <=> NEW.fecha_retorno) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'retorno_bi_reparado',
										campo = 'fecha_retorno',
										registro_id = NEW.id_retorno_bi_reparado,
										val_old = OLD.fecha_retorno,
										val_new = NEW.fecha_retorno,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.apenom_responsable_entrega <=> NEW.apenom_responsable_entrega) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'retorno_bi_reparado',
										campo = 'apenom_responsable_entrega',
										registro_id = NEW.id_retorno_bi_reparado,
										val_old = OLD.apenom_responsable_entrega,
										val_new = NEW.apenom_responsable_entrega,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.apenom_receptor_firmante <=> NEW.apenom_receptor_firmante) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'retorno_bi_reparado',
										campo = 'apenom_receptor_firmante',
										registro_id = NEW.id_retorno_bi_reparado,
										val_old = OLD.apenom_receptor_firmante,
										val_new = NEW.apenom_receptor_firmante,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.observacion <=> NEW.observacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'retorno_bi_reparado',
										campo = 'observacion',
										registro_id = NEW.id_retorno_bi_reparado,
										val_old = OLD.observacion,
										val_new = NEW.observacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.movimiento_id_movimiento <=> NEW.movimiento_id_movimiento) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'retorno_bi_reparado',
										campo = 'movimiento_id_movimiento',
										registro_id = NEW.id_retorno_bi_reparado,
										val_old = OLD.movimiento_id_movimiento,
										val_new = NEW.movimiento_id_movimiento,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.bi_daniado_id_bi_daniado <=> NEW.bi_daniado_id_bi_daniado) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'retorno_bi_reparado',
										campo = 'bi_daniado_id_bi_daniado',
										registro_id = NEW.id_retorno_bi_reparado,
										val_old = OLD.bi_daniado_id_bi_daniado,
										val_new = NEW.bi_daniado_id_bi_daniado,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_baja <=> NEW.fecha_baja) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'retorno_bi_reparado',
										campo = 'fecha_baja',
										registro_id = NEW.id_retorno_bi_reparado,
										val_old = OLD.fecha_baja,
										val_new = NEW.fecha_baja,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER retorno_bi_reparado_insert AFTER INSERT ON retorno_bi_reparado
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'retorno_bi_reparado',
								campo = 'fecha_retorno',
								registro_id = NEW.id_retorno_bi_reparado,
								val_old = NULL,
								val_new = NEW.fecha_retorno,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'retorno_bi_reparado',
								campo = 'apenom_responsable_entrega',
								registro_id = NEW.id_retorno_bi_reparado,
								val_old = NULL,
								val_new = NEW.apenom_responsable_entrega,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'retorno_bi_reparado',
								campo = 'apenom_receptor_firmante',
								registro_id = NEW.id_retorno_bi_reparado,
								val_old = NULL,
								val_new = NEW.apenom_receptor_firmante,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'retorno_bi_reparado',
								campo = 'observacion',
								registro_id = NEW.id_retorno_bi_reparado,
								val_old = NULL,
								val_new = NEW.observacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'retorno_bi_reparado',
								campo = 'movimiento_id_movimiento',
								registro_id = NEW.id_retorno_bi_reparado,
								val_old = NULL,
								val_new = NEW.movimiento_id_movimiento,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'retorno_bi_reparado',
								campo = 'bi_daniado_id_bi_daniado',
								registro_id = NEW.id_retorno_bi_reparado,
								val_old = NULL,
								val_new = NEW.bi_daniado_id_bi_daniado,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'retorno_bi_reparado',
								campo = 'fecha_baja',
								registro_id = NEW.id_retorno_bi_reparado,
								val_old = NULL,
								val_new = NEW.fecha_baja,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER retorno_bi_reparado_delete BEFORE DELETE ON retorno_bi_reparado
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'retorno_bi_reparado',
								campo = 'fecha_retorno',
								registro_id = OLD.id_retorno_bi_reparado,
								val_old = OLD.fecha_retorno,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'retorno_bi_reparado',
								campo = 'apenom_responsable_entrega',
								registro_id = OLD.id_retorno_bi_reparado,
								val_old = OLD.apenom_responsable_entrega,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'retorno_bi_reparado',
								campo = 'apenom_receptor_firmante',
								registro_id = OLD.id_retorno_bi_reparado,
								val_old = OLD.apenom_receptor_firmante,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'retorno_bi_reparado',
								campo = 'observacion',
								registro_id = OLD.id_retorno_bi_reparado,
								val_old = OLD.observacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'retorno_bi_reparado',
								campo = 'movimiento_id_movimiento',
								registro_id = OLD.id_retorno_bi_reparado,
								val_old = OLD.movimiento_id_movimiento,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'retorno_bi_reparado',
								campo = 'bi_daniado_id_bi_daniado',
								registro_id = OLD.id_retorno_bi_reparado,
								val_old = OLD.bi_daniado_id_bi_daniado,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'retorno_bi_reparado',
								campo = 'fecha_baja',
								registro_id = OLD.id_retorno_bi_reparado,
								val_old = OLD.fecha_baja,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER rol_update BEFORE UPDATE ON rol
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.rol_descripcion <=> NEW.rol_descripcion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'rol',
										campo = 'rol_descripcion',
										registro_id = NEW.idrol,
										val_old = OLD.rol_descripcion,
										val_new = NEW.rol_descripcion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER rol_insert AFTER INSERT ON rol
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'rol',
								campo = 'rol_descripcion',
								registro_id = NEW.idrol,
								val_old = NULL,
								val_new = NEW.rol_descripcion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER rol_delete BEFORE DELETE ON rol
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'rol',
								campo = 'rol_descripcion',
								registro_id = OLD.idrol,
								val_old = OLD.rol_descripcion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER stock_update BEFORE UPDATE ON stock
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.fecha_stock <=> NEW.fecha_stock) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'stock',
										campo = 'fecha_stock',
										registro_id = NEW.id_stock,
										val_old = OLD.fecha_stock,
										val_new = NEW.fecha_stock,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.stock_administrativo <=> NEW.stock_administrativo) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'stock',
										campo = 'stock_administrativo',
										registro_id = NEW.id_stock,
										val_old = OLD.stock_administrativo,
										val_new = NEW.stock_administrativo,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.stock_fisico <=> NEW.stock_fisico) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'stock',
										campo = 'stock_fisico',
										registro_id = NEW.id_stock,
										val_old = OLD.stock_fisico,
										val_new = NEW.stock_fisico,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.stock_minimo <=> NEW.stock_minimo) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'stock',
										campo = 'stock_minimo',
										registro_id = NEW.id_stock,
										val_old = OLD.stock_minimo,
										val_new = NEW.stock_minimo,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_actualizacion <=> NEW.fecha_actualizacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'stock',
										campo = 'fecha_actualizacion',
										registro_id = NEW.id_stock,
										val_old = OLD.fecha_actualizacion,
										val_new = NEW.fecha_actualizacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.rama_id_rama <=> NEW.rama_id_rama) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'stock',
										campo = 'rama_id_rama',
										registro_id = NEW.id_stock,
										val_old = OLD.rama_id_rama,
										val_new = NEW.rama_id_rama,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.stock_id_stock <=> NEW.stock_id_stock) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'stock',
										campo = 'stock_id_stock',
										registro_id = NEW.id_stock,
										val_old = OLD.stock_id_stock,
										val_new = NEW.stock_id_stock,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.user_id <=> NEW.user_id) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'stock',
										campo = 'user_id',
										registro_id = NEW.id_stock,
										val_old = OLD.user_id,
										val_new = NEW.user_id,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.responsable_id_responsable <=> NEW.responsable_id_responsable) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'stock',
										campo = 'responsable_id_responsable',
										registro_id = NEW.id_stock,
										val_old = OLD.responsable_id_responsable,
										val_new = NEW.responsable_id_responsable,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER stock_insert AFTER INSERT ON stock
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'fecha_stock',
								registro_id = NEW.id_stock,
								val_old = NULL,
								val_new = NEW.fecha_stock,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'stock_administrativo',
								registro_id = NEW.id_stock,
								val_old = NULL,
								val_new = NEW.stock_administrativo,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'stock_fisico',
								registro_id = NEW.id_stock,
								val_old = NULL,
								val_new = NEW.stock_fisico,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'stock_minimo',
								registro_id = NEW.id_stock,
								val_old = NULL,
								val_new = NEW.stock_minimo,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'fecha_actualizacion',
								registro_id = NEW.id_stock,
								val_old = NULL,
								val_new = NEW.fecha_actualizacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'rama_id_rama',
								registro_id = NEW.id_stock,
								val_old = NULL,
								val_new = NEW.rama_id_rama,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'stock_id_stock',
								registro_id = NEW.id_stock,
								val_old = NULL,
								val_new = NEW.stock_id_stock,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'user_id',
								registro_id = NEW.id_stock,
								val_old = NULL,
								val_new = NEW.user_id,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'responsable_id_responsable',
								registro_id = NEW.id_stock,
								val_old = NULL,
								val_new = NEW.responsable_id_responsable,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER stock_delete BEFORE DELETE ON stock
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'fecha_stock',
								registro_id = OLD.id_stock,
								val_old = OLD.fecha_stock,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'stock_administrativo',
								registro_id = OLD.id_stock,
								val_old = OLD.stock_administrativo,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'stock_fisico',
								registro_id = OLD.id_stock,
								val_old = OLD.stock_fisico,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'stock_minimo',
								registro_id = OLD.id_stock,
								val_old = OLD.stock_minimo,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'fecha_actualizacion',
								registro_id = OLD.id_stock,
								val_old = OLD.fecha_actualizacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'rama_id_rama',
								registro_id = OLD.id_stock,
								val_old = OLD.rama_id_rama,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'stock_id_stock',
								registro_id = OLD.id_stock,
								val_old = OLD.stock_id_stock,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'user_id',
								registro_id = OLD.id_stock,
								val_old = OLD.user_id,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'stock',
								campo = 'responsable_id_responsable',
								registro_id = OLD.id_stock,
								val_old = OLD.responsable_id_responsable,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER tipo_update BEFORE UPDATE ON tipo
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.nombre_tipo <=> NEW.nombre_tipo) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'tipo',
										campo = 'nombre_tipo',
										registro_id = NEW.id_tipo,
										val_old = OLD.nombre_tipo,
										val_new = NEW.nombre_tipo,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.clasificacion <=> NEW.clasificacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'tipo',
										campo = 'clasificacion',
										registro_id = NEW.id_tipo,
										val_old = OLD.clasificacion,
										val_new = NEW.clasificacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER tipo_insert AFTER INSERT ON tipo
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'tipo',
								campo = 'nombre_tipo',
								registro_id = NEW.id_tipo,
								val_old = NULL,
								val_new = NEW.nombre_tipo,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'tipo',
								campo = 'clasificacion',
								registro_id = NEW.id_tipo,
								val_old = NULL,
								val_new = NEW.clasificacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER tipo_delete BEFORE DELETE ON tipo
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'tipo',
								campo = 'nombre_tipo',
								registro_id = OLD.id_tipo,
								val_old = OLD.nombre_tipo,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'tipo',
								campo = 'clasificacion',
								registro_id = OLD.id_tipo,
								val_old = OLD.clasificacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER tipo_adquisicion_update BEFORE UPDATE ON tipo_adquisicion
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.tipo_adquisicion <=> NEW.tipo_adquisicion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'tipo_adquisicion',
										campo = 'tipo_adquisicion',
										registro_id = NEW.idtipo_adquisicion,
										val_old = OLD.tipo_adquisicion,
										val_new = NEW.tipo_adquisicion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER tipo_adquisicion_insert AFTER INSERT ON tipo_adquisicion
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'tipo_adquisicion',
								campo = 'tipo_adquisicion',
								registro_id = NEW.idtipo_adquisicion,
								val_old = NULL,
								val_new = NEW.tipo_adquisicion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER tipo_adquisicion_delete BEFORE DELETE ON tipo_adquisicion
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'tipo_adquisicion',
								campo = 'tipo_adquisicion',
								registro_id = OLD.idtipo_adquisicion,
								val_old = OLD.tipo_adquisicion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER tipo_movimiento_update BEFORE UPDATE ON tipo_movimiento
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.movimiento <=> NEW.movimiento) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'tipo_movimiento',
										campo = 'movimiento',
										registro_id = NEW.idtipo_movimiento,
										val_old = OLD.movimiento,
										val_new = NEW.movimiento,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER tipo_movimiento_insert AFTER INSERT ON tipo_movimiento
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'tipo_movimiento',
								campo = 'movimiento',
								registro_id = NEW.idtipo_movimiento,
								val_old = NULL,
								val_new = NEW.movimiento,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER tipo_movimiento_delete BEFORE DELETE ON tipo_movimiento
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'tipo_movimiento',
								campo = 'movimiento',
								registro_id = OLD.idtipo_movimiento,
								val_old = OLD.movimiento,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER ubicacion_update BEFORE UPDATE ON ubicacion
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.calle <=> NEW.calle) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'ubicacion',
										campo = 'calle',
										registro_id = NEW.id_ubicacion,
										val_old = OLD.calle,
										val_new = NEW.calle,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.nro_ <=> NEW.nro_) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'ubicacion',
										campo = 'nro_',
										registro_id = NEW.id_ubicacion,
										val_old = OLD.nro_,
										val_new = NEW.nro_,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.observacion <=> NEW.observacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'ubicacion',
										campo = 'observacion',
										registro_id = NEW.id_ubicacion,
										val_old = OLD.observacion,
										val_new = NEW.observacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.localidad_id <=> NEW.localidad_id) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'ubicacion',
										campo = 'localidad_id',
										registro_id = NEW.id_ubicacion,
										val_old = OLD.localidad_id,
										val_new = NEW.localidad_id,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER ubicacion_insert AFTER INSERT ON ubicacion
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ubicacion',
								campo = 'calle',
								registro_id = NEW.id_ubicacion,
								val_old = NULL,
								val_new = NEW.calle,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ubicacion',
								campo = 'nro_',
								registro_id = NEW.id_ubicacion,
								val_old = NULL,
								val_new = NEW.nro_,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ubicacion',
								campo = 'observacion',
								registro_id = NEW.id_ubicacion,
								val_old = NULL,
								val_new = NEW.observacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ubicacion',
								campo = 'localidad_id',
								registro_id = NEW.id_ubicacion,
								val_old = NULL,
								val_new = NEW.localidad_id,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER ubicacion_delete BEFORE DELETE ON ubicacion
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ubicacion',
								campo = 'calle',
								registro_id = OLD.id_ubicacion,
								val_old = OLD.calle,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ubicacion',
								campo = 'nro_',
								registro_id = OLD.id_ubicacion,
								val_old = OLD.nro_,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ubicacion',
								campo = 'observacion',
								registro_id = OLD.id_ubicacion,
								val_old = OLD.observacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'ubicacion',
								campo = 'localidad_id',
								registro_id = OLD.id_ubicacion,
								val_old = OLD.localidad_id,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER user_update BEFORE UPDATE ON user
							FOR EACH ROW
							BEGIN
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
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER user_insert AFTER INSERT ON user
							FOR EACH ROW
							BEGIN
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
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER user_delete BEFORE DELETE ON user
							FOR EACH ROW
							BEGIN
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
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER user_rol_update BEFORE UPDATE ON user_rol
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER user_rol_insert AFTER INSERT ON user_rol
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER user_rol_delete BEFORE DELETE ON user_rol
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER usuario_update BEFORE UPDATE ON usuario
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'UPDATE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							IF !(OLD.apenom_usuario <=> NEW.apenom_usuario) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'usuario',
										campo = 'apenom_usuario',
										registro_id = NEW.id_usuario,
										val_old = OLD.apenom_usuario,
										val_new = NEW.apenom_usuario,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.observacion <=> NEW.observacion) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'usuario',
										campo = 'observacion',
										registro_id = NEW.id_usuario,
										val_old = OLD.observacion,
										val_new = NEW.observacion,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.fecha_baja <=> NEW.fecha_baja) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'usuario',
										campo = 'fecha_baja',
										registro_id = NEW.id_usuario,
										val_old = OLD.fecha_baja,
										val_new = NEW.fecha_baja,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;IF !(OLD.movimiento_id_movimiento <=> NEW.movimiento_id_movimiento) THEN
								INSERT INTO inventario_auditoria SET
										accion = @accion,
										tabla = 'usuario',
										campo = 'movimiento_id_movimiento',
										registro_id = NEW.id_usuario,
										val_old = OLD.movimiento_id_movimiento,
										val_new = NEW.movimiento_id_movimiento,
										usuario = @user_name,
										dir_ip = @dir_ip_cliente,
										marca =  @marca;
								END IF;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER usuario_insert AFTER INSERT ON usuario
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'INSERT';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'usuario',
								campo = 'apenom_usuario',
								registro_id = NEW.id_usuario,
								val_old = NULL,
								val_new = NEW.apenom_usuario,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'usuario',
								campo = 'observacion',
								registro_id = NEW.id_usuario,
								val_old = NULL,
								val_new = NEW.observacion,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'usuario',
								campo = 'fecha_baja',
								registro_id = NEW.id_usuario,
								val_old = NULL,
								val_new = NEW.fecha_baja,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'usuario',
								campo = 'movimiento_id_movimiento',
								registro_id = NEW.id_usuario,
								val_old = NULL,
								val_new = NEW.movimiento_id_movimiento,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
DELIMITER $$

							CREATE TRIGGER usuario_delete BEFORE DELETE ON usuario
							FOR EACH ROW
							BEGIN
								SET @marca = NOW();
								SET @accion = 'DELETE';
								SET @user_name = IF(@user_name is null,SUBSTRING_INDEX(USER(),'@',1),@user_name);
								SET @dir_ip_cliente = IF(@dir_ip_cliente is null,SUBSTRING_INDEX(USER(),'@',-1),@dir_ip_cliente);
							INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'usuario',
								campo = 'apenom_usuario',
								registro_id = OLD.id_usuario,
								val_old = OLD.apenom_usuario,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'usuario',
								campo = 'observacion',
								registro_id = OLD.id_usuario,
								val_old = OLD.observacion,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'usuario',
								campo = 'fecha_baja',
								registro_id = OLD.id_usuario,
								val_old = OLD.fecha_baja,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;INSERT INTO inventario_auditoria SET
								accion = @accion,
								tabla = 'usuario',
								campo = 'movimiento_id_movimiento',
								registro_id = OLD.id_usuario,
								val_old = OLD.movimiento_id_movimiento,
								val_new = NULL,
								usuario = @user_name,
								dir_ip = @dir_ip_cliente,
								marca =  @marca;END;
$$
DELIMITER ;
