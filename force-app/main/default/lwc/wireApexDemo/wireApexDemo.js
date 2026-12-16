import { LightningElement, api, wire} from 'lwc';
import {getRecord} from 'lightning/uiRecordApi';
import getContacts from '@salesforce/apex/ContactController.getContacts';

export default class WireApexDemo extends LightningElement {

    @api recordId;
    contacts;
    error;

    @wire(getRecord, {recordId : '$recordId', fields : 'Account.Name'})
    record;

    @wire(getContacts, {accId : '$recordId'})
    contactsss;  //property will have data and error

    @wire(getContacts, {accId : '$recordId'})
    wiredContact({error, data}){
        if(data){
            this.contacts = data;
            this.error = undefined;
        }else if(error){
            this.error = error;
            this.contacts = undefined;
        }
    }

    get name(){
         return this.record.data.fields.Name.value;
    }
}