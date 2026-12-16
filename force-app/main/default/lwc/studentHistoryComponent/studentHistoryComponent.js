import { LightningElement, wire, api } from 'lwc';
import getStudentHistory from '@salesforce/apex/StudentHistoryController.getStudentHistory';
import { refreshApex } from '@salesforce/apex';
import { updateRecord } from 'lightning/uiRecordApi';

import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import Name_Field from '@salesforce/schema/Student_History__c.Name';
import New_Value_Field from '@salesforce/schema/Student_History__c.New_Value__c';
import Old_Value_Field from '@salesforce/schema/Student_History__c.Old_Value__c';
import ID_Field from '@salesforce/schema/Student_History__c.Id';
import Student_lookup_Field from '@salesforce/schema/Student_History__c.Student__c';

const COLS = [
    {label: 'Student History Name', fieldName: 'Name', editable: true},
    {label: 'New Value', fieldName: 'New_Value__c', editable: true},
    {label: 'Old Value', fieldName: 'Old_Value__c'},
    {label: 'Record Id', fieldName: 'Record_Id__c', editable: true},
    {label: 'Student', fieldName: 'Student__c'}
];

export default class StudentHistoryComponent extends LightningElement 
{
    @api recordId;
    columns = COLS;
    draftValues = [];

    @wire(getStudentHistory, {StudentId : '$recordId' })
    Student_History__c;

    handleSave(event) {
        
        const fields = {};
        fields[Name_Field.fieldApiName] = event.detail.draftValues[0].Name;
        fields[New_Value_Field.fieldApiName] = event.detail.draftValues[0].New_Value__c;
        fields[Old_Value_Field.fieldApiName] = event.detail.draftValues[0].Old_Value__c;
        fields[ID_Field.fieldApiName] = event.detail.draftValues[0].Record_Id__c;
        fields[Student_lookup_Field.fieldApiName] = event.detail.draftValues[0].Student__c;
        
        const recordInput = {fields};

        updateRecord(recordInput)
        .then(() =>{
            this.dispatchEvent(
                new ShowToastEvent({
                    'title' : 'Success',
                    'message' : 'Student History Updated',
                    'variant' : 'success'
                })
            );
             // Display fresh data in the datatable
             return refreshApex(this.contact).then(() => {

                // Clear all draft values in the datatable
                this.draftValues = [];

            });
        }).catch(error => {
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Error updating or reloading record',
                    message: error.body.message,
                    variant: 'error'
                })
            );
        });
    }
}