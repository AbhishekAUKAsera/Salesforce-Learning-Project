import { LightningElement, wire, api} from 'lwc';
import { getPicklistValues } from 'lightning/uiObjectInfoApi';
import STAGE from '@salesforce/schema/Opportunity.StageName';

export default class LwcPicklistWithRecordtype extends LightningElement 
{
    @api recordId;
    @wire(getPicklistValues,
        {
            recordTypeId : '$recordId',
            fieldApiName: STAGE
        }
    )
    stageValues;
}