/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Other/SQLTemplate.sql to edit this template
 */
/**
 * Author:  veronica
 * Created: 23 jun. 2023
 */

SELECT concat(calle,'',nro_) ubicacion,area,nombre_oficina
FROM `oficina` 
inner join ubicacion on ubicacion_id_ubicacion=id_ubicacion 
inner join area on area_id_area =id_area
WHERE 1 
order by concat(calle,'',nro_),area,nombre_oficina

/-----------------------------
select id_responsable,nombre,dni,funcionario,oficina_id_oficina,nombre_oficina,
responsable.area_id_area responsable_area,oficina.area_id_area oficina_area,area,ubicacion_id_ubicacion, concat(calle,'',nro_)
 from responsable
inner join oficina on oficina_id_oficina=id_oficina
inner join area on oficina.area_id_area=id_area
inner join ubicacion on ubicacion_id_ubicacion=id_ubicacion

