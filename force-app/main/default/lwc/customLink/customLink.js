import { LightningElement, track } from "lwc";
import fetchAccounts from "@salesforce/apex/AccountController.fetchAccounts";

const COLUMNS = [
  {
    label: "Name",
    fieldName: "AccountURL",
    type: "url",
    typeAttributes: {
      label: {
        fieldName: "Name"
      }
    }
  },
  { label: "Type", fieldName: "Type", type: "text" },
  {
    label: "Phone",
    fieldName: "Phone",
    type: "phone",
    cellAttributes: {
      iconName: "utility:phone_portrait"
    }
  }
];

export default class CustomLink extends LightningElement {
  @track lstAccounts;
  lstColumns = COLUMNS;

  connectedCallback() {
    fetchAccounts()
      .then((response) => {
        this.lstAccounts = response;
        console.log("this.lstAccounts: " + JSON.stringify(this.lstAccounts));
        if (this.lstAccounts) {
          //with the Below step we are appending one field AccountURL in our JSON and when we click on that url the user will navigate to the detail page of account record.
          this.lstAccounts.forEach(
            (item) =>
              (item["AccountURL"] =
                "/lightning/r/Account/" + item["Id"] + "/view")
          );
        }
        console.log(
          "this.lstAccounts after adding New Property AccountURL in that : " +
            JSON.stringify(this.lstAccounts)
        );
      })
      .catch((error) => {
        console.log("Error: " + error);
      });
  }
}