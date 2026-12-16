import { LightningElement, api } from "lwc";
import {
  FlowNavigationNextEvent,
  FlowNavigationFinishEvent
} from "lightning/flowSupport";
import { ShowToastEvent } from "lightning/platformShowToastEvent";

export default class RecordCreationFormComponent extends LightningElement {
  @api availableActions = [];
  @api objectApiName;
  @api title;
  @api parentRecordId;
  @api recordIdAfterSave;
  @api message;
  @api fields;
  @api parentFieldApiName;
  fieldsList;

  connectedCallback() {
    if (this.fields) {
      this.fieldsList = this.fields.split(",");
    }
  }
  handleSuccess(event) {
    const evt = new ShowToastEvent({
      title: "Record created",
      message: this.message + " with record id: " + event.detail.id,
      variant: "Success"
    });
    this.dispatchEvent(evt);
    this.recordIdAfterSave = event.detail.id;
    this.handleGoNext();
  }
  handleGoNext() {
    if (this.recordIdAfterSave && this.recordIdAfterSave.startsWith("006")) {
      const finishEvent = new FlowNavigationFinishEvent();
      this.dispatchEvent(finishEvent);
    }
    //check if Next is allowed on this screen
    if (this.availableActions.find((action) => action === "NEXT")) {
      //navigate to next screen
      const navigateNextEvent = new FlowNavigationNextEvent();
      this.dispatchEvent(navigateNextEvent);
    }
  }
  handleSubmit(event){
    event.preventDefault();
    const fields = event.detail.fields;
    console.log(this.parentFieldApiName);
    console.log(fields[this.parentFieldApiName]);
    fields[this.parentFieldApiName] = this.parentRecordId;
    this.template.querySelector('lightning-record-form').submit(fields);
  }
}