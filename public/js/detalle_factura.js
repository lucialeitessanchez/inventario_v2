$(document).ready(function () {

    $('.eliminarRenglon').click(eliminarRenglon);

});

function eliminarRenglon(e)
{
    //var url = $(this).data('url');
    var url = $(this).data('url');
    //var url = url_aux.substring(0, url_aux.length - 3);
    //var idrenglon = $(this).data('id');
   
    //alert(idFactura);

//alert(url);
    let baja = confirm("¿Va a elimianr el renglón de la Factura?");

    if (baja) {

        window.location.href = url ;
    }

}
// DOMContentLoaded  end