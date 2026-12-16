import { LightningElement, track, wire} from 'lwc';
import getAccounts from '@salesforce/apex/AccountController.getAccounts';
import updateAccounts from '@salesforce/apex/AccountController.updateAccounts';
import {ShowToastEvent} from 'lightning/platformShowToastEvent';
import {refreshApex} from '@salesforce/apex';

const COLUMNS = [
    { label: 'Name', fieldName: 'Name', editable: true },
    { label: 'Industry', fieldName: 'Industry', editable: true },
    { label: 'Phone', fieldName: 'Phone', type: 'phone', editable: true }
];

export default class InlineEditingDataTable extends LightningElement {

    @track Accounts = [];
    @track draftValues = [];
    columns = COLUMNS;
    @wire(getAccounts)
    wiredAccounts({data, error}){
        if(data){
            this.Accounts = data;
            console.log('ACCOUNT ' + JSON.stringify(this.Accounts));
        }else if(error){
            console.error(error);
        }
    }

    handleCellChange(event){
        this.draftValues = event.detail.draftValues;
        console.log('DRAFT VALUE ' + JSON.stringify(this.draftValues));
    }

    handleSave(){
        updateAccounts({accountList : this.draftValues})
        .then(() => {
            this.dispatchEvent(new ShowToastEvent({
                title: 'Success',
                message: 'Records updated successfully',
                variant: 'success'
            }));
            this.draftValues = [];
            return refreshApex(this.Accounts);
        })
        .catch(error => {
            console.error('Error updating records: ', error);
        });
    }
}