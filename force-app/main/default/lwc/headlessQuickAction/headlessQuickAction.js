import { LightningElement, api} from 'lwc';
import {ShowToastEvent} from 'lightning/platformShowToastEvent';

export default class HeadlessQuickAction extends LightningElement {

    @api invoke(){
        const successToast = new ShowToastEvent({
            title : 'Headless Quick Action!!',
            message : 'Headless Quick Action executed successfully',
            variant : 'success'
        });
        this.dispatchEvent(successToast);
    }
}