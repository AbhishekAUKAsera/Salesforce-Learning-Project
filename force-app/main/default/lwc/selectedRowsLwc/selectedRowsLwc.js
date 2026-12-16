import { LightningElement, track, wire  } from 'lwc';
import retrieveAccounts from '@salesforce/apex/DataController.retrieveAccounts';
const columns = [
    { label: 'Name', fieldName: 'Name' },
    { label: 'Type', fieldName: 'Type' },
    { label: 'BillingCountry', fieldName: 'BillingCountry'},       
];

export default class SelectedRowsLwc extends LightningElement {
    @track data;
    @track columns = columns;
    @track error;
 
    @wire(retrieveAccounts)
    wiredAccounts({ error, data }) {
        if (data) {
            this.data = data;
            console.log(this.data);
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.data = undefined;
        }
    }
    getSelectedRec() {
        var selectedRecords =  this.template.querySelector("lightning-datatable").getSelectedRows();
        if(selectedRecords.length > 0){
            console.log('selectedRecords are ', selectedRecords);
   
            let ids = '';
            selectedRecords.forEach(currentItem => {
                console.log('currentItem at 32: ' + JSON.stringify(currentItem));
                ids = ids + ',' + currentItem.Id;
                console.log('IDS at 33: ' + ids);
            });
            console.log('selectedRecords at 34 ' + JSON.stringify(selectedRecords));
            this.selectedIds = ids.replace(/^,/, '');
            console.log('selectedIds at 36 ' + this.selectedIds);
            this.lstSelectedRecords = selectedRecords;
            console.log('this.lstSelectedRecords at 38 ' + this.lstSelectedRecords);
            //window.alert(this.selectedIds);
        }   
      }
      getSelectedName(){
        var getSelectedRowsChecking =  this.template.querySelector("lightning-datatable").getSelectedRows();
        console.log(' getSelectedRowsChecking: ' + JSON.stringify(getSelectedRowsChecking));
      }
}