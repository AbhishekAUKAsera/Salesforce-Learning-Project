import { LightningElement, wire } from 'lwc';
import getContacts from '@salesforce/apex/ContactController.getContacts';

// Import message service features required for publishing and the message channel
import { publish, MessageContext } from 'lightning/messageService';
import RECORD_SELECTED_CHANNEL from '@salesforce/messageChannel/Record_Selected__c';

export default class LmsPublisherWebComponent extends LightningElement 
{
    @wire(getContacts)
    contacts;

    @wire(MessageContext)
    messagecontext;

    handleContactSelect(event)
    {
        const payload = { recordId: event.target.contact.Id };

        publish(this.messageContext, RECORD_SELECTED_CHANNEL, payload);
    }
}