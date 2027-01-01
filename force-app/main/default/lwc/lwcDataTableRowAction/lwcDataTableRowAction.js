import { LightningElement, wire, track} from 'lwc';
import fetchContact from '@salesforce/apex/ContactController.fetchContact';
const columns=[
    {
        label: 'View',
        type: 'button-icon',
        initialWidth: 75,
        typeAttributes: {
            iconName: 'action:preview',
            title: 'Preview',
            variant: 'border-filled',
            alternativeText: 'View'
        }
      },
      {
        label: 'First Name',
        fieldName: 'FirstName'
    },
    {
        label: 'Last Name',
        fieldName: 'LastName'
    },
    {
        label: 'Email',
        fieldName: 'Email'
    },
    {
        label: 'Phone',
        fieldName: 'Phone'
    }
];
export default class LwcDataTableRowAction extends LightningElement 
{
    @track columns = columns;
    @track contactRow={};
    @track modalContainer = false;
    @wire(fetchContact)wireContact;

    handleRowAction(event)
    {
        const dataRow = event.detail.row;
        window.console.log('dataRow@@ ' + JSON.stringify(dataRow));
        this.contactRow=dataRow;
        window.console.log('contactRow## ' + JSON.stringify(this.contactRow));
        this.modalContainer=true;
    }
    closeModalAction(){
        this.modalContainer=false;
       }

}