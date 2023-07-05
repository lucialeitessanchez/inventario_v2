/*EXPORTAR A CVS*/

/*TIPO*/
SELECT id id_tipo,nombreTipo nombre_tipo,idClasificacion clasificacion FROM `tipo` WHERE id>19 


/*RAMA*/
SELECT id id_rama,nombreRama rama,'sd' unidad_medida,null sub_clasificacion,
id_tipo tipo_id_tipo FROM `rama` WHERE id>57


