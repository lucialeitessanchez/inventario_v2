SELECT * FROM `movimiento` 
left join asignacion on id_movimiento=movimiento_id_movimiento 
WHERE `tipo_movimiento_idtipo_movimiento`=2 and idasignacion is null 