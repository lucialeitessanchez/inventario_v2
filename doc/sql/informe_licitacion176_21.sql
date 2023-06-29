/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Other/SQLTemplate.sql to edit this template
 */
/**
 * Author:  veronica
 * Created: 28 jun. 2023
 */

SELECT a.licitacion,concat(c.calle,' ', c.numero),a.codigo,a.descripcion,
tipo.idClasificacion,a.id_tipo,nombreTipo,nombreRama,a.id_rama,
a.id_responsable,b.nombre,b.dni
 FROM `bien`a
inner join responsable b on a.id_responsable=b.id
inner join ubicacion c on a.id_ubicacion=c.id 
inner join rama on a.id_rama=rama.id
inner join tipo on a.id_tipo=tipo.id
where tipo.idClasificacion='BI'
ORDER BY concat(c.calle,' ', c.numero)