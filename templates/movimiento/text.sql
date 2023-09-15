/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Other/SQLTemplate.sql to edit this template
 */
/**
 * Author:  veronica
 * Created: 21 oct. 2022
 */

                <td>{{ movimiento.bienIdBien.nroSerie }}</td>
                <td>{{ movimiento.bienIdBien.nroSari }}</td>
                <td>{{ movimiento.bienIdBien.nroImei }}</td>
                <td>{{ movimiento.bienIdBien.marca }}</td>
                <td>{{ movimiento.bienIdBien.modelo }}</td>
                <td>{{ movimiento.bienIdBien.estado }}</td>
                <td>{{ movimiento.bienIdBien.color }}</td>
                <td>{{ movimiento.bienIdBien.descripcionObservacion }}</td>
                {#<td>{{ bien.nroLicitacion }}</td>
                <td>{{ bien.expteLicitacion }}</td>
                <td>{{ bien.nroResolucionComlicitacion }}</td>
                <td>{{ bien.nroGestionDirecta }}</td>
                <td>{{ bien.expteGestionDirecta }}</td>
                <td>{{ bien.nroResolucionCompdirecta }}</td>#}
                <td>{{ movimiento.bienIdBien.observacion }}</td>
              <td>usuario alta</td>
                <td>{{ movimiento.bienIdBien.fechaAlta ? movimiento.bienIdBien.fechaAlta|date('Y-m-d H:i:s') : '' }}</td>
                <td>{{ movimiento.bienIdBien.fechaBaja ? movimiento.bienIdBien.fechaBaja|date('Y-m-d H:i:s') : '' }}</td>
               {#<td>{{ bien.ultimoIdMovimiento }}</td>#}
                <td>
                    <a href="{{ path('app_bien_show', {'idBien': movimiento.bienIdBien}) }}">Ver más</a>
                    <a href="{{ path('app_bien_edit', {'idBien': movimiento.bienIdBien}) }}">Editar</a>
                </td>-->