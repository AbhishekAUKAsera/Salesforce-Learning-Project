import { LightningElement, wire, track} from 'lwc';
import getAccountList from '@salesforce/apex/AccountHelper.getAccountList';

export default class AccountListLwc extends LightningElement {
    @track accounts;
    @track error;
    //@wire(getAccountList) accounts;

    @wire(getAccountList)
    wiredAccounts({error, data}){
        if(data){
            this.accounts = data;
            console.log('ACCOUNTS ' + JSON.stringify(this.accounts));
        }else if(error){
            console.log(error);
            this.error = error;
        }
    }
/*
    handleLoad(){
        getAccountList()
          .then(result => {
            this.accounts  = result;
            console.log('ACCOUNTS ' + JSON.stringify(this.accounts));
          })
          .catch(error =>{
            this.error = error;
            console.log('ERROR BLOCK ' + JSON.stringify(this.error));
          });
    }*/
}