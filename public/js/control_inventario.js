$(document).ready(function () {


    $('#btnImprimir').click(function () {
        Swal.fire("imprimir");
         var url = $(this).data('url');
        //window.location.href = '{{ path("app_pdf_filtro_tabla") }}';
        Swal.fire(url);
        window.location.href = url;
    });
// =======================================================================

});


// =======================================================================


// DOMContentLoaded  end