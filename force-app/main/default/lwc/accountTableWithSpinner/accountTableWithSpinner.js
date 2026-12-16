import { LightningElement, track} from 'lwc';
import getAccounts from '@salesforce/apex/AccountController.getAccounts';

export default class AccountTableWithSpinner extends LightningElement {
    @track isLoading = false;
    @track accounts = [];

    columns = [
        {label : 'Name', fieldName : 'Name'},
        {label : 'Type', fieldName : 'Type'},
        {label : 'Phone', fieldName : 'Phone'},
        {label : 'Industry', fieldName : 'Industry'},
        {label : 'Website', fieldName : 'Website'},
        {label : 'Rating', fieldName : 'Rating'},
        {label : 'Active', fieldName : 'Active__c'}
    ];

    handleLoad(){
        this.isLoading = true;
        const spinnerMinTime = 13000; //min spinner duration in ms = 13sec
        const startTime = Date.now();
        console.log('DATE.NOW ' + startTime);

        getAccounts()
            .then(data => {
                console.log('Data from Apex ' + JSON.stringify(data));
                this.accounts = data;
            })
            .catch(error => {
                console.error('Error fetching Accounts', error);
            })
            .finally(() => {
                const elapsed =  Date.now() - startTime;
                console.log('Elapsed ' + JSON.stringify(elapsed));
                const remaining = spinnerMinTime - elapsed;
                console.log('Remaining ' + JSON.stringify(remaining));
                setTimeout(() => {this.isLoading = false;}, remaining > 0 ? remaining : 0);
            });
    }
}