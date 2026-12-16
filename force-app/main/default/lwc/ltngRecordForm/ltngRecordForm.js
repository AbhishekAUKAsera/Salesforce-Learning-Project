/* eslint-disable  no-alert*/
import { LightningElement, api } from 'lwc';
import ACCOUNT_NAME from '@salesforce/schema/Account.Name';
import ACCOUNT_INDUSTRY from '@salesforce/schema/Account.Industry';

export default class LtngRecordForm extends LightningElement 
{
    /* 
     force:hasRecordId - recordId
     force:hasSobjectName - objectApiName
    */
   @api recordId;
   @api objectApiName;
   fields = [ACCOUNT_NAME, ACCOUNT_INDUSTRY];

   handleSuccess()
   {
       alert(' Success Called ');
   }

}