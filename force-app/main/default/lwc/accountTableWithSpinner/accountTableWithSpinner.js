import { LightningElement, track} from 'lwc';
import getTenRecentAccounts from '@salesforce/apex/AccountController.getTenRecentAccounts';

export default class AccountTableWithSpinner extends LightningElement {
    @track isLoading = false;
    @track accounts = [];

    columns = [
        {label : 'Name', fieldName : 'Name'},
        {label : 'Industry', fieldName : 'Industry'},
        {label : 'Phone', fieldName : 'Phone'}
    ];

    handleLoad(){
        this.isLoading = true;
        const spinnerMinTime = 13000; // min spinner duration in ms
        const startTime = Date.now();

        getTenRecentAccounts()
        .then(data => {
            this.accounts = data;
            console.log('Data in Account List -> ' + JSON.stringify(this.accounts));
        })
        .catch(error=> {
            console.error('Error fetching accounts ', error);
        })
        .finally(() => {
/*
enforces a minimum spinner duration of 13 seconds.if the apex call returns faster than 13s, it waits the remaining
time before hiding the spinner
*/
            const elapsed = Date.now() - startTime;
            const remaining = spinnerMinTime - elapsed;
            //if data returned quickly, wait the remaining time
            setTimeout(() => {
                this.isLoading = false;
            }, remaining > 0 ? remaining : 0);
        });
    }
}