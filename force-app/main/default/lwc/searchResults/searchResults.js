import { LightningElement, track, wire } from 'lwc';
import {register, unregisterAll} from 'c/pubSub';
import searchRecords from '@salesforce/apex/AccountController.searchRecords';
import { CurrentPageReference } from 'lightning/navigation';

const columns = [
    {label : 'Account Name', fieldName: 'Name', type:'string'},
    {label: 'Industry', fieldName : 'Industry', type: 'string'},
    {label: 'Phone', fieldName : 'Phone', type: 'phone'},
    {label: 'Website', fieldName:'Website', type:'url'},
    {label: 'Annual Revenue', fieldName: 'Annual Revenue', type:'currency', typeAttributes : {currencyCode : 'EUR', maximumSignificantdigit: 5}},
];

export default class SearchResults extends LightningElement 
{
    @track column = columns;
    @track error;
    accountName;
    industryVal;
    @wire(CurrentPageReference)pageRef;
    @wire(searchRecords, {AccountName : '$accountName', industryVal : '$industryVal'}) accountRecords;
    connectedCallback()
    {
        register('searchKey', this.handleSearchKeyChange);
    }
    disconnectedCallback()
    {
        unregisterAll(this);
    }
    handleSearchKeyChange(searchKey)
    {
        this.accountName = searchKey.accName; //as in searchkey we are sending 2 values from searchRecords.js..
        console.log('ACCOUNT NAME IN SEARCH RESULTS..: ' + this.accountName);
        this.industryVal = searchKey.industryValue;
        console.log('INDUSTRY NAME IN SEARCH RESULTS..: ' + this.industryVal);
    }
}