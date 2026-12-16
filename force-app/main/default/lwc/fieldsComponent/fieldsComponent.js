import { LightningElement, api, track } from "lwc";
import DisplayFields from "@salesforce/apex/kapilSirController.DisplayFields";
import createGlobalSettingRecord from "@salesforce/apex/kapilSirController.createGlobalSettingRecord";

export default class FieldsComponent extends LightningElement {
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
  selectItem(event) {
    // this.showFields = false;
    let selectedFieldName = event.currentTarget.dataset.id;
    var fieldData = JSON.parse(JSON.stringify(this.fieldNames));
    console.log("selectedVal " + selectedFieldName);
    this.SelectedFields.push(selectedFieldName);
    for (let i = 0; i < this.fieldNames.length; i++) {
      if (this.fieldNames[i].fieldName == selectedFieldName) {
        fieldData[i].isSelected = !fieldData[i].isSelected;
      }
    }
    this.fieldNames = fieldData;
    // this.showFields = true;
  }
  saveRecord() {
    createGlobalSettingRecord({
      SelectedObject: this.ObjectSelected,
      SelectedFields: this.SelectedFields
    })
      .then((result) => {
        console.log("REsult in saveRecord " + result);
      })
      .catch((error) => {
        console.log("error in saveRecord calling Imperatively..: " + error);
      });
  }
  handleFieldSelect(event) {
    this.fetchFields = event.target.value;
    let index = event.currentTarget.dataset.index;
    this.fieldNames[index].isSelected = event.currentTarget.dataset.value;
    console.log("index  " + index);
    console.log(
      "this.fieldNames[index].isSelected 1 :" +
        this.fieldNames[index].isSelected
    );
    //this.fieldNames[index].isSelected = !this.fieldNames[index].isSelected;
    if (this.fieldNames[index].isSelected === true) {
      this.fieldNames[index].isSelected = false;
      console.log(
        "this.fieldNames[index].isSelected 2 :" +
          this.fieldNames[index].isSelected
      );
    } else {
      this.fieldNames[index].isSelected = true;
      console.log(
        "this.fieldNames[index].isSelected 3 :" +
          this.fieldNames[index].isSelected
      );
    }
    console.log(
      "this.fieldNames[index].isSelected 4 :" +
        this.fieldNames[index].isSelected
    );
    console.log("index 1 " + index);
    let fieldName = JSON.parse(JSON.stringify(this.fieldNames));
    console.log("index 2 " + index);
    this.fieldNames = fieldName;
    console.log("fieldName  " + fieldName);
  }
  onClick() {
    if (this.showFields === true) {
      this.showFields = false;
    }
  }
}