import { LightningElement, track, wire} from 'lwc';
import getAccountRecordsList from '@salesforce/apex/AccountController.getAccountRecordsList';
export default class LwcSelectedRecordId extends LightningElement
{
    @track recordIdVal
    @wire(getAccountRecordsList) accounts;
    handleClick(event)
    {
        const selectedId=event.target.value;
        console.log('RecordID '+ selectedId);
 
        this.recordIdVal = selectedId;
    }
}