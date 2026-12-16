import { LightningElement, api } from "lwc";
import getChildDetails from "@salesforce/apex/GetContactOpportunityDetails.getChildDetails";

//Declaring the columns for the Opportunity Datatable
const columns1 = [
  { label: "Opportunity Id", fieldName: "Id" },
  { label: "Opportunity Name", fieldName: "Name" }
];

//Declaring the columns for the Contact Datatable
const columns2 = [
  { label: "Contact Id", fieldName: "Id" },
  { label: "Name", fieldName: "Name" }
];
export default class GetChildRecordInLwcBySalesforceNoob extends LightningElement {
  @api buttonLabel = "Show";
  OpportunityData = []; //This array will store Opportunity Details
  contactData = []; //This array will store Contact Details

  OpportunityTempArray = [];
  contactTempArray = [];

  columns1 = columns1;
  columns2 = columns2;

  @api recordId;
  @api showDatatable = false;

  handleShow(event) {
    if (event.target.label == "Show") {
      this.buttonLabel = "Hide";
      this.showDatatable = true;
    } else if (event.target.label == "Hide") {
      this.buttonLabel = "Show";
      this.showDatatable = false;
    }
  }
  connectedCallback() {
    getChildDetails({ recId: this.recordId })
      .then((res) => {
        let tempRecords = res;
        console.log("TEMP RECORDS" + JSON.stringify(tempRecords));

        //Create two Object for storing the Opportunities and contact Details
        let temp = tempRecords.map((row) => {
          return Object.assign({
            OppName: row.Opportunities,
            contactName: row.Contacts
          });
        });
        console.log("TEMP >>" + JSON.stringify(temp));
        temp.forEach((element) => {
          this.OpportunityTempArray = element.OppName;
          console.log(
            "OpportunityTempArray : " +
              JSON.stringify(this.OpportunityTempArray)
          );
          this.contactTempArray = element.contactName;
          console.log(
            "ContactTempArray : " + JSON.stringify(this.contactTempArray)
          );
        });
        this.OpportunityData = this.OpportunityTempArray;
        this.contactData = this.contactTempArray;
      })
      .catch((error) => {
        console.error("error " + JSON.stringify(error));
      });
  }
}