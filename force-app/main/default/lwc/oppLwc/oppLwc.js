import { LightningElement, track, wire} from 'lwc';
import fetchOpportunities from '@salesforce/apex/FetchOpportunityList.listOppLwc';
const columns = [{
                    label : 'View',
                    type : 'button-icon',
                    initialWidth : 75,
                    typeAttributes : {
                        iconName : 'action:preview',
                        title: 'Preview',
                        variant: 'border-filled',
                        alternativeText: 'View'
                    }
                },
                {
                    label : 'Name',
                    fieldName: 'Name'
                },
                {
                    label: 'Amount',
                    fieldName: 'Amount'
                }
]
export default class OppLwc extends LightningElement {
    @track columns = columns;
    @track record = {};
    @track rowOffset = 0;
    @track data = {};
    @track bShowModal = false;

    @wire(fetchOpportunities) parameters;

    handleRowAction(event){
        const action = event.detail.action;
        console.log('Action ' + JSON.stringify(action));
        const row = event.detail.row;
        console.log('Row ' + JSON.stringify(row));
        this.record = row;
        console.log('record ' + JSON.stringify(this.record));
        this.bShowModal = true; // display modal window
    }
    // to close modal window set 'bShowModal' tarck value as false
    closeModal() {
        this.bShowModal = false;
    }
}