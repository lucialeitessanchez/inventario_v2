/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Other/SQLTemplate.sql to edit this template
 */
/**
 * Author:  veronica
 * Created: 29 jun. 2023
 */

SELECT id_bien,codigo,nro_serie,nro_sari,nombre_tipo,rama,descripcion_observacion
tipo_movimiento_idtipo_movimiento,movimiento.oficina_id_oficina, nombre_oficina,
movimiento.ubicacion_id_ubicacion, concat (calle,'',nro_) ubicacion,
movimiento.observacion,responsable_id_responsable_func,rf.nombre,
responsable_id_responsable_planta,rp.nombre
from bien 
inner join rama on id_rama=rama_id_rama
inner join tipo on id_tipo=tipo_id_tipo
inner join movimiento on ultimo_id_movimiento=id_movimiento
left join ubicacion on id_ubicacion=ubicacion_id_ubicacion
inner join oficina on id_oficina=oficina_id_oficina
inner join responsable rf on rf.id_responsable=responsable_id_responsable_func
inner join responsable rp on rp.id_responsable=responsable_id_responsable_planta

where rama_id_rama in (6,7,8,12) and bien.fecha_baja    is null
