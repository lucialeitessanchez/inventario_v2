$(document).ready(function () {


    $('#devolucion_idOficina').change(function () {

        let idOficina = $('#devolucion_idOficina').val();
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
    $('#devolucion_idResponsable').change(function () {

        let idResponsable = $('#devolucion_idResponsable').val();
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

$('#devolucion_buscar').click(function () {

    var idPrestamo = $('#idPrestamo').val();


    if (idPrestamo.length === 0) {

        alert("DEBE INGRESAR NRO de COMPROBANTE DE Préstamo");
    } else {
// var idBien=arrcodigo[2];   

        //  let idMovimiento = arrcodigo[2];

        var url = 'buscacomprobante/' + idPrestamo; //que llame a la url con el id que tiene guardado de la seleccion

        fetch(url, {
            method: 'GET',
            params: JSON.stringify(idPrestamo), // data can be `string` or {object}!
            headers: {
                'Content-Type': 'application/json'
            }
        })
                .then(response => response.json())
                .catch(error => console.error('Error:', error))
                // .then(response => console.log(response)); // esto me devuelve el cambio de tipo
                .then(response => setDatosMovimiento(response)); // esto setea la ubicacion
    }
});

// =======================================================================
function setDatosBien(bien) {

    if (typeof bien !== "undefined") {
        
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
        alert("NO SE ENCONTRARON DATOS CON ESE CODIGO DE BIEN. VERIFIQUE");
    }
}
// =======================================================================


function setDatosMovimiento(movimiento) {

    if (typeof movimiento !== "undefined" && movimiento.tipo_mov==3) {
        
        $('#codigo').val(movimiento.codigo);
        $('#tipo').val(movimiento.tipo);
        $('#rama').val(movimiento.rama);
        $('#marca').val(movimiento.marca);
        $('#modelo').val(movimiento.modelo);
        $('#color').val(movimiento.color);
        $('#nro_serie').val(movimiento.nroserie);
        $('#nro_imei').val(movimiento.nroimei);
        $('#nro_sari').val(movimiento.nrosari);
        $texto = movimiento.descripcion + " " + movimiento.detalle;
        $('#descripcion_observacion').val($texto);
        
        $('#movimiento').val(movimiento.tipo_mov + ' - ' + movimiento.movimiento);
        $('#fechaPrestamo').val(movimiento.fecha_mov);
        $('#fechaEstimadaDevolucion').val(movimiento.fecha_devolucion);
        $('#responsableplanta').val(movimiento.responsableplanta);
        $('#oficina').val(movimiento.oficina);
        $('#apenomQuienEntrego').val(movimiento.quienentrego);
/*
        $('#completar_prestamo_apenomReceptorFirmante').val(movimiento.quienrecibio);
        //alert(movimiento.quienrecibio.length);

        if (typeof movimiento.quienrecibio !== "undefined") {

            $('#completar_prestamo_apenomReceptorFirmante').attr("disabled", true);

        } else {
            $('#completar_prestamo_apenomReceptorFirmante').attr("disabled", false)
        }*/
        //}
    } else {
        alert("NO SE ENCONTRARON DATOS CON ESE NRO DE COMPROBANTE DE PRÉSTAMO. VERIFIQUE");
    }
}
// =======================================================================

// DOMContentLoaded  end