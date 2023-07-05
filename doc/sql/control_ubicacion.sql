/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Other/SQLTemplate.sql to edit this template
 */
/**
 * Author:  veronica
 * Created: 29 jun. 2023
 */
SELECT id,bien_209.id_ubicacion,oficina_id_oficina,ubicacion_id_ubicacion FROM `bien_209`
inner join bien on id=id_bien
inner join movimiento on bien.ultimo_id_movimiento =id_movimiento
inner join oficina on oficina_id_oficina =id_oficina
inner join ubicacion on ubicacion.id_ubicacion!=movimiento.ubicacion_id_ubicacion
WHERE 1

SELECT id,bien_209.id_ubicacion,movimiento.oficina_id_oficina,movimiento.ubicacion_id_ubicacion,
oficina.ubicacion_id_ubicacion
FROM `bien_209`
inner join bien on id=id_bien
inner join movimiento on bien.ultimo_id_movimiento =id_movimiento
inner join oficina on id_oficina=movimiento.oficina_id_oficina
WHERE 1


select id,codigo,id_ubicacion,id_movimiento,ubicacion_id_ubicacion from bien_209 
inner join movimiento on id=bien_id_bien 

order by id_movimiento desc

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