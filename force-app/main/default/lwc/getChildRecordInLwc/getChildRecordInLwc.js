import { LightningElement, api} from 'lwc';
import getChildDetails from '@salesforce/apex/GetContactOpportunityDetails.getChildDetails';

//Declaring columns for Opportunity Datatable
const columns1 = [
    {label: 'Opportunity Id', fieldName: 'Id'},
    {label: 'Opportunity Name', fieldName: 'Name'},
]

//Declaring columns for Contact Datatable
const columns2 = [
    {label: 'Contact Id', fieldName: 'Id'},
    {label: 'Contact Name', fieldName: 'Name'},
]

export default class GetChildRecordInLwc extends LightningElement {
   @api buttonLabel = 'Show';
   opportunityTempArray = [];
   contactTempArray = [];
   opportunityData;
   contactData;

   columns1 = columns1;
   columns2 = columns2;

   @api recordId; //This property will store the current account record Id
   @api showDatatable = false;

   handleShow(event){
      if(event.target.label == 'Show'){
        this.buttonLabel = 'Hide';
        this.showDatatable = true;
      }
      else if(event.target.label == 'Hide'){
        this.buttonLabel = 'Show';
        this.showDatatable = false;
      }
   }
   
   connectedCallback(){
        getChildDetails({recId : this.recordId})
        .then(res => {
            let tempRecords = res;
            console.log('TEMP RECORDS ' + JSON.stringify(tempRecords));

//Create 2 objects for storing the opportunity and contact details
//TEMP RECORDS [{"Id":"0015g000013o2GOAAY","Opportunities":[{"AccountId":"0015g000013o2GOAAY","Id":"0065g00000XhgQeAAJ","Name":"Reliance Industries"}],"Contacts":[{"AccountId":"0015g000013o2GOAAY","Id":"0035g00000ddhT1AAI","Name":"Arundhati Roy"}]}]
            let temp = tempRecords.map(row => {
                console.log('EVERY ROW ' + JSON.stringify(row));
                return Object.assign({oppName : row.Opportunities, ContactName : row.Contacts})
            })
            console.log('temp >>: ' + JSON.stringify(temp));
//storing opportunity and contact details in different array
            temp.forEach(element => {
                this.opportunityTempArray = element.oppName;
                console.log('this.opportunityTempArray ' + JSON.stringify(this.opportunityTempArray));
                this.contactTempArray = element.ContactName;
                console.log('this.contactTempArray ' + JSON.stringify(this.contactTempArray));
                this.opportunityData = this.opportunityTempArray;
                this.contactData = this.contactTempArray;
            })
        })
        .catch(error => {
            console.error('error: ' + JSON.stringify(error));
        })
   }
}