$(document).ready(function () {


    $('#btnImprimir').click(function () {
        
     //   alert("imprimir");
         var url = $(this).data('url');
        //window.location.href = '{{ path("app_pdf_filtro_tabla") }}';
       // alert (url);
        window.location.href = url;
    });
// =======================================================================

});


// =======================================================================


// DOMContentLoaded  end