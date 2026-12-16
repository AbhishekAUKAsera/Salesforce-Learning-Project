import { LightningElement, track } from 'lwc';

export default class NavigationMenu extends LightningElement 
{
    @track subItem= true;
    @track datafetch;
    @track nameValue;
    @track labelValue;
    @track descriptionValue;

    getData(event){
        console.log('Event Data in navigationMenu ' + JSON.stringify(event.detail));
        this.nameValue  = event.detail.name;
        this.labelValue  = event.detail.label;
        this.descriptionValue = event.detail.description;
        console.log('nameValue in navigationMenu: ' + this.nameValue);
        console.log('labelValue in navigationMenu: ' + this.labelValue);
        console.log('descriptionValue in navigationMenu: ' + this.descriptionValue);
    }
    displaySubItem(event){
        this.datafetch = event.currentTarget.dataset.id;
        console.log('datafetch in navigationMenu ' + this.datafetch);
    }
}