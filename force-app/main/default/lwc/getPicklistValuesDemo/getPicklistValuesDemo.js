import { LightningElement, wire} from 'lwc';
import { getObjectInfo } from 'lightning/uiObjectInfoApi';
import { getPicklistValues } from 'lightning/uiObjectInfoApi';
import ACCOUNT_OBJECT from '@salesforce/schema/Account';
import INDUSTRY_FIELD from '@salesforce/schema/Account.Industry';

export default class GetPicklistValuesDemo extends LightningElement {
    picklistValue;

    @wire(getObjectInfo, {objectApiName : ACCOUNT_OBJECT})
    objectInfo

    @wire(getPicklistValues, {recordTypeId : '$objectInfo.data.defaultRecordTypeId', fieldApiName : INDUSTRY_FIELD})
    IndustryPicklistValues;

    get PicklistData(){
        console.log('getter mein picklist data ' + JSON.stringify(this.IndustryPicklistValues.data));
        return this.IndustryPicklistValues.data;
    }


    handleChange(event){
        this.picklistvalue = event.target.value;
    }

}