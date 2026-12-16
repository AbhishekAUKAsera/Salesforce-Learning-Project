import { LightningElement, track} from 'lwc';
import getAccounts from '@salesforce/apex/ComboboxDemo.getAccounts';

export default class LwcCombobox extends LightningElement {

    @track value='';
    @track statusValue='';
    @track accOption = [];

    get options(){
        return this.accOption;
    }
    get Statusoptions(){
        return [
                    {label : 'Reader', value : 'reader'},
                    {label: 'Writer', value : 'writer'},
                    {label : 'Literature', value : 'literature'}
            ];
    }
    connectedCallback(){
        getAccounts()
         .then(result => {
            console.log('RESULT ' + JSON.stringify(result));
            let arr = [];
            for(var i = 0; i < result.length; i++){
                arr.push({label : result[i].Name, value : result[i].Id})
            }
            this.accOption = arr;
            console.log('ACCOPTION ' + JSON.stringify(this.accOption));
         })
    }
    handleChange(event){
        this.value = event.target.value;
        console.log('VALUE WITH TARGET ' + this.value);
        this.value = event.detail.value;
        console.log('VALUE WITH DETAIL ' + this.value);
    }
    handleStatusChange(event){
        this.statusValue = event.target.value;
        console.log('STATUS VALUE WITH TARGET ' + this.statusValue);
    }
}