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
    static targets = [ "limpiarValue", "curso", "tema" ]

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

        if (this.cursoTarget.value != '' ) {
            let url_tema = Routing.generate('api_temas_get_collection');
            url_tema += '?curso='+this.cursoTarget.value;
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
                                    this.actualizarTema(data["hydra:member"]);
                    
                            });
        }
    }

    actualizarTema(temas) {
        //console.log(temas);
        temas.forEach((tema) => {
            //console.log(tema);
            const option = document.createElement("option");
            option.value = tema.temaId;
            option.innerHTML = tema.temaNombre;
            this.temaTarget.appendChild(option);
        });
    }

    limpiarTemas() {
        this.temaTarget.length = 1;
    }

}
