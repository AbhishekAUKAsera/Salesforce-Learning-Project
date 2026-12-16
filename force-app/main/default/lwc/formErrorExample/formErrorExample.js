import { LightningElement, api } from 'lwc';
import {ShowToastEvent} from 'lightning/platformShowToastEvent';

export default class FormErrorExample extends LightningElement 
{
    @api recordId;

    handleError(event)
    {
        console.log(event.detail);
        this.dispatchEvent(
            new ShowToastEvent({
                title : 'Error Creating Record',
                message : event.detail.output.fieldErrors,
                variant : 'error',
            }),
        );
    }
}