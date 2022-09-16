$(document).ready(function () {

<<<<<<< HEAD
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
=======
    $('#asignacion_buscar').click(function () {

        alert($('#codigoBien').val());
        let idBien = $('#codigoBien').val();
        var url = 'buscabien/' + idBien;  //que llame a la url con el id que tiene guardado de la seleccion
alert(url);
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

    });

    $('#asignacion_idOficina').change(function () {

        let idOficina = $('#asignacion_idOficina').val();
        var url = 'ubicacion/' + idOficina;  //que llame a la url con el id que tiene guardado de la seleccion

>>>>>>> feature/menu_principal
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

<<<<<<< HEAD
=======
    function setDatosBien(bien) {
        // $('#ubicacion').empty(); //la vacia
        // $('#ubicacion').val(dato_ubicacion);

    }

>>>>>>> feature/menu_principal
    function setUbicacion(dato_ubicacion) {
        $('#ubicacion').empty(); //la vacia
        $('#ubicacion').val(dato_ubicacion);

    }
<<<<<<< HEAD

});


=======
});

$('#asignacion_agregar').click(function () {

    alert("click");

});
>>>>>>> feature/menu_principal
// =======================================================================

