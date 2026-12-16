import { LightningElement, wire } from 'lwc';
import getContactList from '@salesforce/apex/ContactController1.getContactList';


export default class ApexWireMethodToProperty extends LightningElement 
{
    @wire(getContactList) contacts;
}