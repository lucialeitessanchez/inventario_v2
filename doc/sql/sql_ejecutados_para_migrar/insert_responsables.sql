/*levanta los responsables de 209*/
SELECT id id_responsable,nombre,dni,funcionario,cargo,0 area_id_area,
0 oficina_id_oficina,null fecha_baja 
FROM `responsable` where 1

/*busco los responsables que no estan para agregarlos*/
SELECT id_responsable,nombre,dni,funcionario,cargo,oficina_id_oficina,
fecha_baja,area_id_area,9 user_id 
FROM `responsable_209`a left join responsable b on a.dni=b.dni WHERE b.dni is null 



SELECT id id_responsable,nombre,dni,funcionario,cargo,idArea area_id_area,
idOficina oficina_id_oficina,null fecha_baja 
FROM `responsable` where 1

update movimiento inner join bien_209 on id=bien_id_bien 
set movimiento.ubicacion_id_ubicacion=id_ubicacion
where 1


select ubicacion_id_ubicacion,id_movimiento,responsable.nombre,
responsable_id_responsable_planta,movimiento.oficina_id_oficina,
responsable.oficina_id_oficina from movimiento
inner join responsable on responsable_id_responsable_planta=id_responsable


update movimiento
inner join responsable on responsable_id_responsable_planta=id_responsable
set movimiento.oficina_id_oficina=responsable.oficina_id_oficina where id_movimiento=460