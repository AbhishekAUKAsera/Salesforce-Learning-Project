import { LightningElement, wire, track, api } from "lwc";
import { ShowToastEvent } from "lightning/platformShowToastEvent";

import fetchAccountContactRecords from "@salesforce/apex/AccountContactController.fetchAccountContactRecords";

export default class GetRelatedContactRecord extends LightningElement {
  contactRecords;

  @api recordId;
  @api objectApiName;

  @wire(fetchAccountContactRecords, { accountId: "$recordId" })
  contactRec({ error, data }) {
    if (data) {
      this.contactRecords = data;
      console.log('CONTACT RECORDS ' + JSON.stringify(this.contactRecords));
    } else if (error) {
      console.log("Error: ", error);
    }
  }
}