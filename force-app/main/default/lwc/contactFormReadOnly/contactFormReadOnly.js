import { LightningElement, api } from 'lwc';
import CONTACT_OBJECT from "@salesforce/schema/Contact";

export default class ContactFormReadOnly extends LightningElement 
{
    objectName = CONTACT_OBJECT;
    @api recordId;
  
    handleLoad(event) {
      console.log(event.type);
      console.log(event.detail);
    }
  
    updateRecordId(event) {
      this.recordId = "0035g00000aIJw6AAG";
    }
}