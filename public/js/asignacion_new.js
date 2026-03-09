$(document).ready(function () {


    /* $('#asignacion_idOficina').change(function () {
     alert("SELECCIONO" + $('#asignacion_idOficina').val());
     let idOficina = $('#asignacion_idOficina').val();
     var url = 'ubicacion/' + idOficina;  //que llame a la url con el id que tiene guardado de la seleccion
     */


    $('#asignacion_idOficina').change(function () {
        //  alert("SELECCIONO" + $('#asignacion_idOficina').val());
        let idOficina = $('#asignacion_idOficina').val();
        var url = 'ubicacion/' + idOficina; //que llame a la url con el id que tiene guardado de la seleccion


        fetch(url, {
            method: 'GET',
            params: JSON.stringify(idOficina), // data can be `string` or {object}!
            headers: {
                'Content-Type': 'application/json'
            }
        })
                .then(response => response.json())
                .catch(error => console.error('Error:', error))
                // .then(response => console.log(response)); // esto me devuelve el cambio de tipo
                .then(response => setUbicacion(response)); // esto setea la ubicacion
    });
// =======================================================================
    $('#asignacion_idResponsable').change(function () {
        //   alert("SELECCIONO" + $('#asignacion_idResponsable').val());
        let idResponsable = $('#asignacion_idResponsable').val();
        var url = 'dni/' + idResponsable; //que llame a la url con el id que tiene guardado de la seleccion


        fetch(url, {
            method: 'GET',
            params: JSON.stringify(idResponsable), // data can be `string` or {object}!
            headers: {
                'Content-Type': 'application/json'
            }
        })
                .then(response => response.json())
                .catch(error => console.error('Error:', error))
                // .then(response => console.log(response)); // esto me devuelve el cambio de tipo
                .then(response => setDni(response)); // esto setea la ubicacion
    });

});
// =======================================================================
function setUbicacion(dato_ubicacion) {
    $('#ubicacion').empty(); //la vacia
    $('#ubicacion').val(dato_ubicacion);
}

// =======================================================================
function setDni(dato_dni) {
    $('#dni_responsable').empty(); //la vacia
    $('#dni_responsable').val(dato_dni);
}

// =======================================================================
$('#asignacion_agregar').click(function () {
    var usuarioasig = $('#usuario').val();
    //var lista_usuarios = $('#lista_usuarios').val();
    if (usuarioasig.length != 0) {
        if ($('#lista_usuario').val().length == 0) {
            $('#lista_usuario').val(usuarioasig);
            $(".inner").append("<li style='margin-left: 15px;'>" + usuarioasig + "</li>");
        } else {
            $('#lista_usuario').val($('#lista_usuario').val() + "," + usuarioasig);
            $(".inner").append("<li style='margin-left: 15px;'>" + usuarioasig + "</li>");
        }
    }
    $('#usuario').val('');
});

// =======================================================================

// =======================================================================
$('#asignacion_buscar').click(function () {

    var codigo = $('#codigoBien').val();
    var nro_serie = $('#nro_serie_buscar').val();
    var nro_sari = $('#nro_sari_buscar').val();
    //saco solo el id
    if (codigo.length !== 0) {
        //busca por codigo de bien
        var arrcodigo = codigo.split('-');
        if (arrcodigo.length < 3) {
            Swal.fire("DEBE INGRESAR CODIGO CON FORMATO: 00-00-000 \n\nEj. 01-01-141");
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
    
//tipo de movimientos no validos para ser asignado
var tiposNoValidos=[3,5,6,9,10,12];
    if (typeof bien !== "undefined" && (!tiposNoValidos.includes(bien.ult_mov.idtipomovimiento))) {
        
        $('#tipo').val(bien.tipo);
        $('#rama').val(bien.rama);
        $('#marca').val(bien.marca);
        $('#modelo').val(bien.modelo);
        $('#color').val(bien.color);
        $('#nro_serie').val(bien.nro_serie);
        $('#nro_imei').val(bien.nro_imei);
        $('#nro_sari').val(bien.nro_sari);
        $texto = bien.descripcion_observacion + " - " + bien.estado;
        $('#descripcion_observacion').val($texto);
        $('#tabla_componente').empty();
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
    } else {
        Swal.fire("NO SE ENCONTRARON DATOS CON ESE CODIGO DE BIEN ó NO ESTA DISPONIBLE PARA SU ASIGNACIÓN. VERIFIQUE");
        //alert("NO SE ENCONTRARON DATOS CON ESE CODIGO DE BIEN ó NO ESTA DISPONIBLE PARA SU ASIGNACIÓN. VERIFIQUE");
    }
}
// =======================================================================


// DOMContentLoaded  end