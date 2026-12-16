import { LightningElement, api} from 'lwc';
import updateRecord from '@salesforce/apex/CreateUpdateRecord.updateRecord';

export default class UpdateRecordByApex extends LightningElement {

    @api recordId;
    accountName;
    accountIndustry;

    handleNameChange(event){
        this.accountName = event.target.value;
    }
    handleIndustryChange(event){
        this.accountIndustry = event.target.value;
    }
    onUpdateRecord(){
        updateRecord({accountId:this.recordId, accountName:this.accountName, accountIndustry:this.accountIndustry})
        .then(accountDetails => {
            console.log('Account Details ' + JSON.stringify(accountDetails));
        })
        .catch(error => {
            console.log('Error Details ' + JSON.stringify(error));
        })
    }
}