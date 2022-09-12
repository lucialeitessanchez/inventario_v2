import { Controller } from '@hotwired/stimulus';
TomSelect = window.TomSelect = require('tom-select');
import Routing from '../../../vendor/friendsofsymfony/jsrouting-bundle/Resources/public/js/router.min.js';
const routes = require('../../../public/js/fos_js_routes.json');
//const jsonld = require('jsonld');

import 'tom-select/dist/css/tom-select.bootstrap5.css';
//https://coolrequest.dev/2021/11/25/replace_select2.html
//import 'tom-select/dist/css/tom-select.css';

Routing.setRoutingData(routes);

//const nodeDocumentLoader = jsonld.documentLoaders.node();

export default class extends Controller {
    static targets = [ "limpiarValue", "tipo", "rama" ]

    connect() {
        console.log('Stimulus connect!');
    }

    disconnect () {
        //this.cleave.destroy()
    }

    limpiar() {
        this.limpiarValueTargets.forEach(element => { element.value = ''; });
        this.limpiarTemas();
    }

    changeCurso() {
        this.limpiarTemas();

        if (this.tipo.value != '' ) {
            let url_tema = Routing.generate('api_rama_coleccion'); //LA URL A LA QUE LLAMO
            url_tema += '?curso='+this.tipo.value;
            console.log(url_tema);
           
            fetch(url_tema,{
                            headers: {
                                'Content-Type': 'application/json',
                            },
                            credentials: 'same-origin'
                        })
                .then(response => {
                                //console.log(expanded);
                                return response.json();
                                //console.log(response.json());
                            
                            })
                .then(data => {
                                //const expanded = jsonld.expand(data,{credentials: 'same-origin'});
                                //console.log(expanded);
                                //console.log(data);
                                //console.log(data["hydra:totalItems"]);

                                if (data["hydra:totalItems"] > 0)
                                    this.actualizarRama(data["hydra:member"]);
                    
                            });
        }
    }

    actualizarRama(ramas) {
        //console.log(temas);
        ramas.forEach((rama) => {
            //console.log(tema);
            const option = document.createElement("option");
            option.value = rama.idRama;
            option.innerHTML = rama.rama;
            this.temaTarget.appendChild(option); //aca va a agregar
        });
    }

    limpiarTemas() {
        this.temaTarget.length = 0; //como no quiero que salga nada, le pongo 0, si quiero ver la primer opcion pongo 1 
    }

}
