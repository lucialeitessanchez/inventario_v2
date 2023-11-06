SELECT tipo_movimiento_idtipo_movimiento, bien_id_bien,concat(tipo_id_tipo,"-",bien.rama_id_rama,"-",bien.id_bien) as codigo,
rama,
bien.descripcion_observacion,nombre 
FROM `movimiento` 
INNER JOIN bien on bien_id_bien=id_bien
inner join responsable on responsable_id_responsable_planta=id_responsable
inner join rama on bien.rama_id_rama=id_rama
inner join tipo on tipo_id_tipo=rama.tipo_id_tipo
where responsable_id_responsable_planta=4 group by bien_id_bien,tipo_movimiento_idtipo_movimiento
ORDER BY `movimiento`.`bien_id_bien` ASC

