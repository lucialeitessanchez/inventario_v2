SELECT bien.id, codigo,nro_sari,nombreTipo,nombreRama,descripcion,nombre,cargo as cargo_resp,oficina,
concat(calle," ",numero," ") as ubicacion,fechaAlta
FROM `bien` 
inner join test_inventario.etiquetas_gime on bien.id=idBien
inner join rama on id_rama=rama.id 
inner join tipo on bien.id_tipo=tipo.id 
inner join responsable on id_responsable=responsable.id 
left join ubicacion on id_ubicacion=ubicacion.id
WHERE 1  order by bien.id

