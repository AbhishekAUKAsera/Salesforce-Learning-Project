import { LightningElement, api} from 'lwc';
import {CloseActionScreenEvent} from 'lightning/actions';

export default class ScreenAction extends LightningElement {
    @api recordId;

    closeAction(){
        this.dispatchEvent(new CloseActionScreenEvent());
    }
}