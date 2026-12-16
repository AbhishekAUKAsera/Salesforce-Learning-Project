import { LightningElement, wire, track} from 'lwc';
import getAccountRecordsList from '@salesforce/apex/AccountController.getAccountRecordsList';
import { updateRecord } from 'lightning/uiRecordApi';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { refreshApex } from '@salesforce/apex';
import {NavigationMixin} from 'lightning/navigation';
const columns = [
    {
        label: 'Name',
        fieldName: 'Name',
        type: 'text',
    }, {
        label: 'Phone',
        fieldName: 'Phone',
        type: 'phone',
        editable: true,
    }, {
        label: 'Industry',
        fieldName: 'Industry',
        type: 'text',
        editable: true,
    }, {
        label: 'Type',
        fieldName: 'Type',
        type: 'text',
        editable: true
    }, {
        label: 'Description',
        fieldName: 'Description',
        type: 'text',
        editable: true
    }
    
];
export default class TestComponent extends NavigationMixin(LightningElement)
{
    @track accountId = '0015g00000oN3bFAAS';
    columns = columns;
    @track accObj;
    fldsItemValues = [];

    @wire(getAccountRecordsList)
    cons(result) {
        this.accObj = result;
        if (result.error) {
            this.accObj = undefined;
        }
    };
   
    saveHandleAction(event)
    {
        this.fldsItemValues = event.detail.draftValues;
        console.log('this.fldsItemValues ' + JSON.stringify(this.fldsItemValues));
        const inputsItems = this.fldsItemValues.slice().map(draft => {
            const fields = Object.assign({}, draft);
            console.log('FIELDS ' + JSON.stringify(fields));
            return { fields };
        });
        const promises = inputsItems.map(recordInput => updateRecord(recordInput));
        Promise.all(promises).then(res => {
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Success',
                    message: 'Records Updated Successfully!!',
                    variant: 'success'
                })
            );
            this.fldsItemValues = [];
            return this.refresh();
        }).catch(error => {
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Error',
                    message: 'An Error Occured!!',
                    variant: 'error'
                })
            );
        }).finally(() => {
            this.fldsItemValues = [];
        });
    }
    async refresh() {
        await refreshApex(this.accObj);
    }

    handleNavigateToAccountViewPage(){
        this[NavigationMixin.GenerateUrl]({
            type : 'standard__recordPage',
            attributes : {
                recordId : this.accountId,
                objectApiName : 'Account',
                actionName : 'view'
            }
        }).then(generateUrl => {
            window.open(generateUrl);
        });
    }

}