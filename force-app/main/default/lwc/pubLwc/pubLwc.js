import { LightningElement, wire} from 'lwc';
import {publish, MessageContext} from 'lightning/messageService';
import COUNTING_UPDATED_CHANNEL from '@salesforce/messageChannel/Counting_Update__c';

export default class PubLwc extends LightningElement {
    @wire(MessageContext)
    messageContext;

    handleIncrement(){
//these operator and constant in payload are defined in Counting_Update.messageChannel-meta.xml 
        const payload = {
            operator : 'add',
            constant : 1
        };

        publish(this.messageContext, COUNTING_UPDATED_CHANNEL, payload);
    }
    handleDecrement(){
        const payload = {
            operator : 'substract',
            constant : 1
        };

        publish(this.messageContext, COUNTING_UPDATED_CHANNEL, payload);
    }
    handleMultiply(){
        const payload = {
            operator : 'multiply',
            constant : 2
        };

        publish(this.messageContext, COUNTING_UPDATED_CHANNEL, payload);
    }
}