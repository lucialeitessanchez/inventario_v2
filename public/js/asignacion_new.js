$(document).ready(function () {


    /* $('#asignacion_idOficina').change(function () {
     alert("SELECCIONO" + $('#asignacion_idOficina').val());
     let idOficina = $('#asignacion_idOficina').val();
     var url = 'ubicacion/' + idOficina;  //que llame a la url con el id que tiene guardado de la seleccion
     */


    $('#asignacion_idOficina').change(function () {
        alert("SELECCIONO" + $('#asignacion_idOficina').val());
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
    function setDatosBien(bien) {
        // $('#ubicacion').empty(); //la vacia
        // $('#ubicacion').val(dato_ubicacion);

    }

    // =======================================================================
    function setUbicacion(dato_ubicacion) {
        $('#ubicacion').empty(); //la vacia
        $('#ubicacion').val(dato_ubicacion);
    }


});

// =======================================================================
$('#asignacion_agregar').click(function () {

    alert("click");
});
// =======================================================================
$('#asignacion_buscar').click(function () {

    alert($('#codigoBien').val());
    let idBien = $('#codigoBien').val();
    var url = 'buscabien/' + idBien; //que llame a la url con el id que tiene guardado de la seleccion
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
