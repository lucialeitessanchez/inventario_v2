$(document).ready(function () {


    /* $('#asignacion_idOficina').change(function () {
     alert("SELECCIONO" + $('#asignacion_idOficina').val());
     let idOficina = $('#asignacion_idOficina').val();
     var url = 'ubicacion/' + idOficina;  //que llame a la url con el id que tiene guardado de la seleccion
     */
    /*
    
$('#idBien').append(new Option('codigo', '355'));
$('#idBien').append(new Option('codigo2', '356'));
*/
//busca todos los codigos de bien activos -->PARA ARMAR COMBO
// ======================================================================
/*
var url = '/buscabien_all';

    fetch(url, {
            method: 'GET',
           // params: JSON.stringify('215'), // data can be `string` or {object}!
            headers: {
                'Content-Type': 'application/json'
            }
        })
                .then(response => response.json())
                .catch(error => console.error('Error:', error))
                .then(response => console.log(response)); // esto me devuelve el cambio de tipo
              //  .then(response => setDatosBien(response)); // esto setea la ubicacion
     * */
 
    });
// =======================================================================
$('#buscar').click(function () {

    var codigo = $('#codigoBien').val();
   // var nro_serie = $('#nro_serie_buscar').val();
   // var nro_sari = $('#nro_sari_buscar').val();
    //saco solo el id
    if (codigo.length !== 0) {
        //busca por codigo de bien
        var arrcodigo = codigo.split('-');
        if (arrcodigo.length < 3) {

            alert("DEBE INGRESAR CODIGO CON FORMATO: 00-00-000 \n\nEj. 01-01-141");
        } else {
            // var idBien=arrcodigo[2];   

            var idBien = arrcodigo[2];
            
            var url = 'buscabien/' + idBien; //que llame a la url con el id que tiene guardado de la seleccion
            var busca = 1;
        }
    }
    
    //var arrcodigo = codigo.split('-');

    //if (arrcodigo.length < 3) {

    //  alert("DEBE INGRESAR CODIGO CON FORMATO: 00-00-000 \n\nEj. 01-01-141");
    //} else {
// var idBien=arrcodigo[2];   

    //  let idBien = arrcodigo[2];

    //   var url = 'buscabien/' + idBien; //que llame a la url con el id que tiene guardado de la seleccion
    // var url = '/buscabien/' + idBien; //que llame a la url con el id que tiene guardado de la seleccion
    // alert(url);
    if (busca == 1) {
       //  let idBien = arrcodigo[2];
        fetch(url, {
            method: 'GET',
            params: JSON.stringify(idBien), // data can be `string` or {object}!
            headers: {
                'Content-Type': 'application/json'
            }
        })
                .then(response => response.json())
                .catch(error => console.error('Error:', error))
                // .then(response => console.log(response)); // esto me devuelve el cambio de tipo
                .then(response => setDatosBien(response)); // esto setea la ubicacion
    }

});

// =======================================================================
function setDatosBien(bien) {
    

    if (typeof bien !== "undefined") {
          if (typeof bien.historico !== "undefined") {
            $('#tabla_componente').append('<tr><td>Fecha</td><td>Tipo</td><td>Resp.Planta</td>\n\
            <td>Resp.Superior</td><td>Oficina</td></tr>');
            $.each(bien.historico, function (index, unMov) {

                $('#tabla_componente').append('<tr><td style="font-size:12px;">' + unMov.fechamov + '</td>\n\
                                                <td>' + unMov.tipomovimiento + ' Nro: ' + unMov.idmovimiento + '</td>\n\
                                                <td>' + unMov.respoplanta + '</td><td>' + unMov.respofunc + '</td><td>' + unMov.oficina + '</td>\n\
                                    </tr>');
            });
        }    
   }
}
// =======================================================================



// DOMContentLoaded  end