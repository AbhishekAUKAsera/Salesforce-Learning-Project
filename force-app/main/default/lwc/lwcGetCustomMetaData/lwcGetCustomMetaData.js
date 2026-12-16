import { LightningElement, track, wire } from 'lwc';
import { getRecord } from 'lightning/uiRecordApi';

export default class LwcGetCustomMetaData extends LightningElement 
{
    @track studentMetaObj = {};    
    
    @wire(getRecord, { recordId: 'm085g000000liCXAAY', fields: ['StudentMeta__mdt.MasterLabel', 'StudentMeta__mdt.DeveloperName', 'StudentMeta__mdt.Phone__c', 'StudentMeta__mdt.Email__c'] })
    userData({error, data}) {
        if(data) {
            console.log('data' + JSON.stringify(data));
            let metaDataVal = data.fields;
            this.studentMetaObj = {
                MasterLabel : metaDataVal.MasterLabel.value,
                DeveloperName: metaDataVal.DeveloperName.value,
                Phone: metaDataVal.Phone__c.value,
                Email: metaDataVal.Email__c.value,
            }
            console.log('studentMetaObj' + JSON.stringify(this.studentMetaObj));
        } 
        else if(error) {
            window.console.log('error ====> '+JSON.stringify(error))
        } 
    }
}