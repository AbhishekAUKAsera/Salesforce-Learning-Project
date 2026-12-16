import { LightningElement } from 'lwc';
import createRecord from '@salesforce/apex/CreateUpdateRecord.createRecord';

export default class CreateRecordByApex extends LightningElement {
    accountId;
    accountName;
    accountIndustry;

    handleNameChange(event){
        this.accountName = event.target.value;
    }

    handleIndustryChange(event){
        this.accountIndustry = event.target.value;
    }

    onCreateRecord(){
        createRecord({AccountName: this.accountName, AccountIndustry: this.accountIndustry})
        .then(result => {
            console.log('RESULT or List of Account FROM Apex ' + JSON.stringify(result));
            this.accountId = result[0].Id;
        })
        .catch(error => {
            console.error('ERROR ' + JSON.stringify(error));
        })
    }
}