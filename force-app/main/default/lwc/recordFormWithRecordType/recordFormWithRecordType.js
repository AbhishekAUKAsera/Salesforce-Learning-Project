import { LightningElement, api, track, wire } from 'lwc';
import { getObjectInfo } from 'lightning/uiObjectInfoApi';
import ACCOUNT_OBJECT from '@salesforce/schema/Account';

export default class RecordFormWithRecordType extends LightningElement 
{
    // Flexipage provides recordId and objectApiName
    @api recordId;
    @api objectApiName;

    @track objectInfo;

    @wire(getObjectInfo, {objectApiName : ACCOUNT_OBJECT})
    objectInfo;

    get recordTypeId()
    {
        const rtis = this.objectInfo.data.recordTypeInfos;
        console.log('rtis', rtis);
        return Object.keys(rtis).find(rti => rtis[rti].name === 'Special Account');
    }
}