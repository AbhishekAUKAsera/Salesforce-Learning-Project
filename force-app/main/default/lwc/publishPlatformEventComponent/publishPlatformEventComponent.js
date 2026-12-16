import { LightningElement, track, wire} from 'lwc';
import { createRecord } from 'lightning/uiRecordApi';
import Order_Shipping_Notification from '@salesforce/schema/Order_Shipping_Notification__c';

export default class PublishPlatformEventComponent extends LightningElement {

    @track recordInput;

    
    handleClick(){
        const fields = {};
            fields.Order_Number__c = 'ORD-Order from LWC';
            fields.Status__c = 2;

        const recordInput = {apiName : Order_Shipping_Notification.objectApiName, fields };

        createRecord(recordInput)
            .then(response => {
                console.log('Event Published Successfully ' + response);
            })
            .catch(error => {
                console.log('There is some Error Publishing the Response ' + JSON.stringify(error));
            });
    }
/*
    connectedCallback(){
        this.recordInput = { fieldApiName: this.fieldName, objectApiName: this.objectName};
     }

    @wire(createRecord, {recordInput : this.recordInput})
                                PicklistValues;  */



}