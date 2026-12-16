import { LightningElement, track} from 'lwc';
import getContactDetails from '@salesforce/apex/GetChild.getContactDetails';

export default class TreeGridDemo extends LightningElement {
    @track gridColumns=[
        {
            type : 'text',
            fieldName : 'Name',
            label : 'Name'
        },
        {
            type : 'text',
            fieldName : 'FirstName',
            label : 'First Name'
        },
        {
            type : 'text',
            fieldName : 'LastName',
            label : 'Last Name'
        }
    ];

    @track gridData;

    connectedCallback(){
        //imperative Method Calling
        getContactDetails()
        .then(result => {
            console.log('RESULT ' + JSON.stringify(result));
            var tempContact = JSON.parse(JSON.stringify(result));
            console.log('tempContact ' + JSON.stringify(tempContact));
            for(var i=0; i < tempContact.length; i++){
//Whenever we defined any var variable then in the starting its value is undefined..
                var newContact = tempContact[i]['Contacts'];
                console.log('newContact ' + JSON.stringify(newContact));
                if(newContact){
                    tempContact[i]._children = newContact;
                    console.log('tempContact[i]._children ' + JSON.stringify(newContact));
                    delete tempContact[i].Contacts;
                }
            }
           // this.gridData = tempContact[i]._children;
           this.gridData = tempContact;
        })
        .catch(error => {
            console.log('Error in catch ' + JSON.stringify(error));
        })
    }
    getSelectedRows(event){
        const selectedRows = event.detail.selectedRows;
        console.log('SELECTED ROWS ' + JSON.stringify(selectedRows));
        for(var i = 0; i < selectedRows.length; i++){
            console.log('SELECTED VALUE ' + JSON.stringify(selectedRows[i].FirstName));
        }
    }
}