SELECT nro_licitacion,id_bien,codigo,nombre_tipo,rama,descripcion_observacion,respo_planta.nombre respoPlanta,respo_func.nombre respoFuncionario  
FROM `bien` 
INNER JOIN movimiento on ultimo_id_movimiento=id_movimiento
inner join rama on bien.rama_id_rama=id_rama
inner join tipo on rama.tipo_id_tipo=id_tipo
inner join responsable as respo_planta on responsable_id_responsable_planta=respo_planta.id_responsable
inner join responsable as respo_func on responsable_id_responsable_func=respo_func.id_responsable
WHERE `nro_licitacion` LIKE '%176/21%' ORDER BY respo_func.nombre,respo_planta.nombre ASC