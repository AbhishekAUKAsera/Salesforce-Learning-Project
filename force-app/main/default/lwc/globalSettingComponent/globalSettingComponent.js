import { LightningElement, api, track } from "lwc";
import getAllGlobalSetting from "@salesforce/apex/globalSettingComponentController.getAllGlobalSetting";
import saveRecord from "@salesforce/apex/globalSettingComponentController.saveRecord";

export default class GlobalSettingComponent extends LightningElement {
  @api recordId = "a1p5g000000chkKAAQ";
  globalsetting = [];
  check1= false;
  check2 = false;

  @track parameterObject = {
    checkbox1: false,
    checkbox2: false,
    recordId: this.recordId
  };

  connectedCallback() {
    this.handleSubmit();
  }

  handleChange1(event) {
    this.parameterObject = {
      ...this.parameterObject,
      checkbox1: (this.checkbox1 = event.target.checked)
    };
  }
  handleChange2(event) {
    this.parameterObject = {
      ...this.parameterObject,
      checkbox2: (this.checkbox2 = event.target.checked)
    };
    /*
    this.checkbox2 = event.target.checked;
    console.log("chk2 " + this.checkbox2);*/
  }
  handleSubmit() {
    getAllGlobalSetting({ globalId: this.recordId })
      .then((result) => {
        this.globalsetting = result;
        this.parameterObject = result[0];
        this.check1 = result[0].checkbox1;
        this.check2 = result[0].checkbox2;
        console.log("RESULT " + JSON.stringify(result));
        console.log("globalsetting " + JSON.stringify(this.globalsetting));
        console.log("this.check1 " + JSON.stringify(this.check1));
        console.log("this.check2 " + JSON.stringify(this.check2));
      })
      .catch((error) => {
        console.log("ERROR " + error);
      });
  }
  saveData() {
    saveRecord({ gw: this.parameterObject })
      .then((result) => {
        console.log("RESULT " + JSON.stringify(result));
      })
      .catch((error) => {
        console.log("ERROR " + JSON.stringify(error));
      });
  }
}