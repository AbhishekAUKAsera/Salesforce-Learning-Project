import { LightningElement, api, wire } from "lwc";
import jsPDFLibrary from "@salesforce/resourceUrl/jsPDFLibrary";
import { loadScript } from "lightning/platformResourceLoader";
import { getRecord, getFieldValue } from "lightning/uiRecordApi";

import NAME_FIELD from "@salesforce/schema/Account.Name";
import PHONE_FIELD from "@salesforce/schema/Account.Phone";
import RATING_FIELD from "@salesforce/schema/Account.Rating";
import TYPE_FIELD from "@salesforce/schema/Account.Type";
import WEBSITE_FIELD from "@salesforce/schema/Account.Website";
import INDUSTRY_FIELD from "@salesforce/schema/Account.Industry";
import ANNUAL_REVENUE_FIELD from "@salesforce/schema/Account.AnnualRevenue";
import BILLING_STREET_FIELD from "@salesforce/schema/Account.BillingStreet";

const fields = [
  NAME_FIELD,
  PHONE_FIELD,
  RATING_FIELD,
  TYPE_FIELD,
  WEBSITE_FIELD,
  INDUSTRY_FIELD,
  ANNUAL_REVENUE_FIELD,
  BILLING_STREET_FIELD
];

export default class GeneratePdfCmp extends LightningElement {

  jsPDFInitialized = false;

  @api recordId;
  accountName;
  phone;
  rating;
  type;
  website;
  industry;
  annualRevenue;
  billingStreet;

  @wire(getRecord, { recordId: "$recordId", fields })
  accountData({ data, error }) {
    if (data) {
      console.log("DATA " + JSON.stringify(data));
      this.accountName = getFieldValue(data, NAME_FIELD);
      this.phone = getFieldValue(data, PHONE_FIELD);
      this.rating = getFieldValue(data, RATING_FIELD);
      this.type = getFieldValue(data, TYPE_FIELD);
      this.website = getFieldValue(data, WEBSITE_FIELD);
      this.industry = getFieldValue(data, INDUSTRY_FIELD);
      this.annualRevenue = getFieldValue(data, ANNUAL_REVENUE_FIELD);
      this.billingStreet = getFieldValue(data, BILLING_STREET_FIELD);
    } else if (error) {
      console.log("Error value Parse " + JSON.stringify(error));
    }
  }

  renderedCallback() {
    if (!this.jsPDFInitialized) {
      this.jsPDFInitialized = true;
      loadScript(this, jsPDFLibrary)
        .then(() => {
          console.log("jsPDF library loaded successfully");
        })
        .catch((error) => {
          console.log("Error loading jsPDF library", error);
        });
    }
  }

    generatePDF() {
        if (this.jsPDFInitialized) {
            try {
              /*
                // Make sure to correctly reference the loaded jsPDF library.
                const doc1 = new window.jspdf.jsPDF();
                // Add content to the PDF.
                doc1.text('Hello PDF!', 10, 10);
                // Save the PDF.
                doc1.save('Sample.pdf');
                doc1.text('Hello, World!', 10, 10); // Adds "Hello, World!" at position (10, 10)
                doc1.text('Centred Text', 105, 20, { align: 'center' }); // Adds centered text at position (105, 20)
                doc1.save('myfile.pdf'); // Saves the PDF as "myfile.pdf"
                doc1.addPage(); // Adds a new page with default orientation and format
                doc1.addPage('landscape', 'a4'); // Adds a new landscape-oriented A4 page
                doc1.setFontSize(18); // Sets the font size to 18pt
                doc1.text('Large Text', 10, 30); // Applies the font size to this text
                */
                //---------------------------------------2ND WAY-------------------------------------------------------

                //Create a instance of jsPDF to generate PDF
                const { jsPDF } = window.jspdf;
                const doc = new jsPDF();
                doc.text("Account Information", 70, 20);
                //Image in base64 format
                const imgData = "base64 format Image";
                doc.addImage(imgData, "JPEG", 140, 25, 55, 35);
                doc.line(60, 24, 145, 24);
                doc.setLineWidth(2);
                doc.setFontSize(14);
                doc.setFont("arial black");
                doc.text('Account Name:', 30, 60);
                doc.text('Type:', 30, 70);
                doc.text('Industry:', 30, 80);
                doc.text('Annual Revenue:', 30, 90);
                doc.text('Website:', 30, 100);
                doc.text('Billing Street:', 30, 110);
                doc.text(this.accountName, 70, 60);
                doc.text(this.type, 70, 70);
                doc.text(this.industry, 70, 80);
                doc.text(this.annualRevenue.toString(), 70, 90);
                doc.text(this.website, 70, 100);
                doc.text(this.billingStreet, 70, 110);
            
                doc.save('AccountInformation.pdf');
            } catch (error) {
                console.log("Error in generating PDF ", JSON.stringify(error));
            }
        }else{
            console.error("jsPdf library is not loaded");
        }
    }
}