import { LightningElement } from 'lwc';
import {createRecord} from 'lightning/uiRecordApi';
import ACCOUNT_OBJECT from '@salesforce/schema/Account';
import NAME_FIELD from '@salesforce/schema/Account.Name';

export default class CreateRecordWithoutApex extends LightningElement {
    accountId;
    name='';

    handleNameChange(event){
        this.name = event.target.value;
        console.log('NAME ' + JSON.stringify(this.name));
    }
    handleCreateAccount(event){
        const fields ={};
        fields[NAME_FIELD.fieldApiName] = this.name;
        console.log('FIELDS ' + JSON.stringify(fields));    

        const recordInput = {apiName : ACCOUNT_OBJECT.objectApiName, fields};

        createRecord(recordInput)
        .then(account => {
            console.log('ACCOUNT ' + JSON.stringify(account));
            this.accountId = account.id;
        })
        .catch(error => {
            console.error('ERROR IN CATCH ' + JSON.stringify(error));
        })

    }
}