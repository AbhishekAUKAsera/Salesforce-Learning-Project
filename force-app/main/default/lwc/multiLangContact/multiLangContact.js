import { LightningElement, api, wire} from 'lwc';
import {getRecord} from 'lightning/uiRecordApi';

import GREETING from '@salesforce/label/c.Greeting';
import WELCOME_MESSAGE from '@salesforce/label/c.WelcomeMessage';
import CONTACT_BUTTON from '@salesforce/label/c.ContactButton';

const LABELS = {GREETING, WELCOME_MESSAGE, CONTACT_BUTTON};

// fields to fetch (component intended to be placed on Contact record page)
const FIELDS = ['Contact.Name'];

export default class MultiLangContact extends LightningElement {

    @api recordId;
    label = LABELS;
    contactName;

    @wire(getRecord, {recordId : '$recordId', fields: FIELDS})
    wiredContact({error, data}){
        if(data && data.fields && data.fields.Name){
            console.log('DATA ' + JSON.stringify(data));
            console.log('DATA.FIELDS ' + JSON.stringify(data.fields));
            console.log('DATA.FIELDS.NAME.VALUE ' + JSON.stringify(data.fields.Name.value));
            this.contactName = data.fields.Name.value;
        }else{
            this.contactName = '';
        }
    }

    // Replace simple {0} placeholder in the label with the contact name (or a fallback)
    get welcomeText(){
        const name = this.contactName || 'Customer';
        const template = (this.label && this.label.WELCOME_MESSAGE) || '{0}';
        return template.replace('{0}', name);
    }

    handleContact() {
        // we can replace this with real navigation or logic (create case, open modal, etc.)
        console.log('Contact support clicked for:',this.contactName || this.recordId);
    }

}