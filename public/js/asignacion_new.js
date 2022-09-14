$(document).ready(function () {

    //   if ($('#bajar').val() == 0) {
    //     $('#div_baja').hide();
    //   $('#div_btnbaja').hide();
    //} else {

    //  $('#div_baja').show();
    //  $('#div_btnbaja').show();
    //}

    $('#asignacion_idOficina').change(function () {
        alert("SELECCIONO" + $('#asignacion_idOficina').val());
        let idOficina = $('#asignacion_idOficina').val();
        var url = 'ubicacion/' + idOficina;  //que llame a la url con el id que tiene guardado de la seleccion

        alert("SELECCIONO" + idOficina);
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

    function setUbicacion(dato_ubicacion) {
        $('#ubicacion').empty(); //la vacia
        $('#ubicacion').val(dato_ubicacion);

    }

});


// =======================================================================

