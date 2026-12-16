import { LightningElement } from 'lwc';
import ID_FIELD from '@salesforce/schema/Account.Id';
import NAME_FIELD from '@salesforce/schema/Account.Name';
import { updateRecord } from 'lightning/uiRecordApi';

export default class UpdateRecordWithoutApex extends LightningElement {
    
    idValue;
    nameValue;

    handleIdChange(event){
        this.idValue = event.target.value;
    }
    handleNameChange(event){
        this.nameValue = event.target.value;
    }
    handleUpdateAccount(){
        const fields = {};
        fields[ID_FIELD.fieldApiName] = this.idValue;
        fields[NAME_FIELD.fieldApiName] = this.nameValue;
        console.log('FIELDS ' + JSON.stringify(fields));

        const recordInput = {fields};
        console.log('RECORD INPUT ' + JSON.stringify(recordInput));
        updateRecord(recordInput)
          .then(result => {
                console.log('RESULT AFTER UPDATION ' + JSON.stringify(result));
          })
          .catch(error => {
            console.error('ERROR ON UPDATION  ' + JSON.stringify(error));
          })
    }
}