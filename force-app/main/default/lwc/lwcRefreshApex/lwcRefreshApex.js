import { LightningElement, wire, track } from 'lwc';
import getAccountRecordsList from '@salesforce/apex/AccountController.getAccountRecordsList';
import { deleteRecord } from 'lightning/uiRecordApi';
import { refreshApex } from '@salesforce/apex';

const COLS = [
    {label : 'Name', fieldName : 'Name', type : 'text'},
    {label : 'Stage', fieldName : 'Phone', type : 'text'},
    {label : 'Amount', fieldName : 'Industry', type : 'text'}
];

export default class LwcRefreshApex extends LightningElement 
{
    cols = COLS;
    @track wiredAccountList = [];
    @track accountList = [];
    @track error;
    @track selectedRecord;

    @wire(getAccountRecordsList) accList(result){
        this.wiredAccountList = result;

        if(result.data)
        {
            this.accountList = result.data;
            this.error = undefined;
        }
        else if(result.error)
        {
            this.error = result.error;
            this.accountList = [];
        }
    }

    handelSelection(event)
    {
        if(event.detail.selectedRows.length > 0)
        {
            this.selectedRecord = event.detail.selectedRows[0].Id;
            console.log(this.selectedRecord);
        }
    }

    deleteRecord()
    {
        deleteRecord(this.selectedRecord)
        .then(() => {
            refreshApex(this.wiredAccountList);
        })
        .catch(error =>{
        })
    }
}