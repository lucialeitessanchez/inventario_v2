$(document).ready(function () {

    $('.eliminarRenglon').click(eliminarRenglon);
    $('#detalle_factura_importeUnitario').change(calcular);
});

function eliminarRenglon(e)
{
    //var url = $(this).data('url');
    var url = $(this).data('url');
    //var url = url_aux.substring(0, url_aux.length - 3);
    //var idrenglon = $(this).data('id');

    //alert(idFactura);

//alert(url);
    let baja = confirm("¿Va a eliminar el renglón de la Factura?");

    if (baja) {

        window.location.href = url;
    }

}

function calcular() {
    var cantidad = $('#detalle_factura_cantidad').val();
    var importeUni = $('#detalle_factura_importeUnitario').val();
    var totFactura = Number.parseFloat($('#totF').val());
    var totalRenglones = $('#totalRenglones').val();

    var subtotal = cantidad * importeUni;
    // $('#subtotal').val(subtotal);
    var totalNuevo = Number.parseFloat(totalRenglones) + Number.parseFloat(subtotal);

 //   alert(subtotal);
 //   alert(totalRenglones);
 //   alert(totalNuevo);
 //   alert(totFactura);
    if (totalNuevo > totFactura) {
        alert("ATENCION! Supera total de la factura. Verifique");
        $('#guardar').attr('disabled', true);
        return;
    } else {
   //     alert('habilitar guardar');
        $('#subtotal').val(subtotal);
        $('#guardar').attr('disabled', false);
    }

}
// DOMContentLoaded  end