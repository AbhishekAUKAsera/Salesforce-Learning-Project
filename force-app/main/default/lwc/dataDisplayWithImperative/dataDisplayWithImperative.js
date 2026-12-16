import { LightningElement, track } from 'lwc';
import getAccounts from '@salesforce/apex/AccountController.getAccountRecordsList';

export default class DataDisplayWithImperative extends LightningElement 
{
    @track accountRecords;
    @track errors;
    @track columns = [{label : 'Name', fieldName : 'Name', type: 'text'},
    {label: 'Industry', fieldName: 'Industry', type: 'text'},];
    //whenever we want to display something at the time of loading of component we will use connectedcallback..
    //imperatively loding the method..
    connectedCallback(){            
        getAccounts() //whenever we are calling getAccounts method it returns the Promise..       
            .then(result =>{
                this.accountRecords = result;
            })           
            .catch(error =>{
                this.errors = error;
            });       
    }
}