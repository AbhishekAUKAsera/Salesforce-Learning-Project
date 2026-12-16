import { LightningElement, api, wire } from "lwc";
import getAccountWithContacts from "@salesforce/apex/AccountContactController.getAccountWithContacts";

export default class AccountContactList extends LightningElement {
  @api recordId;
  account;
  contacts = [];
  columns = [
    { label: 'First Name', fieldName: 'FirstName' },
    { label: 'Last Name', fieldName: 'LastName' },
    { label: 'Email', fieldName: 'Email' }
];
  @wire(getAccountWithContacts, { accountId: "$recordId" })
  wiredAccountContacts({ error, data }) {
    if (data) {
      const parsedData = JSON.parse(data);
      console.log("ParsedData " + parsedData);
      //{"contacts":[],"account":{"attributes":{"type":"Account","url":"/services/data/v66.0/sobjects/Account/0015g00000xWz28AAC"},"Id":"0015g00000xWz28AAC","Name":"AB Devilliers","Industry":"Healthcare"}}
      console.log("ParsedData with stringify " + JSON.stringify(parsedData));
      this.account = parsedData.account;
      this.contacts = parsedData.contacts;
    } else if (error) {
      this.error = error;
      console.error("Error fetching account with contacts " + error);
    }
  }

  get accountName() {
    return this.account ? this.account.Name : '';
  }

  get Industry(){
    return this.account ? this.account.Industry : '';
  }
}