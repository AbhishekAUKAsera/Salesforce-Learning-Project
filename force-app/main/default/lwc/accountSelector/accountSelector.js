import { LightningElement, wire } from 'lwc';
import getAccount from '@salesforce/apex/AccountSelector.getAccount';

const columns = [
    { label: 'Name', fieldName: 'Name' },
    { label: 'Website', fieldName: 'Website', type: 'url' },
    { label: 'Phone', fieldName: 'Phone', type: 'phone' },
    { label: 'Email', fieldName: 'Email__c', type: 'email' }
];

export default class AccountSelector extends LightningElement 
{
    columns=columns;
    Accounts;
    error;
    @wire(getAccount)
    wireContacts({ error, data }) 
    {
        if (data) {
            this.Accounts = data;
            console.log('Accounts ' + JSON.stringify(this.Accounts));
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.Accounts = undefined;
        }
    }
    handleRowSelection = event => {
        var selectedRows=event.detail.selectedRows;
        console.log('selectedrows ' + JSON.stringify(selectedRows));
        console.log('First selectedRows.Id ' + selectedRows[0].Id);
        const itemSelected=new CustomEvent("itemselected", {
            detail: {
                recordId: selectedRows.Id
            }
        });
        this.dispatchEvent(itemSelected);
    }
}