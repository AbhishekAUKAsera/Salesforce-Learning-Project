import { LightningElement, track, api} from 'lwc';
import getPlayerList from '@salesforce/apex/assignClubCaptain.getPlayerList';
import assignClubCaptain from '@salesforce/apex/assignClubCaptain.assignClubCaptain';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { NavigationMixin } from 'lightning/navigation';
import { refreshApex } from '@salesforce/apex';

const actions = [
    { label : 'Assign', name : 'assign'},
    { label : 'View', name : 'view'},
];

const columns = [
    { label : 'Players', fieldName : 'Name'},
    { label : 'Goals', fieldName : 'Goals__c'},
    {
        type : 'action', 
        typeAttributes : { rowActions : actions},
    },
];
export default class AssignClubCaptain extends NavigationMixin(LightningElement) {
    @track showLabel = 'Show Players';
    @track isVisible = false;
    @api recordId;

    @track data = [];
    @track playerData = []; 
    columns = columns;
    error;

    connectedCallback(){
        console.log('Football Club Id ' + this.recordId);
        getPlayerList({ FootballClubId : this.recordId})
        .then(result => {
            this.data = result;
            console.log('Players Associated With Football Club ' + JSON.stringify(this.data));
        })
        .catch(error => {
            this.error = error;
        })
    }

    handleClick(event){
        const label = event.target.label;
        console.log('Label ' + label);
        if(label === 'Show Players'){
            this.showLabel = 'Hide Players';
            this.isVisible = true;
        }
        else if(label === 'Hide Players'){
            this.showLabel = 'Show Players';
            this.isVisible = false;
        }
    }
    handleRowAction(event){
        const actionName = event.detail.action.name;
        console.log('ACtion kya hai ' + actionName);
        const row = event.detail.row;
        console.log('ROW ' + JSON.stringify(row));
//ROW {"Id":"a0H5g000003fr05EAA","Name":"Alexandre lacazette","Goals__c":6,"Email__c":"alex@gmail.com","Football_club__c":"a0G5g000000mBopEAE","Football_club__r":{"Name":"AFC Bournemouth","Id":"a0G5g000000mBopEAE"}}
        switch(actionName){
            case 'assign':
                this.assignCaptain(row);
                break;  
            case 'view':
                this.navigateToPlayerRecordPage(row);
                break
            default:
        }
    }
    assignCaptain(currentRow){
        const selectedRow = currentRow;
//selectedRow {"Id":"a0H5g000003fr05EAA","Name":"Alexandre lacazette","Goals__c":6,"Email__c":"alex@gmail.com","Football_club__c":"a0G5g000000mBopEAE","Football_club__r":{"Name":"AFC Bournemouth","Id":"a0G5g000000mBopEAE"}}
        assignClubCaptain({lwcRowId : selectedRow.Id})
        .then(result => {
            this.playerData = result;
        })
        .catch(err => {
            this.error = err;
        })
        this.showSuccessToast();
        //window.location.reload;
        refreshApex(this.data);
    }
    showSuccessToast(){
        const event = new ShowToastEvent({
            label : 'Record Updated',
            message : 'Captain Assigned Successfully',
            variant : 'success',
            mode : 'dismissable'
        });
        this.dispatchEvent(event);
    }
    navigateToPlayerRecordPage(rowData){
        const player = rowData;
        this[NavigationMixin.Navigate]({
            type : 'standard__recordPage',
            attributes : {
                recordId : player.Id,
                actionName : 'view'
            }
        })
    }

}