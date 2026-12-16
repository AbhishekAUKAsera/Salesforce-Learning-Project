import { LightningElement } from "lwc";
import {RefreshEvent} from 'lightning/refresh';
import NAME_FIELD from "@salesforce/schema/Contact.Name";
import PHONE_FIELD from "@salesforce/schema/Contact.Phone";
import EMAIL_FIELD from "@salesforce/schema/Contact.Email";
import ACCOUNT_FIELD from "@salesforce/schema/Contact.AccountId";
/*
for refreshAPI to work "Use Lightning Web Security for Lightning web components and Aura components"
must be Enabled in session settings..

Set up -> Session settings -> (check/checked)Use Lightning Web Security for Lightning web components and Aura components then only refresh view Api will work..
*/
export default class RefreshStandardView extends LightningElement {
    nameField = NAME_FIELD;
    phoneField = PHONE_FIELD;
    emailField = EMAIL_FIELD;
    accountField = ACCOUNT_FIELD;

    //usually the method associated with onsuccess receives the Id of the newly created record..
    handleSuccess(event){
        console.log('Contact Created Id - ', event.detail.id);
        //as soon as the event got dispatched all the standard component listen the event and refresh the data..
        this.dispatchEvent(new RefreshEvent());
    }
}