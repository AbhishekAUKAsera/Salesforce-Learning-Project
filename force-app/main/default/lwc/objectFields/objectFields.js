import { LightningElement, api, track } from "lwc";
import DisplayFields from "@salesforce/apex/kapilSirController.DisplayFields";
import createGlobalSettingRecord from "@salesforce/apex/kapilSirController.createGlobalSettingRecord";

export default class ObjectFields extends LightningElement {
  @api objectApiName;
  ObjectSelected;
  @track fieldNames;
  @track SelectedFields = [];
  @track fetchFields;
  @track showFields = false;
  @track showCheckbox = false;
  @track fieldSelected;

  DisplayRespectiveFields(event) {
    this.ObjectSelected = event.detail;
    console.log(" this.ObjectSelected " + this.ObjectSelected);
    DisplayFields({ selectedObject: event.detail })
      .then((result) => {
        this.fieldNames = result;
        this.showFields = true;
        console.log("this.fieldNames " + JSON.stringify(this.fieldNames));
      })
      .catch((error) => {
        console.log(
          "value in DisplayObjects calling Imperatively..: " +
            JSON.stringify(error)
        );
      });
  }
  fetchSelectedField(event) {
    let selectedFieldName = event.currentTarget.dataset.id;
    var fieldData = JSON.parse(JSON.stringify(this.fieldNames));
    console.log("Clicked Field Name " + selectedFieldName);
    this.SelectedFields.push(selectedFieldName);
    for (let i = 0; i < this.fieldNames.length; i++) {
        if (this.fieldNames[i].fieldName == selectedFieldName) {
          fieldData[i].isSelected = !fieldData[i].isSelected;
        }
    }
    this.fieldNames = fieldData;
    console.log('this.SelectedFields ' + this.SelectedFields);
  }
  
}