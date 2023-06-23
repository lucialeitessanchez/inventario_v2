/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Other/SQLTemplate.sql to edit this template
 */
/**
 * Author:  veronica
 * Created: 22 ago. 2022
 */

SELECT id id_bien,
fechaAlta, 
codigo,
nro_serie, 
nro_sari,
'' nro_imei,
'' marca,
'' modelo,
estado,
'' color,
descripcion descripcion_observacion,
licitacion nro_licitacion,
'' expte_licitacion,
'1990-01-01' fecha_licitacion,
0 nro_resolucion_compLicitacion,
0 nro_gestion_directa,
null fecha_gestion_directa,
'' expte_gestion_directa,
0 nro_resolucion_compDirecta,
'' iniciador, 
'MIGRADO' observacion,
now() fecha_alta, 
null fecha_baja,
id_factura cabecera_factura_id_cabecera_factura,
id_rama rama_id_rama,
7 tipo_adquisicion_id_adquisicon,
id_proveedor proveedor_id_proveedor,
0 ultimo_id_movimiento,
0 cantidad,
9 user_id
FROM `bien` WHERE 1


--delete con left join ejemplo
DELETE FROM coursework.leadCustomer 
WHERE leadCustomer.customerID NOT IN (
SELECT distinct customerID FROM coursework.flightBooking  where status IN  ('R','H') 
)
AND leadCustomer.customerID = 8;


--insert con left join ejemplo
INSERT INTO [DB_A].[dbo.a_test](a,b,c,d,e) --ADDED A COLUMN
    select p.product_info, p.product_date, p.smth, pr.program_name, pr.program_smth
    FROM [DB_B].dbo.products p LEFT JOIN
         [DB_B].dbo.program pr
         ON p.program_name = pr.product_info;

--inserta en movimiento los bienes que no tenian ningun movimiento (ya en la base migyd_inventario)
INSERT INTO `movimiento` 
(`fecha_movimiento`, 
`tipo_movimiento_idtipo_movimiento`,
 `bien_id_bien`, 
`oficina_id_oficina`, 
`ubicacion_id_ubicacion`, 
`estado_bien`, 
`observacion`,
 `usuario_alta`, 
`fecha_alta`, 
`fecha_baja`, 
`responsable_id_responsable_func`,
`responsable_id_responsable_planta`)
select now(),1,a.id_bien,1,1,'ACTIVO',NULL,'PRUEBA',Now(),null,null,null
FROM `bien` a left join movimiento b on a.id_bien=b.bien_id_bien WHERE b.bien_id_bien is null

-- ahora falta actualizar el ultimo_idMovimiento de bien
UPDATE table_name as P INNER JOIN subproceso as SP ON 
P.idProceso=SP.idProceso set P.grupo="" where P.idUnidadNegocio=3 

--ejecutar esta consulta
UPDATE bien as P INNER JOIN movimiento as SP ON 
P.id_bien=SP.bien_id_bien set P.ultimo_id_movimiento=SP.id_movimiento where P.ultimo_id_movimiento=0


SELECT id_movimiento 
FROM `bien` a inner join movimiento b on a.id_bien=b.bien_id_bien 
WHERE a.ultimo_id_movimiento=0)