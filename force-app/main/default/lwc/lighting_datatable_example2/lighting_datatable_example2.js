import { LightningElement, wire } from 'lwc';
import getContacts from '@salesforce/apex/ContactController.getContacts';

const columns = [
    {label : 'FirstName', fieldName : 'FirstName'},
    {label : 'LastName', fieldName : 'LastName'},
    {label : 'Title', fieldName : 'Title'},
    {label : 'Phone', fieldName : 'Phone'},
];

export default class Lighting_datatable_example2 extends LightningElement 
{
    error;
    columns_assigned = columns;

    @wire(getContacts)
    contactsList;
}