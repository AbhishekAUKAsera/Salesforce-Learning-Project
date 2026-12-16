import { LightningElement, api } from 'lwc';
import {FlowNavigationNextEvent} from 'lightning/flowSupport';
import {ShowToastEvent} from 'lightning/platformShowToastEvent';
export default class AccountRecordUpdateComponent extends LightningElement 
{
    @api availableActions = [];
    @api accountRecordId;
    objectApiName='Account';
    fields=['Name', 'Type', 'Industry'];

    handleSuccess(event){
        const evt = new ShowToastEvent({
            title: 'Record Update',
            message: 'Account Record is Updated Successfully',
            variant : 'Success'
        });
        this.dispatchEvent(evt);
        this.handleGoNext();
    }
    handleGoNext(){
        if(this.availableActions.find(action => action === 'NEXT')){
            const navigationNextEvent = new FlowNavigationNextEvent();
            this.dispatchEvent(navigationNextEvent);
        }
    }

}