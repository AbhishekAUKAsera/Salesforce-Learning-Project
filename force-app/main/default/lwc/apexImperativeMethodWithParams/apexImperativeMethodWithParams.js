import { LightningElement, track } from 'lwc';
import findContacts from '@salesforce/apex/ContactController1.findContacts';

export default class ApexImperativeMethodWithParams extends LightningElement 
{
    @track value;
    @track searchkey = '';
    @track contacts;
    @track error;

    handleKeyChange(event)
    {
        this.searchkey = event.target.value;
        console.log('this.searchkey ' + JSON.stringify(this.searchkey));
        console.log('this.value ' + JSON.stringify(this.value));
    }

    handleSearch()
    {
        findContacts({ searchKey : this.searchkey })
            .then((result) => {
                this.contacts = result;
                console.log('FIND CONTACTS ' + JSON.stringify(this.contacts));
                this.error = undefined;
            })
            .catch((error) => {
                this.error = error;
                this.contacts = undefined;
            });
    }
}