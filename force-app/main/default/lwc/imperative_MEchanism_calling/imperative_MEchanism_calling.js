import { LightningElement, track } from 'lwc';
import getAccounts from '@salesforce/apex/AccountService.getAccounts';

export default class Imperative_MEchanism_calling extends LightningElement 
{
    @track Accounts;
    @track Error;

    handleKeyChange(event)
    {
        const searchKey = event.target.value;
        console.log(searchKey);
        getAccounts({strAccountName : searchKey})
        .then(result =>{
            this.Accounts = result;
            this.Error = undefined;
        })
        .catch(error =>{
            this.Error = error;
            this.Accounts = undefined;
        })
    }
}