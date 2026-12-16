import { LightningElement, track } from 'lwc';
import getContactList from '@salesforce/apex/ContactController1.getContactList';

export default class Connected_Callback_lifeCycle extends LightningElement 
{
    @track Contacts;
    @track error;

    connectedCallback()
    {
        getContactList()
            .then(result => {
                this.Contacts = result;
                this.error = undefined;
            })
            .catch(error =>{
                this.error = error;
                this.Contacts = undefined;
            });
    }
}