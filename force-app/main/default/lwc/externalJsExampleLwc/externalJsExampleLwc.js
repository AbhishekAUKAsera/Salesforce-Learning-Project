import {LightningElement} from 'lwc';
import bootstrap from '@salesforce/resourceUrl/bootstrap';
import jquery from '@salesforce/resourceUrl/jqueryagain';
import { loadStyle, loadScript } from 'lightning/platformResourceLoader';

export default class ExternalJsExampleLwc extends LightningElement {
    renderedCallback() {
        Promise.all([
            loadScript(this, bootstrap + '/bootstrap-4.5.2-dist/js/bootstrap.js'),
            loadScript(this, jquery),
            loadStyle(this, bootstrap + '/bootstrap-4.5.2-dist/css/bootstrap.css')
        ])
            .then(() => {
                console.log("All scripts and CSS are loaded. perform any initialization function.")
            })
            .catch(error => {
                console.log("failed to load the scripts");
            });
    }
}