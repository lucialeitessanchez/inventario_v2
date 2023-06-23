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