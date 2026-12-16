import { LightningElement } from 'lwc';

export default class ExampleDataAttributes extends LightningElement {
    contacts = [
        {
            Id : 1,
            Name : 'AmyTaylor',
            Title : 'VP of Engineering',
        },
        {
            Id : 2,
            Name : 'Michael Jones',
            Title : 'VP of Sales',
        },
        {
            Id : 3,
            Name : 'Jennifer WU',
            Title : 'CEO',
        },
    ];

    handleContactClick(event){
        let contactId, contactName, contactTitle;
        [contactId, contactName, contactTitle] = [event.currentTarget.dataset.id, event.currentTarget.dataset.name,
        event.currentTarget.dataset.title];

        alert(`Selected Contact - ${contactId}; ${contactName}; ${contactTitle}`);
    }
}