import { LightningElement, track, wire } from "lwc";
import fetchContact from "@salesforce/apex/ContactController.fetchContact";

// datatable columns
const cols = [
  { label: "Name", fieldName: "Name" },
  { label: "Email", fieldName: "Email" },
  { label: "Phone", fieldName: "Phone", type: "phone" },
  { label: "LeadSource", fieldName: "LeadSource" },
  { label: "Account Id", fieldName: "AccountId" }
];

export default class GenerateCsvLwc extends LightningElement {
  @track columns = cols;
  @track error;
  @track data;

  @wire(fetchContact, {})
  wireResult({ error, data }) {
    if (data) {
      this.data = data;
      console.log("this.data:::: " + JSON.stringify(this.data));
    } else if (error) {
      this.error = error;
      console.log(error);
    }
  }
  // this method validates the data and creates the csv file to download
  downloadCSVFile() {
    let rowEnd = "\n";
    let csvString = "";
    // this set elminates the duplicates if have any duplicate keys
    let rowData = new Set();

    // getting keys from data
    this.data.forEach(function (record) {
      console.log("RECORD AT 37: " + JSON.stringify(record));
      console.log('Object.keys(record) ' + Object.keys(record));
      Object.keys(record).forEach(function (key) {
        console.log("keys: " + JSON.stringify(key));
        console.log("record in object.keys: " + JSON.stringify(record));
        rowData.add(key);
      });
    });
    // Array.from() method returns an Array object from any object with a length property or an iterable object.
    rowData = Array.from(rowData);
    console.log("ROWdata:  " + JSON.stringify(rowData));
    // splitting using ','
    csvString += rowData.join(",");
    console.log("csvString with rowData.join(","):  " + JSON.stringify(csvString));
    csvString += rowEnd;
    console.log("csvString with rowEnd:  " + JSON.stringify(csvString));

    // main for loop to get the data based on key value
    for (let i = 0; i < this.data.length; i++) {
      let colValue = 0;

      // validating keys in data
      for (let key in rowData) {
        if (rowData.hasOwnProperty(key)) {
          // Key value
          // Ex: Id, Name
          let rowKey = rowData[key];
          console.log('rowKey ' + rowKey);
          // add , after every value except the first.
          if (colValue > 0) {
            csvString += ",";
          }
          // If the column is undefined, it as blank in the CSV file.
          let value =
            this.data[i][rowKey] === undefined ? "" : this.data[i][rowKey];
          csvString += '"' + value + '"';
          colValue++;
        }
      }
      csvString += rowEnd;
    }
    console.log('FINAL CSV STRING ' + csvString);
    // Creating anchor element to download
    let downloadElement = document.createElement("a");

    // This  encodeURI encodes special characters, except: , / ? : @ & = + $ # (Use encodeURIComponent() to encode these characters).
    downloadElement.href =
      "data:text/csv;charset=utf-8," + encodeURI(csvString);
    downloadElement.target = "_self";
    // CSV File Name
    downloadElement.download = "Contact Data.csv";
    // below statement is required if you are using firefox browser
    document.body.appendChild(downloadElement);
    // click() Javascript function to download CSV file
    downloadElement.click();
  }
}