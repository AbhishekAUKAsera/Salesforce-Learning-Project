import { LightningElement, api, wire } from 'lwc';
import { getRecord, updateRecord, getFieldValue } from "lightning/uiRecordApi";
import { ShowToastEvent } from "lightning/platformShowToastEvent";

// import schemas
import NAME from "@salesforce/schema/Account.Name";
import PHONE from "@salesforce/schema/Account.Phone";
import WEBSITE from "@salesforce/schema/Account.Website";

export default class UpdateRecordExample extends LightningElement 
{
    @api recordId;
    disabled;

    @wire(getRecord, { recordId: "$recordId", fields: [NAME, PHONE, WEBSITE] })
    account;

    get name() 
    {
        return getFieldValue(this.account.data, NAME);
    }

    get phone() 
    {
        return getFieldValue(this.account.data, PHONE);
    }

    get website() 
    {
        return getFieldValue(this.account.data, WEBSITE);
    }

    handleChange(event) 
    {
        if (!event.target.value) {
            event.target.reportValidity();
            this.disabled = true;
        } else {
            this.disabled = false;
        }
    }

}