import { LightningElement, wire, track } from 'lwc';
import { getPicklistValues, getPicklistValuesByRecordType, getObjectInfo} from 'lightning/uiObjectInfoApi';
import ACCOUNT_SOURCE from '@salesforce/schema/Account.AccountSource';
import ACCOUNT_OBJECT from '@salesforce/schema/Account';

/* getPicklistValues -
   RecordTypeId - Required
   FieldApiName - Required
*/
/* getPicklistValuesByRecordType -
   objectApiName - Required(Api Name of Your Object)
   recordTypeId - Required (Real One)
*/
export default class PicklistDemoAgain extends LightningElement 
{
    @track picklistValues;
    @track error;
    @track value;
    @track picklistValuesByRecordType;
    @track AccountTypeByRecordType;

    //'012000000000000AAA' is a dummy record Type Id..
    @wire(getPicklistValues, { recordTypeId: '012000000000000AAA', fieldApiName: ACCOUNT_SOURCE })
    wiredPicklistValue({data, error}){
        if(data)
        {
            this.picklistValues = data.values;
            this.error = undefined;
            console.log('Picklist Values are ', this.picklistValues);
        }
        if(error)
        {
            this.error = error;
            console.log(`Error While Fetching Picklist Values ${error}`);
        }
    }
    @wire(getPicklistValuesByRecordType, {objectApiName : ACCOUNT_OBJECT, recordTypeId : '0125g000001vPqL'})
    wiredRecordtypeValues({data, error}){
        if(data)
        {
            console.log('Picklist Values by Record Type are  ', data.picklistFieldValues.Industry.values);
            this.picklistValuesByRecordType = data.picklistFieldValues.Industry.values;
            this.AccountTypeByRecordType = data.picklistFieldValues.Type.values;
        }
        if(error)
        {
            console.log('error ', error)
        }

    }
    @wire(getObjectInfo, { objectApiName: ACCOUNT_OBJECT })
    wiredObject({data, error})
    {
        if(data)
        {
            console.log('OBJECT INFORMATION ', data);
            console.table(data);
        }
        if(error)
        {
            console.log('ERROR INFORMATION ', error);
        }
    }
    
    handleChange()
    {

    }
}