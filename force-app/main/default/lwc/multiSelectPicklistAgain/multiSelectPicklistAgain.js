import { LightningElement, wire, track } from 'lwc';
import { getPicklistValues, getObjectInfo } from 'lightning/uiObjectInfoApi';
import ACCOUNT_OBJECT from '@salesforce/schema/Account';
import INDUSTRY_FIELD from '@salesforce/schema/Account.Industry';

export default class MultiSelectPicklistAgain extends LightningElement {

   lstSelected = [];

    @track lstOptions=[];

    @wire(getObjectInfo, {objectApiName : ACCOUNT_OBJECT})
    accountObjectInfo;

    @wire(getPicklistValues, {recordTypeId: '$accountObjectInfo.data.defaultRecordTypeId', fieldApiName: INDUSTRY_FIELD})
    Industries(data, error){
        if(data && data.data && data.data.values){
            console.log('ABHI ' + JSON.stringify(data.data.values));
            data.data.values.forEach(objPicklist => {
                this.lstOptions.push({
                    label : objPicklist.label,
                    value : objPicklist.value
                })
            });
        }
        if(error){
            console.log('ERROR ' + JSON.stringify(error));
        }
        console.log('lstOptions ' + JSON.stringify(this.lstOptions));
    }

    handleChange(event){
        this.lstSelected = event.detail.value;
        console.log('LSTSELECTED ' + JSON.stringify(this.lstSelected));
    }
}