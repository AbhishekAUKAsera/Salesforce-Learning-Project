import { LightningElement, track, wire, api} from 'lwc';
import lookUp from '@salesforce/apex/Lookup.search';

export default class CustomLookup extends LightningElement {
    @track boxClass = 'slds-combobox slds-dropdown-trigger slds-dropdown-trigger_click slds-has-focus';
    @track isValueSelected;
    @track records;
    @track selectedName;
    @track inputClass = '';
    @track blurTimeout;
    
    @api objName;
    @api Filter='';
    @api iconName;
    @api searchPlaceholder='Search';

    href = '';
    searchTerm;

    @wire(lookUp, {searchTerm: '$searchTerm', myObject : '$objName', Filter: '$Filter'})
    wiredRecords({error, data}){
        if(data){
            this.error = undefined;
            this.records = data;
            console.log('this.records ' + JSON.stringify(this.records));
        }else if(error){
            this.error = error;
            this.records = undefined;
        }
    }
    handleClick() {
        this.searchTerm = '';
        this.inputClass = 'slds-has-focus';
        this.boxClass = 'slds-combobox slds-dropdown-trigger slds-dropdown-trigger_click slds-has-focus slds-is-open';
    }
    onChange(event) {
        this.searchTerm = event.target.value;
        console.log('SEARCHTERM ' + this.searchTerm);
    }
    onBlur() {
        this.blurTimeout = setTimeout(() =>  {this.boxClass = 'slds-combobox slds-dropdown-trigger slds-dropdown-trigger_click slds-has-focus'}, 300);
    }
    onSelect(event) {
        let selectedId = event.currentTarget.dataset.id;
        console.log('SelectedId ' + selectedId);
        let selectedName = event.currentTarget.dataset.name;
        console.log('selectedName ' + selectedName);
        const valueSelectedEvent = new CustomEvent('lookupselected', {detail:  selectedId });
        this.dispatchEvent(valueSelectedEvent);
        this.isValueSelected = true;
        this.selectedName = selectedName;
        if(this.blurTimeout) {
            clearTimeout(this.blurTimeout);
        }
        this.boxClass = 'slds-combobox slds-dropdown-trigger slds-dropdown-trigger_click slds-has-focus';
    }
    handleRemovePill() {
        this.isValueSelected = false;
    }
}