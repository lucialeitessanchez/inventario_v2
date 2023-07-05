/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Other/SQLTemplate.sql to edit this template
 */
/**
 * Author:  veronica
 * Created: 22 ago. 2022
 */
/*busco proveedores del 209, por localidad 
los voy guardando como csv y los voy insertando en migyd_inventario*/
//santafe
select id,cuil,nombre,direccion,0 telefono,email,organismo_publico,322 localidad_id,null fecha_baja 
from proveedor where localidad='santa fe'

//rosario
select id,cuil,nombre,direccion,0 telefono,email,organismo_publico,284 localidad_id,null fecha_baja 
from proveedor where localidad='rosario'

//buenos aires
select id,cuil,nombre,direccion,0 telefono,email,organismo_publico,385 localidad_id,null fecha_baja 
from proveedor where localidad ='Buenos Aires'

//lavallol
select id,cuil,nombre,direccion,0 telefono,email,organismo_publico,386 localidad_id,null fecha_baja 
from proveedor where localidad ='LLAVALLOL'

//coronda
select id,cuil,nombre,direccion,0 telefono,email,organismo_publico,97 localidad_id,null fecha_baja 
from proveedor where localidad ='Coronda'

//reconquista
select id,cuil,nombre,direccion,0 telefono,email,organismo_publico,278 localidad_id,null fecha_baja 
from proveedor where localidad ='Reconquista'

//maximo paz
select id,cuil,nombre,direccion,0 telefono,email,organismo_publico,226 localidad_id,null fecha_baja 
from proveedor where localidad ='maximo paz'

//VILLA GOBERNADOR GALVEZ
select id,cuil,nombre,direccion,0 telefono,email,organismo_publico,368 localidad_id,null fecha_baja 
from proveedor where localidad ='VILLA GOBERNADOR GALVEZ'


/*

----------
select id,cuil,nombre,direccion,0 telefono,email,organismo_publico,0 localidad_id,localidad,null fecha_baja 
from proveedor where localidad not in ('rosario','santa fe')
-------------------------------------------------------------------------------------
SELECT proveedor.id id_proveedor,proveedor.nombre,cuil,direccion,'' telefono,email,
organismo_publico,cod_ase localidad_id, null fecha_baja 
FROM `proveedor`  
left join migyd_inventario.localidad  on nom_agl =proveedor.localidad 
WHERE 1

SOLO LOS DE SANTA FE Y ROSARIO
SELECT proveedor.id id_proveedor,proveedor.nombre,cuil,direccion,'' telefono,email,organismo_publico,
cod_ase localidad_id,null fecha_baja,sistema_inventario.localidad.nom_agl
FROM `proveedor` 
left join sistema_inventario.localidad  on nomb_agl =proveedor.localidad 
WHERE proveedor.localidad in ('Santa Fe','Rosario')


20-09-22: saco los proveedores de sistema_inventario para completar la tabla
SELECT proveedor.id id_proveedor,proveedor.nombre,cuil,direccion,'' telefono,email,0 organismo_publico,
id localidad_id,null fecha_baja
FROM `proveedor` 
left join sistema_inventario.localidad  on sistema_inventario.localidad.localidad =proveedor.localidad 
WHERE proveedor.localidad in ('Santa Fe','Rosario')
*/