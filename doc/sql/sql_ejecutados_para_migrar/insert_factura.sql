PROCEDIMIENTO:
1)Exporto los datos como sql 
2)Ejecuto los insert directo en la base -> primero el de detalle
3)Retoco los insert para cabecera antes de ejecutarlos

4)Actualizo los datos que falten

1)
/*DETALLE*/
SELECT descripcion,
montoUnitario importe_unitario,
0 cantidad,
numeroFactura observacion,
id cabecera_factura_id_cabecera_factura,
null fecha_baja
FROM `factura` WHERE 1 

/*CABECERA - ya en bd migyd_inventario*/ 
SELECT observacion nro_factura,now() fecha_factura,0 importe_total,
'MIGRADO' observacion,1 proveedor_id_proveedor,'vvazquez' usuario_alta,
NOW() fecha_alta,null fecha_baja 
FROM `detalle_factura` WHERE 1 group by observacion

/*ACTUALIZAR DATOS CABECERA FACTURA*/

-->fecha y proveedor
update `cabecera_factura` 
inner join factura b on nro_factura=b.numeroFactura 
set fecha_factura=b.fecha, proveedor_id_proveedor=b.id_proveedor 
WHERE 1

-->cabecera_factura_id_cabecera_factura en detalle_factura
update detalle_factura 
inner join cabecera_factura on nro_factura like detalle_factura.observacion 
set cabecera_factura_id_cabecera_factura=id_cabecera_factura 
WHERE 1 