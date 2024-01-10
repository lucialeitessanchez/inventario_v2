SELECT codigo,ultimo_id_movimiento,id_movimiento,
tipo_movimiento_idtipo_movimiento,nombre_tipo,rama, descripcion_observacion,calle,nro_

FROM `bien` a 
inner join rama on id_rama=a.rama_id_rama
inner join tipo on id_tipo=rama.tipo_id_tipo
inner join movimiento b on ultimo_id_movimiento=id_movimiento 
inner join ubicacion on b.ubicacion_id_ubicacion=id_ubicacion
WHERE tipo_movimiento_idtipo_movimiento=5

----------------------------------------------------------------------
inner join responsable on b.responsable_id_responsable_planta
inner join ubicacion on b.ubicacion_id_ubicacion=id_ubicacion