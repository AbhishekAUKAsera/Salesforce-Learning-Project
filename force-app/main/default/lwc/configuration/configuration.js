import { LightningElement, track} from 'lwc';

export default class Configuration extends LightningElement 
{
    @track nameValue;
    @track descriptionValue;
    @track displayData;

    handleMenuSelect(event){
        console.log('Event Data in navigationMenu ' + JSON.stringify(event.detail));
        this.nameValue  = event.detail.name;
        this.descriptionValue = event.detail.description;
        if(this.nameValue !== '' || this.nameValue != null){
            this.displayData = true;
        }
    
    }
}