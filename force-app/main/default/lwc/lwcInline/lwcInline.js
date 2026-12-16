import { LightningElement, track, wire } from 'lwc';
import getContacts from '@salesforce/apex/LWCInlineCtrl.getContacts';
import { updateRecord } from 'lightning/uiRecordApi';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { refreshApex } from '@salesforce/apex';
const columns = [
    {
        label : 'Name',
        fieldName: 'Name',
        type: 'text',
    },
    {
        label : 'FirstName',
        fieldName: 'FirstName',
        type: 'text',
        editable: true,
    },
    {
        label : 'LastName',
        fieldName: 'LastName',
        type: 'text',
        editable: true,
    },
    {
        label: 'Phone',
        fieldName: 'Phone',
        type: 'phone',
        editable: true
    }
];
export default class LwcInline extends LightningElement {
    columns = columns;
    saveDraftValues = [];
    @track contacts;

    @wire(getContacts)
    contactData(result){
        this.contacts = result;
        if (result.error) {
            this.contacts = undefined;
        }
    };
    handleSave(event){
        this.saveDraftValues = event.detail.draftValues;
        console.log('SAVED DRAFTS: ' + JSON.stringify(this.saveDraftValues));
        console.log('this.saveDraftValues.slice() ' + JSON.stringify(this.saveDraftValues.slice()));
        const recordInputs = this.saveDraftValues.slice().map(draft => {
            console.log('DRAFT ' + JSON.stringify(draft));
            const fields = Object.assign({}, draft);
            console.log('fields ' + JSON.stringify(fields));
            return { fields };
        });

        console.log('recordInputs ' + JSON.stringify(recordInputs));
        // Updateing the records using the UiRecordAPi
        const promises = recordInputs.map(recordInput => updateRecord(recordInput));
        Promise.all(promises).then(res => {
            this.ShowToast('Success', 'Records Updated Successfully!', 'success', 'dismissable');
            this.saveDraftValues = [];
            return this.refresh();
        }).catch(error => {
            this.ShowToast('Error', 'An Error Occured!!', 'error', 'dismissable');
        }).finally(() => {
            this.saveDraftValues = [];
        });
    }
    ShowToast(title, message, variant, mode){
        const evt = new ShowToastEvent({
                title: title,
                message:message,
                variant: variant,
                mode: mode
            });
            this.dispatchEvent(evt);
    }
 
    // This function is used to refresh the table once data updated
    async refresh() {
        await refreshApex(this.contacts);
    }
}