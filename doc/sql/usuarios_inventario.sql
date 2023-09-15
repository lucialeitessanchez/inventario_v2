/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Other/SQLTemplate.sql to edit this template
 */
/**
 * Author:  veronica
 * Created: 6 jul. 2023
 */

SELECT id,`username`,`oficina_id_oficina`,nombre_oficina, is_active 
FROM `user` 
left join oficina on oficina_id_oficina=id_oficina 
WHERE is_active =1 