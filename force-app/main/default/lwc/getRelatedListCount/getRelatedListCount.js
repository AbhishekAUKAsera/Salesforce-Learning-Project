import { LightningElement, wire, api } from "lwc";
import { getRelatedListCount } from "lightning/uiRelatedListApi";

export default class GetRelatedListCount extends LightningElement {
  @api recordId;
  error;
  relatedData;
  @wire(getRelatedListCount, {
    parentRecordId: "$recordId", //The Id of the parent record that you want to get the related list for
    relatedListId: "Contacts" //The Api Name of the related list object such as Contacts, Opportunities etc.
  })
  listCountHandler({ error, data }) {
    if (data) {
      this.relatedData = data;
      console.log("RELATED DATA " + JSON.stringify(this.relatedData));
      console.log("RELATED DATA COUNT " + JSON.stringify(this.relatedData.count));
      this.error = undefined;
    } else if (error) {
      this.error = error;
      console.log("ERROR " + JSON.stringify(this.error));
      this.responseData = undefined;
    }
  }
}