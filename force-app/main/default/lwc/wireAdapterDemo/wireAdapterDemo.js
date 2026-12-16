import { LightningElement, api, wire} from 'lwc';
import { getRecord, getFieldValue } from 'lightning/uiRecordApi';

//import NAME_FIELD from '@salesforce/schema/Account.Name';
//import PHONE_FIELD from '@salesforce/schema/Account.Phone';

const FIELDS = ['Account.Name', 'Account.Phone']

export default class WireAdapterDemo extends LightningElement {
    @api recordId;

    //1stWay
    //but by 1st way we need to import the references of field on line 4 and 5.
    /*@wire(getRecord, {recordId : '$recordId', fields : [NAME_FIELD, PHONE_FIELD]})
      record; */

    //2ndWay
    //but by 2nd way we dont need to import the references of field on line 4 and 5.
    @wire(getRecord, {recordId : '$recordId', fields : ['Account.Name', 'Account.Phone']})
    record;

    //3rdWay
    //but by 3rd way we dont need to import the references of field on line 4 and 5 we need to define const variable.
    @wire(getRecord, {recordId : '$recordId', fields : FIELDS})
    record;

    get name(){
        //1stway
        //return this.record.data ? getFieldValue(this.record.data, NAME_FIELD) : '';

        //2nd way
        //return this.record.data ? getFieldValue(this.record.data, 'Account.Name') : '';

        //3rd way
        return this.record.data.fields.Name.value;
    }
    get phone(){
        //1stway
        //return this.record.data ? getFieldValue(this.record.data, PHONE_FIELD) : '';

        //2nd way
        //return this.record.data ? getFieldValue(this.record.data, 'Account.Phone') : '';

        //3rd way
        return this.record.data.fields.Phone.value;
    }
}