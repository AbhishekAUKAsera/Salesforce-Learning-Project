import { LightningElement, track } from "lwc";

export default class VerticalNav extends LightningElement {

  @track selectedItem = "profile";// default view

  handleSelect(event) {
    // event.detail.name it will give the name of the clicked item
    this.selectedItem = event.detail.name;
    console.log("Selected Item " + this.selectedItem);
    console.log("event.target.name " + event.target.name);
  }

  get isProfile() {
    return this.selectedItem === "profile";
  }

  get isPayroll() {
    return this.selectedItem === "payroll";
  }

  get isTickets() {
    return this.selectedItem === "tickets";
  }

  get isStatus() {
    return this.selectedItem === "status";
  }
}