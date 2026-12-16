import { LightningElement, api, track } from "lwc";
import DisplayFields from "@salesforce/apex/kapilSirController.DisplayFields";

export default class ObjectFieldTwo extends LightningElement 
{
    @api objectApiName;
    ObjectSelected;
    @track fieldNames = [{"fieldLabel":"Account ID","fieldName":"Id","isSelected":false}];
    @track SelectedFields = [];
    @track fetchFields;
    @track showFields = false;
    @track showCheckbox = false;
    @track fieldSelected;
    
    connectedCallback()
    {
        this.DisplayRespectiveFields('Account');
    }
    DisplayRespectiveFields(objName) {
      this.ObjectSelected = objName;
      console.log(" this.ObjectSelected " + this.ObjectSelected);
      DisplayFields({ selectedObject: this.ObjectSelected })
        .then((result) => {
            console.log('In Result Now ');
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