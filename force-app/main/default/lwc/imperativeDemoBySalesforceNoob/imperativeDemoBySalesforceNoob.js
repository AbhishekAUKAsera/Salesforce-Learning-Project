import { LightningElement, track} from 'lwc';
import getPlayerList from '@salesforce/apex/ImperativeDemoClassBySalesforceNoob.getPlayerList';

const columns = [
    {label : 'Player Record Id', fieldName : 'Id'},
    {label : 'Player Name', fieldName : 'Name'},
    {label : 'Football club', fieldName : 'Football_club__c'},
    {label : 'Goals', fieldName : 'Goals__c'},
    {label : 'Email Id', fieldName : 'Email__c'}
];

export default class ImperativeDemoBySalesforceNoob extends LightningElement {
    @track columns = columns;
    @track data=[];

    connectedCallback(){
        getPlayerList()
          .then(result => {
            console.log('RESULT ' + JSON.stringify(result));
            this.data = result;
            console.log('DATA ' + JSON.stringify(this.data));
            this.data.push(result);
            console.log('DATA usingPUSH method ' + JSON.stringify(this.data));
          })
          .catch(error => {
            console.log('error occured');
          })
    }
}