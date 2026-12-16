import { LightningElement, track } from "lwc";
import DisplayObjects from "@salesforce/apex/kapilSirController.DisplayObjects";
//import DisplayFields from "@salesforce/apex/kapilSirController.DisplayFields";
//import createGlobalSettingRecord from "@salesforce/apex/kapilSirController.createGlobalSettingRecord";

export default class KapilComboboxComponent extends LightningElement {
  ObjectDefault;
  FieldDefault = "Rating";
  checkboxcount = 0;
  @track checkboxVal;
  @track objectNames;
  @track fieldNames;
  @track SelectedFields = [];
  connectedCallback() {
    DisplayObjects()
      .then((result) => {
        this.objectNames = result;
        console.log('Display Objects from Apex: ' + JSON.stringify(this.objectNames));
      })
      .catch((error) => {
        console.log(
          "value in DisplayObjects calling Imperatively..: " +
            JSON.stringify(error)
        );
      });
  }
  DisplayRespectiveFields(event) {
    this.ObjectDefault = event.target.value;
    console.log("OBJECT SELECTED " + this.ObjectDefault);
    
    const myDemoEvent = new CustomEvent('demoevent',{
      detail:this.ObjectDefault
     });
    this.dispatchEvent(myDemoEvent);

    /*

    DisplayFields({ selectedObject: this.ObjectDefault })
      .then((result) => {
        this.fieldNames = result;
        console.log("FIELDS RESULT " + JSON.stringify(result));
      })
      .catch((error) => {
        console.log("value in DisplayFields calling Imperatively..: " + error);
      });*/
  }
  /*
  handleFieldChange(event) {
    this.FieldDefault = event.target.value;
    console.log("FIELD SELECTED " + this.FieldDefault);
  }
  activeCheckboxesCount(event) {
    if (event.target.checked === true || this.checkboxVal === true) {
      this.SelectedFields.push(event.target.label);
      this.checkboxcount = this.checkboxcount + 1;
      console.log(
        "Inside if Number of Checkboxes Selected " + this.checkboxcount
      );
    }
    console.log(
      "Outside if Number of Checkboxes Selected " + this.checkboxcount
    );
    console.log("this.SelectedFields " + this.SelectedFields);
  }
  saveRecord() {
    createGlobalSettingRecord({
      SelectedObject: this.ObjectDefault,
      SelectedFields: this.SelectedFields
    })
      .then((result) => {
        console.log("REsult in saveRecord " + result);
      })
      .catch((error) => {
        console.log("error in saveRecord calling Imperatively..: " + error);
      });
  }*/
}