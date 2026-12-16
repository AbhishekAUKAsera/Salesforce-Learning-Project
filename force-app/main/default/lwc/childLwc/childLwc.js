import { LightningElement, api } from "lwc";

export default class ChildLwc extends LightningElement {
  Name;
  City;
  @api counter = 0;

  handleName(event) {
    this.Name = event.detail.value;
    console.log("Name " + this.Name);
  }

  handleCity(event) {
    this.City = event.detail.value;
  }

  callParent(event) {
    let paramData = { Name: this.Name, City: this.City }; //JSON.parse({Name:this.Name, City:this.City});
    let ev = new CustomEvent("childmethod", { detail: paramData });
    this.dispatchEvent(ev);
  }

  @api maximizeCounter() {
    this.counter = this.counter + 100; //this.counter += 100
  }
}