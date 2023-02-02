SELECT nombreRama,nombreTipo,marca as fecha_alta  FROM 
`GestionBienes_auditoria` 
inner join rama on rama.id=registro_id
inner join tipo on (tipo.id=val_new and campo='id_tipo')
WHERE accion="INSERT" and tabla="rama" and marca like "2023-01-12%" 
ORDER BY nombreRama

