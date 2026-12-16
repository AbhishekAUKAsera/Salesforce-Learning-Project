import { LightningElement, wire, track} from 'lwc';
import getFootballClubList from '@salesforce/apex/wireDemoClassBySalesforceNoob.getFootballClubList';

const columns = [
    {label : 'Captain', fieldName : 'Captain__c'},
    {label : 'Football Club', fieldName : 'Name'},
    {label : 'League', fieldName : 'League__c'},
    {label : 'Nation of Club', fieldName : 'Nation_Of_Club__c'},
    {label : 'Football Club Id', fieldName : 'Id'},
];

export default class WireDemoBySalesforceNoob extends LightningElement {
    @track columns = columns;
    @track data = [];

    @wire(getFootballClubList)
    wiredClubs({data, error}){
        if(data){
            console.log('FOOTBALL CLUB DATA ' + JSON.stringify(data)); 
            this.data = data;  
        }
        else if(error){
            console.log('Error aa gayi bhailog');
        }
    }
}