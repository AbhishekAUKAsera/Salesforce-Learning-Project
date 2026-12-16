import { LightningElement, track, api } from 'lwc';
import getStudentHistory from '@salesforce/apex/StudentHistoryController.getStudentHistory';
import FindStudentHistoryCorrespondToStudent from '@salesforce/apex/StudentHistoryController.FindStudentHistoryCorrespondToStudent';

const COLS = [
    {label: 'Student History Name', fieldName: 'Name', editable: true},
    {label: 'New Value', fieldName: 'New_Value__c', editable: true},
    {label: 'Old Value', fieldName: 'Old_Value__c'},
    {label: 'Record Id', fieldName: 'Record_Id__c', editable: true},
    {label: 'Student', fieldName: 'Student__c'}
];

export default class StudentHistoryComponent1 extends LightningElement 
{
    @api recordId;
    @track Student_Histories;
    @track error;
    @track COLS = [
        {label: 'Student History Name', fieldName: 'Name', editable: true},
        {label: 'New Value', fieldName: 'New_Value__c', editable: true},
        {label: 'Old Value', fieldName: 'Old_Value__c'},
        {label: 'Record Id', fieldName: 'Record_Id__c', editable: true},
        {label: 'Student', fieldName: 'Student__c'}
    ];

    handleLoad()
    {
        getStudentHistory()
            .then(result => {
                this.Student_Histories = result;
            })
            .catch(error => {
                this.error = error;
            });
        
    }
    connectedCallback(){
        FindStudentHistoryCorrespondToStudent({StudentId : this.recordId
        }).then(result => {
            this.Student_Histories = result;
        }).catch(error =>{
            this.error = error;
        });
    }
}