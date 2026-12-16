import { LightningElement, api, wire } from 'lwc';
import { getRecord } from 'lightning/uiRecordApi';

export default class WireWithFunction extends LightningElement {
    @api recordId;
    accounts;
    error;
    @wire(getRecord, {recordId : '$recordId', fields : ['Account.Name'] })
    wiredAccount({data, error}){
        if(data){
            console.log('Getting data from Wire with function ');
            this.accounts = data;
            console.log('Accounts ' + JSON.stringify(this.accounts));
        }
        else if(error){
            this.error = error;
            console.log('##ERRor ' + error.body.message);
        }
    }   
}