import { LightningElement } from 'lwc';
import getContactDetails from '@salesforce/apex/contactPromiseController.getContactDetails';

export default class LwcPromise extends LightningElement 
{
    connectedCallback()
    {
        this.getContactDetailsApex('0035g00000FxsKhAAJ');
    }
    getContactDetailsApex(contactId)
    {
        getContactDetails({
            recordId : contactId
        })
        .then((result) =>{
            console.log(result);
        })
        .catch((error) => {
            console.log(error);
        })
        .finally(() =>{
            console.log('FINALLY BLOCK');
        })
    }
}