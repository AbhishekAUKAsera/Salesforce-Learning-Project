import { LightningElement } from 'lwc';

export default class RenderingListIterator extends LightningElement {

    Contacts = [
        {
            Id : 1,
            Name : 'Sanjay Gupta',
            Title : 'Founder of Tech School'
        },
        {
            Id : 2,
            Name : 'Ajinkya Rahane',
            Title : 'CEO of ICICI Bank'
        },
        {
            Id : 3,
            Name : 'Gautam Gambhir',
            Title : 'New Coach of Indian Cricket Team'
        },
        {
            Id : 4,
            Name : 'Sourav Ganguly',
            Title : 'Vice President of Indian Cricket Team'
        }
    ];
}