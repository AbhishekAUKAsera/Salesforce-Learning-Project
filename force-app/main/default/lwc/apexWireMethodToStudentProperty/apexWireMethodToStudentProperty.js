import { LightningElement, wire } from 'lwc';
import getStudentHistory from '@salesforce/apex/StudentHistoryController.getStudentHistory'

export default class ApexWireMethodToStudentProperty extends LightningElement 
{
    @wire(getStudentHistory) StudentsHistory;
}