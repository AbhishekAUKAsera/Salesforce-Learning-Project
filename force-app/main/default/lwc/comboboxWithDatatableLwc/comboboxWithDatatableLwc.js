import { LightningElement, track} from 'lwc';
import getAccountsForCombobox from '@salesforce/apex/ComboboxWithDatatableClass.getAccountsForCombobox';
import getContacts from '@salesforce/apex/ComboboxWithDatatableClass.getContacts';

const columns = [
    {label : 'Contact Name', fieldName : 'Name'},
    {label : 'Contact Email', fieldName : 'Email'},
]
export default class ComboboxWithDatatableLwc extends LightningElement {
    @track value='';
    @track optionsArray = [];
    @track cardVisible = false;
    @track columns = columns;
    @track data;

    get options(){
        return this.optionsArray;
    }

    connectedCallback(){
        getAccountsForCombobox()
         .then(response => {
            console.log('Account Data ' + JSON.stringify(response));
            let arr = [];
            for(var i = 0; i < response.length; i++){
                arr.push({label : response[i].Name, value : response[i].Id});
            }
            console.log('ARRAY DATA ' + JSON.stringify(arr));
            this.optionsArray = arr;
         })
         .catch(error => {
            console.log('ERROR ' + error);
         })
    }
    handleChangeValue(event){
        this.cardVisible = true;
        this.value = event.target.value;
        console.log('SELECTED ACCOUNT ID ' + JSON.stringify(this.value));
        getContacts({SelectedAccountId : this.value})
        .then(result => {
            this.data = result;
            console.log('Contacts Related To Account ' + JSON.stringify(this.data));
        })
        .catch(error => {
            window.alert('ERROR ' + error);
        })
    }
}