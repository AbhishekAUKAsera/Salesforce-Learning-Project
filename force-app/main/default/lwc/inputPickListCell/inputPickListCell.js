import { LightningElement, track, wire, api } from 'lwc';
import getPickList from "@salesforce/apex/AccountController.getPickList";

export default class InputPickListCell extends LightningElement {
    @api options = [];
    value;
    @api record;
    @api field;
    @api fieldType;
    @api objectName;

    value;
    label;
    error;
    
    connectedCallback() {
      // Set default values to prevent undefined errors
      this.value = this.value || '';
      this.label = this.field || '';
      console.log('this.value ' + this.value);
      console.log('this.label ' + this.label);
      
      // Check that required parameters are provided
      if (this.objectName && this.isPickList) {
        this.getPicklist(this.objectName, this.field);
      }
    }
    getPicklist(obj, field) {
      getPickList({ objectName: obj, fieldName: field })
        .then((result) => {
          console.log('result in getPickList in inputPickListCell ' + result);
          if (result && result.length > 0) {
            this.options = [];
            for (let i = 0; i < result.length; i++) {
              console.log("id=" + result[i]);
              this.options = [
                ...this.options,
                { value: result[i], label: result[i] }
              ];
            }
            this.error = undefined;
          } else {
            this.options = [];
            this.error = 'No picklist values found';
          }
        })
        .catch((error) => {
          this.message = undefined;
          this.error = error.message || 'Unknown error fetching picklist values';
          console.error('Error fetching picklist values: ', error);
        });
    }
    handleChange(event) {
      this.value = event.target.value;
      console.log('this.value in inputPickListCell ' + this.value);
    }
    get isPickList() {
      if (this.fieldType) {
        return this.fieldType.toLowerCase() == "picklist";
      }
      return false;
    }

    @api
    inputValue() {
      return { value: this.value, field: this.field };
    }
}