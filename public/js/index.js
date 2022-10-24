$(document).ready(function () {


        // -------- hide rows -----------------
        document.querySelectorAll('td[name="tdResp"]').forEach((tdClick, i) => {
           tdClick.addEventListener("click", () => { 
               let hideR = document.getElementById (`hideRow${ i + 1 }`); 
               if (hideR.style.display == 'none') hideR.style.display = "table-row" 
               else hideR.style.display = 'none'
            });
        }); 
        // ------------------------- 
        // -------- generar pdf ----------------- 
        let inputVal = '*'; 
        let radioCheck = "*";
        let gpdf = document.getElementById('generarPdf');
  
        gpdf.addEventListener("click", () => { 
           if (inputVal == '') inputVal = '*'
            window.open(`${window.location.href}pdf_bien/${inputVal}/${radioCheck}`);
        });
        
       
        // ------ search box --------------- 
        let input = document.getElementById('searchbox'); 
        let rowsData = Array.prototype.slice.call(document.getElementById("tableData").rows).filter((r,i) => (i % 2) === 0);
       
         input.addEventListener('input', (e) => { 
            inputVal = e.target.value.toUpperCase();
            let matcher = new RegExp (`${inputVal}`);
            rowsData.map((row) => { 
                let description = row.cells[3].innerHTML.toUpperCase() 
                let usuario = row.cells[2].innerHTML.toUpperCase() 
                let lugar = row.cells[4].innerHTML.toUpperCase()

                 switch (radioCheck) { 
                            case 'getResponsable': 
                                if (usuario.match(matcher))
                                row.style.display = "table-row" 
                                else row.style.display = "none"
                            break 
                            case 'getDescripcion': 
                                if (description.match(matcher)) row.style.display = "table-row" 
                                else row.style.display = "none" 
                            break
                            case 'getUbicacion': 
                                if (lugar.match(matcher)) row.style.display = "table-row" 
                                else row.style.display = "none"
                            break 
                            default: 
                            break 
                }   
            })
        })  
               

        // ------ selector ---------------
        document.querySelectorAll('input[name="selectorCampo"]').forEach((elem) => {
           
            elem.addEventListener("change", (e) => { 
                radioCheck = e.target.value;
                input.disabled = false 
                input.placeholder = 'Buscar' 
            }); 
        })
       
     

    
});
    
// =======================================================================


// DOMContentLoaded  end