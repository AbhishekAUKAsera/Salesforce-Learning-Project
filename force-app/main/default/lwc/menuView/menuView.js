import { LightningElement, api, track } from 'lwc';

export default class MenuView extends LightningElement 
{
    @api viewName;
    @track title;
    @track description;

    getSelectedMenus(event){
        console.log('Selected Menus ' + JSON.stringify(event.detail));
        this.title = event.detail.label;
        this.description = event.detail.description;
    }
}