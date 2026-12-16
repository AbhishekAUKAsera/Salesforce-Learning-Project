import { LightningElement, wire} from 'lwc';
import {getRecord, deleteRecord} from 'lightning/uiRecordApi';
import ACCOUNT_NAME from '@salesforce/schema/Account.Name';
import ACCOUNT_INDUSTRY from '@salesforce/schema/Account.Industry';
import ACCOUNT_PHONE from '@salesforce/schema/Account.Phone';
import ACCOUNT_OWNER from '@salesforce/schema/Account.Owner.Name';

const FIELDS = [ACCOUNT_NAME, ACCOUNT_INDUSTRY, ACCOUNT_PHONE, ACCOUNT_OWNER];

export default class GetAndDeleteRecordWithoutApex extends LightningElement {

    accountDetails;
    accountName;
    industry;
    phone;
    owner;
    accountId;

    @wire(getRecord,{ recordId : '001J100000YojpMIAR', fields: FIELDS})
    wiredAccount({error, data}){
        if(error){
            console.error('ERROR ' + JSON.stringify(error));
        }else if(data){
            this.accountDetails = data;
            console.log('Account Details ' + JSON.stringify(this.accountDetails));
            this.accountId = this.accountDetails.id;
            this.accountName = this.accountDetails.fields.Name.value;
            this.industry = this.accountDetails.fields.Industry.value;
            this.phone = this.accountDetails.fields.Phone.value;
            this.owner = this.accountDetails.fields.Owner.displayValue;
        }
    
    }

    deleteAccount(){
        deleteRecord(this.accountId)
        .then(result => {
            window.alert('Record Deleted Successfully');
        })
        .catch(error => {
            console.error('error ' + JSON.stringify(error));
        })
    }
}