$(document).ready(function () {


    $('#btnImprimir').click(function () {

        Swal.fire("imprimir");
         var url = $(this).data('url');
        Swal.fire(url);
        origin/modulo_stock
        window.location.href = url;
    });
// =======================================================================

});


// =======================================================================


// DOMContentLoaded  end
