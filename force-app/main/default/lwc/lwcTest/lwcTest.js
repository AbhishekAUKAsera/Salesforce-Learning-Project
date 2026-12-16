import { api, LightningElement, wire } from 'lwc';
import { getRecord, getFieldValue } from 'lightning/uiRecordApi';
import { loadScript, loadStyle } from 'lightning/platformResourceLoader';
import LEAFLET from '@salesforce/resourceUrl/leaflet';
import LATITUDE from '@salesforce/schema/Account.Latitude__c';
import LONGITUDE from '@salesforce/schema/Account.Longitude__c';
const fields = [LATITUDE, LONGITUDE];

export default class AccountMap extends LightningElement {
    @api recordId;
    @api height;
    @api objectApiName;
    @wire(getRecord, { recordId: '$recordId', fields })
    account;

    get latitude() {return getFieldValue(this.account.data, LATITUDE);}
    get longitude() {return getFieldValue(this.account.data, LONGITUDE);}

    renderedCallback() {
        this.template.querySelector('div').style.height = `${this.height}px`;
    }
		
    connectedCallback() {
        Promise.all([
            loadStyle(this, LEAFLET + '/leaflet.css'),
            loadScript(this, LEAFLET + '/leaflet.js'),
        ]).then(() => {
            this.draw();
        });
    }

    draw() {
        let container = this.template.querySelector('div');
        let position = [this.latitude, this.longitude];
        let map = L.map(container, { scrollWheelZoom: false }).setView(position, 11);
    
        L.tileLayer('https://api.mapbox.com/styles/v1/{id}/tiles/{z}/{x}/{y}?access_token={accessToken}', {
            attribution: 'Map data &copy; <a href="https://www.openstreetmap.org/">OpenStreetMap</a> contributors, <a href="https://creativecommons.org/licenses/by-sa/2.0/">CC-BY-SA</a>, Imagery © <a href="https://www.mapbox.com/">Mapbox</a>',
            tileSize: 512,
            maxZoom: 18,
            zoomOffset: -1,
            id: 'mapbox/streets-v11',
            accessToken: 'ENTER YOUR ACCESS TOKEN HERE'
        }).addTo(map);

        let marker = L.marker(position).addTo(map);
    }
}