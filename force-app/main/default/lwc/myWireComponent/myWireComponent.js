import { LightningElement, wire } from 'lwc';
import getContactForJest from '@salesforce/apex/ContactController.getContactForJest';

export default class MyWireComponent extends LightningElement 
{
    @wire(getContactForJest)
    contacts

    renderedCallback(){
        if(this.contacts && this.contacts.data){
            console.log(JSON.stringify(this.contacts.data));
        }
    }
}