import { LightningElement, api} from 'lwc';

export default class ShowContactsFromFlow extends LightningElement {
    @api records = [];
    @api fieldColumns = [
        {label: 'FirstName', fieldName: 'FirstName'},
        {label: 'LastName', fieldName: 'LastName'},
        {label: 'Email', fieldName: 'Email'}
    ];
}