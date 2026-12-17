import { LightningElement, wire } from "lwc";
import getAccountList from "@salesforce/apex/accountControl.getAccountList";
import updateAccountDetails from "@salesforce/apex/accountControl.updateAccountDetails";
import { ShowToastEvent } from "lightning/platformShowToastEvent";

const columns = [
  { label: "Name", fieldName: "Name", editable: true },
  { label: "Website", fieldName: "Website", editable: true },
  { label: "Phone", fieldName: "Phone", editable: true }
];

export default class LwcDataTableWithInlineEditDemo extends LightningElement {
  columns = columns;
  data = [];
  saveDraftValue = [];

  @wire(getAccountList)
  accountData(result) {
    console.log("RESULT in lwcDataTableWithInlineEditDemo : " + JSON.stringify(result));
    if (result.error) {
      this.data = undefined;
    } else if (result.data) {
      this.data = result.data;
      console.log("this.data in lwcDataTableWithInlineEditDemo :" + JSON.stringify(this.data));
    }
  }
  handleSave(event) {
    const updatedField = event.detail.draftValues;
    //[{"Website":"www.Salesforce.com","Id":"0015g00000qPOE0AAO"}]
    console.log("Updated Field in lwcDataTableWithInlineEditDemo : " + JSON.stringify(updatedField));

    updateAccountDetails({ AccountData: updatedField })
      .then((result) => {
        console.log("apex result in lwcDataTableWithInlineEditDemo : " + JSON.stringify(result));
        this.dispatchEvent(
          new ShowToastEvent({
            title: result,
            message: result,
            variant: "success"
          })
        );
      })
      .catch((error) => {
        console.error("ERROR " + JSON.stringify(error));
      });
  }
}