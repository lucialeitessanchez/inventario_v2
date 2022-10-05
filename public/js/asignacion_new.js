$(document).ready(function () {
 /////// Prevent closing from click inside dropdown
  document.querySelectorAll('.dropdown-menu').forEach(function(element){
    element.addEventListener('click', function (e) {
      e.stopPropagation();
    });
  });

   // make it as accordion for smaller screens
  if (window.innerWidth < 992) {
    // close all inner dropdowns when parent is closed
    document.querySelectorAll('.navbar .dropdown').forEach(function(everydropdown){
      everydropdown.addEventListener('hidden.bs.dropdown', function () {
        // after dropdown is hidden, then find all submenus
          this.querySelectorAll('.megasubmenu').forEach(function(everysubmenu){
            // hide every submenu as well
            everysubmenu.style.display = 'none';
          });
      })
    });

    document.querySelectorAll('.has-submenu a').forEach(function(element){
      element.addEventListener('click', function (e) {
          let nextEl = this.nextElementSibling;
          if(nextEl && nextEl.classList.contains('megasubmenu')) {	
            // prevent opening link if link needs to open dropdown
            e.preventDefault();
            if(nextEl.style.display == 'block'){
              nextEl.style.display = 'none';
            } else {
              nextEl.style.display = 'block';
            }
          }
      });
    }) // end foreach
  }
  // end if innerWidth
}); 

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
    $('#asignacion_idResponsable').change(function () {
        alert("SELECCIONO" + $('#asignacion_idResponsable').val());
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
$('#asignacion_buscar').click(function () {

// alert($('#codigoBien').val());
    var codigo = $('#codigoBien').val();
    //saco solo el id
    var arrcodigo = codigo.split('-');
    console.log(arrcodigo[2]);
    if (arrcodigo.length < 3) {

        alert("DEBE INGRESAR CODIGO CON FORMATO: 00-00-000 \n\nEj. 01-01-141");
    } else {
// var idBien=arrcodigo[2];   

        let idBien = arrcodigo[2];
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
        if (typeof bien.historico !== "undefined") {
            $.each(bien.historico, function (index, unMov) {

                $('#tabla_componente').append('<tr><td style="font-size:12px;">' + unMov.fechamov + '</td>\n\
                                                <td>' + unMov.tipomovimiento + '</td>\n\
                                                <td>' + unMov.oficina + '</td><td>' + unMov.ubicacion + '</td>\n\
                                    </tr>');
            });
        }
    } else {
        alert("NO SE ENCONTRARON DATOS CON ESE CODIGO DE BIEN. VERIFIQUE");
    }
}
// =======================================================================

 
// DOMContentLoaded  end