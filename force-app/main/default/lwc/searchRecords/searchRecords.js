import { LightningElement, wire } from 'lwc';
import { getPicklistValues } from 'lightning/uiObjectInfoApi';
import INDUSTRY_FIELD from '@salesforce/schema/Account.Industry';
import { CurrentPageReference } from 'lightning/navigation';
import {fire} from 'c/pubSub';


export default class SearchRecords extends LightningElement 
{
    accName = '';
    industryValue = '';
    @wire(CurrentPageReference) pageRef;
    @wire(getPicklistValues, { recordTypeId: '012000000000000AAA', fieldApiName: INDUSTRY_FIELD }) //define recordtypeId - 012000000000000AAA
    industryValues;
    handleAccName(event)
    {
        this.accName = event.target.value;
        console.log('this.accName..: ' + this.accName);
    }
    handleChange(event)
    {
        if(event.target.name === 'Industry')
        {
            this.industryValue = event.target.value;
            console.log('this.industryValue..: ' + this.industryValue);
        }
    }
    handleSearchRecs(event)
    {
        let eventdata = {"accName" : this.accName, "industryValue" : this.industryValue};
        console.log('eventdata ' , eventdata);
        fire('searchKey', eventdata);//because of this it will automatically communicate between 2 LWc component. 3 paramaters pagerefernce, eventname, data.
    }
}