import { LightningElement, track } from 'lwc';

export default class LwcInAura extends LightningElement {

    @track lstContacts = ['NiksDeveloper', 'Cristiano Ronaldo', 'Lionel Messi', 'Sachin Tendulkar'];

    // To fire the event after clicking on Contact name from the list.
    selectContact(event){
        const strSelectedContact = event.target.textContent;
        console.log('strSelectedContact ' + JSON.stringify(strSelectedContact));

        var objContact = {
            contactName : strSelectedContact
        };
        const evtSelectContact = new CustomEvent('selectcontactevent', {detail : objContact});
        this.dispatchEvent(evtSelectContact);
    }

}