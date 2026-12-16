import { LightningElement } from 'lwc';
import getAccountRecordsList from '@salesforce/apex/AccountController.getAccountRecordsList';

export default class MyApexMethodCompJest extends LightningElement 
{
    Accounts;
    Error;

   loadAccounts(){
        getAccountRecordsList().then(result=>{
            this.Accounts = result;
            console.log('ACCOUNTS RESULT:  '+ JSON.stringify(this.Accounts));
        }).catch(error=>{
            this.Error = error;
        })
   }
}