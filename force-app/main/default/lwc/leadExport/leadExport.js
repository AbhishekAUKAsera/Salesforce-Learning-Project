import { LightningElement, wire} from 'lwc';
import SHEETJS from '@salesforce/resourceUrl/SheetJs';
import {loadScript} from 'lightning/platformResourceLoader';
import getLeadData from '@salesforce/apex/LeadExportController.getLeadData';

import NAME_FIELD from '@salesforce/schema/Lead.Name';
import COMPANY_FIELD from '@salesforce/schema/Lead.Company';
import EMAIL_FIELD from '@salesforce/schema/Lead.Email';
import PHONE_FIELD from '@salesforce/schema/Lead.Phone';

const COLS = [
               {label : 'Name', fieldName: NAME_FIELD.fieldApiName},
               {label : 'company', fieldName : COMPANY_FIELD.fieldApiName},
               {label : 'Email', fieldName : EMAIL_FIELD.fieldApiName},
               {label : 'Phone', fieldName : PHONE_FIELD.fieldApiName, type : 'phone'}
            ];

export default class LeadExport extends LightningElement {
    @wire(getLeadData) leadRecords;
    columns = COLS;
    sheetJsInitialized = false;

    connectedCallback(){
        if(!this.sheetJsInitialized){
            loadScript(this, SHEETJS)
              .then(() => {
                  this.sheetJsInitialized = true;
                  console.log('Sheet JS Loaded');
              })
              .catch((error) => {
                 console.error('Error loading SheetsJS', error);
              })
        }
    }

    handleExport(){
        if(!this.sheetJsInitialized){
            console.warn('SheetJS library not loaded yet');
            return;
        }
        const ws = XLSX.utils.json_to_sheet(this.leadRecords.data);
        this.leadRecords.data.forEach((lead, index) => {
            const rowNumber = index + 2; //
            // Apply style to Email
            ws[`D${rowNumber}`].s = {
                font: { bold: true },
                fill: { fgColor: { rgb: 'FF0000' } }
            };

            // Apply style to Phone
            ws[`E${rowNumber}`].s = {
                font: { bold: true },
                fill: { fgColor: { rgb: 'FF0000' } }
            };
        });
        const wb = XLSX.utils.book_new();
        XLSX.utils.book_append_sheet(wb, ws, 'Leads');
        XLSX.writeFile(wb, 'LeadExport.xlsx');
    }
}