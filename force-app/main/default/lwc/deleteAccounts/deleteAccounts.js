import { LightningElement, wire } from "lwc";
import { ShowToastEvent } from "lightning/platformShowToastEvent";
import { refreshApex } from "@salesforce/apex";
import { deleteRecord } from "lightning/uiRecordApi";
import getAccountList from "@salesforce/apex/AccountController.getAccList";

export default class DeleteAccounts extends LightningElement {
  accounts;
  error;
  wiredAccountsResult;

  @wire(getAccountList)
  wiredAccounts(result) {
    this.wiredAccountsResult = result;
    if (result.data) {
      this.accounts = result.data;
      console.log('Accounts in delete Accounts lwc : ' + JSON.stringify(this.accounts));
      this.error = undefined;
    } else if (result.error) {
      this.error = result.error;
      this.accounts = undefined;
    }
  }

  deleteAccount(event) {
    const recordId = event.target.dataset.recordid;
    console.log('RecordID ' + recordId);
    deleteRecord(recordId)
      .then(() => {
        this.dispatchEvent(
          new ShowToastEvent({
            title: "Success",
            message: "Account Deleted",
            variant: "success"
          })
        );
        return refreshApex(this.wiredAccountsResult);
      })
      .catch((error) => {
        console.error("Delete failed for " + recordId, JSON.stringify(error));
        const detail =
          (error && error.body && error.body.message) ||
          (error && error.body && error.body.output && error.body.output.errors &&
            error.body.output.errors.map((e) => e.message).join(", ")) ||
          "Unknown error";
        this.dispatchEvent(
          new ShowToastEvent({
            title: "Error deleting record",
            message: detail,
            variant: "error"
          })
        );
      });
  }
}