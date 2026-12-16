import { LightningElement, wire, track} from 'lwc';
import getAccountWithContact from '@salesforce/apex/AccountWrapperDemo1.getAccountWithContact';

export default class LwcWrapperDemo extends LightningElement {

    @track combinedData;
    @track accountRecord;
    @track associatedContacts;
    
    @wire (getAccountWithContact) wiredData({data, error}){
        if(data){
            this.combinedData = data;
            console.log('Combined Data '  + JSON.stringify(this.combinedData));
            for(let i = 0; i < data.length; i++){
                this.accountRecord = data[i].accRecord;
                console.log('Account record ' + JSON.stringify(this.accountRecord));
                this.associatedContacts = data[i].accRecord.Contacts;
                console.log('Associated Contacts ' + JSON.stringify(this.associatedContacts));
            }
        }
        if(error){
            console.log(error);
        }
    }

}