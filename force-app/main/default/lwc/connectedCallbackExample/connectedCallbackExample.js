import { LightningElement, wire, track } from 'lwc';
import getAccountRecordsList from '@salesforce/apex/AccountController.getAccountRecordsList';
const COLS = [
    {label : 'Name', fieldName : 'Name', type : 'text'},
    {label : 'Stage', fieldName : 'Phone', type : 'text'},
    {label : 'Amount', fieldName : 'Industry', type : 'text'}
];

export default class ConnectedCallbackExample extends LightningElement 
{
    cols = COLS;
    isLoading = false; // Initially, the spinner is hidden
    error;
    @track accountList = [];

    connectedCallback()
    {
        this.LoadData();
    }
    async LoadData(){
        this.isLoading = true;
        // Simulate a delay (replace with your actual async operation)
        await new Promise(resolve => setTimeout(resolve, 1000)); // Wait for 1 second

        try{
            this.accountList = await getAccountRecordsList();
            this.isLoading = false;
            this.error = undefined;
        } catch (error) {
            this.accountList = undefined;
            this.error = error;
        }

    }
    /*
    @wire(getAccountRecordsList) fetchAccList({ error, data }){
        if(data){
            //this.isSpinner = false;
            this.accountList = data;
            this.error = undefined;
        }
        else if(error)
        {
            this.error = error;
            this.accountList = undefined;
        }
    }*/
}