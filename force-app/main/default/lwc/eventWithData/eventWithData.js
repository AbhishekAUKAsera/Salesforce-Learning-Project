import { LightningElement, wire} from 'lwc';
import getContacts from '@salesforce/apex/ContactController.getContacts';

export default class EventWithData extends LightningElement 
{
    selectedContact;

    @wire(getContacts) contacts;

    contactSelected(event) {
        const contactId = event.detail;
        console.log('contactId', contactId);
        this.selectedContact = this.contacts.data.find(contact => contact.Id === contactId);
        console.log('this.selectedContact', this.selectedContact);
    }

    get listIsNotEmpty()
    {
        return this.contacts && Array.isArray(this.contacts.data) && this.contacts.data.length > 0;
    }
}