import { api, LightningElement } from 'lwc';
import { CloseActionScreenEvent } from 'lightning/actions';
export default class QuickContact extends LightningElement {

    isSpinner = false;

    @api 
    invoke(){
        this.isSpinner = true;
        window.console.log('inside method');
        window.alert('Please Alert Some Text');
    }

    closeAction(){
        this.dispatchEvent(new CloseActionScreenEvent());
    }
}