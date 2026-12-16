import { LightningElement, api, track } from "lwc";
import fetchFields from "@salesforce/apex/ObjectFieldsCtrl.fetchFields";

export default class ObjectFieldAgain extends LightningElement {
  @api objectApiName;
  ObjectSelected;
  @track fieldNames = [
    { fieldLabel: "Account ID", fieldName: "Id", isSelected: false }
  ];
  @track selectedFields = [];
  @track fetchFields;
  @track showFields = false;
  @track showCheckbox = false;
  @track fieldSelected;
  @track countofFieldSelected = 0;
  @track SelectOption = false;

  connectedCallback() {
    this.DisplayRespectiveFields("Account");
  }
  DisplayRespectiveFields(objName) {
    this.ObjectSelected = objName;
    console.log(" this.ObjectSelected " + this.ObjectSelected);
    fetchFields({ objectName: this.ObjectSelected })
      .then((result) => {
        console.log("In Result Now " + JSON.stringify(result));
        this.fieldNames = Object.assign([], result);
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
    let index = event.currentTarget.dataset.index; //0, 1, 2
    console.log("Index " + index);
    let fieldData = JSON.parse(JSON.stringify(this.fieldNames));
    fieldData[index].isSelected = !fieldData[index].isSelected;
    this.fieldNames = fieldData;
    //console.log("this.fieldNames " + JSON.stringify(this.fieldNames));
    let selectedField = fieldData[index];
    console.log("selectedField " + JSON.stringify(selectedField));
    try {
      let selFieldsMap = {};
      selFieldsMap[selectedField.fieldName] = selectedField;
      console.log('selFieldsMap ' + JSON.stringify(selFieldsMap));
      let fieldDetail = selFieldsMap[selectedField.fieldName];
      let selectionValue = selectedField.isSelected;

      if (
        selectedField.isSelected === true &&
        !this.selectedFields.includes(selectedField.fieldName)
      ) {
        this.selectedFields.push(selectedField.fieldName);
        console.log(
          "this.selectedFields in if " + JSON.stringify(this.selectedFields)
        );
      }
      if (
        selectedField.isSelected === false &&
        this.selectedFields.includes(selectedField.fieldName)
      ) {
        const selectedFieldIndex = this.selectedFields.indexOf(
          selectedField.fieldName
        );
        if (selectedFieldIndex > -1) {
          this.selectedFields.splice(selectedFieldIndex, 1); // 2nd parameter means remove one item only
          console.log(
            "this.selectedFields in if " + JSON.stringify(this.selectedFields)
          );
        }
      }
      this.countofFieldSelected = this.selectedFields.length;
      console.log("this.countofFieldSelected " + this.countofFieldSelected);
      if (this.countofFieldSelected >= 1) {
        this.SelectOption = true;
      } else {
        this.SelectOption = false;
      }
    } catch (exc) {
      console.log(exc);
    }
    /*
    for (let i = 0; i < this.fieldNames.length; i++) {
      if (this.fieldNames[i].fieldName == selectedFieldName) {
        if (
          fieldData[i].isSelected == true &&
          !this.selectedFields.includes(selectedFieldName)
        ) {
          this.selectedFields.push(selectedFieldName);
          this.countofFieldSelected += 1;
          console.log("this.countofFieldSelected " + this.countofFieldSelected);
          console.log("this.selectedFields " + this.selectedFields);
        }

        if (
          fieldData[i].isSelected == false &&
          this.selectedFields.includes(selectedFieldName)
        ) {
          const index = this.selectedFields.indexOf(selectedFieldName);
          if (index > -1) {
            // only splice array when item is found
            this.selectedFields.splice(index, 1); // 2nd parameter means remove one item only
            this.countofFieldSelected -= 1;
          }
          console.log("this.countofFieldSelected " + this.countofFieldSelected);
          console.log("this.selectedFields " + this.selectedFields);
        }
      }
    }
    

    if (this.countofFieldSelected >= 1) {
      this.SelectOption = true;
    } else {
      this.SelectOption = false;
    }*/
    //FIRING THE CUSTOM EVENT FOR THE SELECTED FIELD:
    const selectEvent = new CustomEvent("select", {
      detail: { fieldNames: this.selectedFields, fieldsDetail: selectedField } //selectedfield and its detail..
    });
    this.dispatchEvent(selectEvent);
  }
}