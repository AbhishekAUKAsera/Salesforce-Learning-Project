import { LightningElement, track } from 'lwc';
import getOpportunities from '@salesforce/apex/OpportunityController.fetchOpptys';
import { deleteRecord } from 'lightning/uiRecordApi';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
export default class DeleteRecord extends LightningElement {
    @track lstOpportunities = [];
    constructor(){
        super();
        // Imperative Apex call to get the list of Opportunities
        getOpportunities({}).then(response => {
            this.lstOpportunities = response;
            console.log('lstOpportunities ' + JSON.stringify(this.lstOpportunities));
        }).catch(error => {
            console.log('Error: ' +error.body.message);
        });
    }
    deleteOpportunity(event){
        let deleteId = event.target.value;
        console.log('DELETED Record Id ' + deleteId);
        deleteRecord(deleteId)
        .then(() => {
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Success',
                    message: 'Record deleted successfully',
                    variant: 'success'
                })
            );
            // To delete the record from UI
            for(let opp in this.lstOpportunities){
                console.log('OPP ' + JSON.stringify(opp));
                if(this.lstOpportunities[opp].Id == deleteId){
                    this.lstOpportunities.splice(opp, 1);
                    break;
                }
            }
        })
        .catch(error => {
            console.log(error);
        });
    }
}