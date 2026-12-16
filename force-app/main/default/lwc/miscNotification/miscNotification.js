import { LightningElement } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class MiscNotification extends LightningElement 
{
    _title = 'Sample Title';
    message = 'Sample Message';
    variant = 'success';
    variantOptions = [
        {label : 'ERROR', value : 'error'},
        {label : 'WARNING', value : 'warning'},
        {label : 'SUCCESS', value : 'success'},
        {label : 'INFO', value : 'info'},
    ];
    
    titleChange(event)
    {
        this._title = event.target.value;
    }
    messageChange(event)
    {
        this.message = event.target.value;
    }
    variantChange(event)
    {
        this.variant = event.target.value;
    }


    showNotification()
    {
        const evt = new ShowToastEvent({
            title : this._title,
            message : this.message,
            variant : this.variant,
        });
        this.dispatchEvent(evt);
    }
}