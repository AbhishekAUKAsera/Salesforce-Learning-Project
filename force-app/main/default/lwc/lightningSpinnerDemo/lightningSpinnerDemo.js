import { LightningElement, track} from 'lwc';
import getAccounts from '@salesforce/apex/AccountController.getAccounts';

export default class LightningSpinnerDemo extends LightningElement {

    @track isLoading=false;
    @track accounts=[];

    columns = [
        {label: 'Name', fieldName: 'Name'}, 
        {label : 'Industry', fieldName : 'Industry'},
        {label : 'Phone', fieldName : 'Phone'}
    ];
    handleLoad(){
        this.isLoading = true;
        const spinnerMinTime = 13000; //min spinner duration in ms
        console.log('SpinnerMinTime ' + spinnerMinTime);
        const startTime = Date.now();
        console.log('StartTime ' + startTime);

        getAccounts()
        .then(data => {
            this.accounts = data;
            console.log('ACCOUNTS ' + JSON.stringify(this.accounts));
        })
        .catch(error => {
            console.error('Error fetching accounts ', error);
        })
        .finally(() => {
            const elapsed = Date.now() - startTime;
            const remaining = spinnerMinTime - elapsed;
            setTimeout(()=> { this.isLoading = false;}, remaining > 0 ? remaining : 0);    
        });
    }
}