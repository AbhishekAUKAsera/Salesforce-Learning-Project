import { LightningElement, wire, api, track } from "lwc";
import FindStudentHistory from "@salesforce/apex/StudentHistoryController.FindStudentHistory";
import { refreshApex } from "@salesforce/apex";
import { updateRecord } from "lightning/uiRecordApi";

import { ShowToastEvent } from "lightning/platformShowToastEvent";
import NAME_FIELD from "@salesforce/schema/Student_History__c.Name";
import NEWVALUE_FIELD from "@salesforce/schema/Student_History__c.New_Value__c";
import OLDVALUE_FIELD from "@salesforce/schema/Student_History__c.Old_Value__c";
import RECORDID_FIELD from "@salesforce/schema/Student_History__c.Record_Id__c";
import STUDENTDATA_FIELD from "@salesforce/schema/Student_History__c.Student__c";

const COLS = [
  { label: "Student History Name", fieldName: "Name", editable: true },
  { label: "New Value", fieldName: "New_Value__c", editable: true },
  { label: "Old Value", fieldName: "Old_Value__c" },
  { label: "Record Id", fieldName: "Record_Id__c", type: "id" },
  { label: "Student", fieldName: "Student__c", type: "Id" }
];

/** The delay used when debouncing event handlers before invoking Apex. */
const DELAY = 300;

export default class ApexWireMethodWithStudentParams extends LightningElement {
  @api recordId;
  columns = COLS;
  draftValues = [];
  @track searchKey;

  @wire(FindStudentHistory, { searchKey: "$searchKey" })
  StudentHistories;

  handleKeyChange(event) {
    // Debouncing this method: Do not update the reactive property as long as this function is
    // being called within a delay of DELAY. This is to avoid a very large number of Apex method calls.
    /*const searchKey = event.target.value;
        console.log('SEARCH KEY ' + JSON.stringify(searchKey));
        this.delayTimeout = setTimeout(() => { this.searchKey = searchKey;}, DELAY);
        window.clearTimeout(this.delayTimeout);*/
    this.searchKey = event.target.value;
    console.log("SearchKey " + JSON.stringify(this.searchKey));
  }

  handleSave(event) {
    console.log(
      "event.detail.draftValues " + JSON.stringify(event.detail.draftValues)
    ); //event.detail.draftValues [{"New_Value__c":"Zeptol CR 301","Id":"a03J1000004RNCiIAO"}]
    const fields = {};
    fields[NAME_FIELD.fieldApiName] = event.detail.draftValues[0].Name;
    fields[NEWVALUE_FIELD.fieldApiName] =
      event.detail.draftValues[0].New_Value__c;
    fields[OLDVALUE_FIELD.fieldApiName] =
      event.detail.draftValues[0].Old_Value__c;
    fields[RECORDID_FIELD.fieldApiName] =
      event.detail.draftValues[0].Record_Id__c;
    fields[STUDENTDATA_FIELD.fieldApiName] =
      event.detail.draftValues[0].Student__c;

    console.log("FIELDS IN HANDLESAVE " + JSON.stringify(fields)); //{"New_Value__c":"Zeptol CR 301"}

    const recordInput = { fields };

    updateRecord(recordInput)
      .then(() => {
        this.dispatchEvent(
          new ShowToastEvent({
            title: "Success",
            message: "Student History updated",
            variant: "success",
          }),
        );
        // Display fresh data in the datatable
        return refreshApex(this.StudentHistories);
      })
      .catch((error) => {
        this.dispatchEvent(
          new ShowToastEvent({
            title: "Error updating or reloading record",
            message: error.body.message,
            variant: "error"
          })
        );
      });
  }
}