import { LightningElement, wire, track } from 'lwc';
import getContactList from '@salesforce/apex/ContactController.getContactList';
import getAccountList from '@salesforce/apex/ContactController.getAccountList';

export default class ContactListDemo extends LightningElement 
{
    @track searchKey;
    @track searchKeyAccount;
    @track contacts;
    @track error;
    @track Accounts;
    @track ErrorAccounts;
    @track selectedAccount;

    @wire(getContactList, {name : '$searchKey'}) 
    wiredContact({error, data})
    {
        if(data)
        {
            this.contacts = data;
             /*eslint-disable no-console */
             console.log('this.contacts ' +  JSON.stringify(this.contacts));
        }
        if(error)
        {
            this.error = error;
             /*eslint-disable no-console */
             console.log('ERROR ', error);
        }
    }
    //Data-Error
    //contacts.Data && contacts.Error

    handlechange(event)
    {
        event.preventDefault();
        /*eslint-disable no-console */
       // console.log('target..:  ' + event.target.value);
       // console.log('detail..:  ' + event.detail.value);
       this.searchKey = event.target.value;
       console.log('this.searchKey', this.searchKey);
    }

    handlechangeAccounts(event)
    {
        event.preventDefault();
        /*eslint-disable no-console */
        this.searchKeyAccount = event.target.value;
        console.log('this.searchKeyAccount', this.searchKeyAccount);
    }
    findAccounts()
    {
        getAccountList({name : this.searchKeyAccount})
        .then(result => {
            /*eslint-disable no-console */
            console.log('RESULT..: ' + JSON.stringify(result));
        this.Accounts = result;
            })
        .catch(error =>{
                this.ErrorAccounts = error;
            /*eslint-disable no-console */
            console.log('ERROR..: ' + error);
        });
    }

    handleSelectRec(event)
    {
        const recordId = event.detail;
        /*eslint-disable no-console */
        console.log('recordId ', recordId);

        this.selectedAccount = this.Accounts.find(account => account.Id === recordId);
        console.log('selectedAccount ' + JSON.stringify(this.selectedAccount));

        /*
            for(let i = 0; i < this.Accounts.length; i++)
            {
                if(this.Accounts[i].Id === recordId)
                {
                    this.selectedAccount = this.Accounts[i];
                }
    
            }

        */
    }
}