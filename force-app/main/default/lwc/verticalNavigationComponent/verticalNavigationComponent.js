import { LightningElement, track } from "lwc";

export default class VerticalNavigationComponent extends LightningElement {
  @track checked = false;
  @track box = "";
  @track name;
  @track label;
  @track Id;
  @track description;
  @track menus = [
    {
      Id: 1,
      label: "SMS Provider Settings",
      name: "SMS_Provider_Settings",
      description: "Lorem Ipsum is simply"
    },
    {
      Id: 2,
      label: "Object Mapping",
      name: "Object_Mapping",
      description: "Lorem Ipsum is simply"
    },
    {
      Id: 3,
      label: "User Phone Number Mapping",
      name: "User_Phone_Number_Mapping",
      description: "Lorem Ipsum is simply"
    },
    {
      Id: 4,
      label: "General Settings",
      name: "General_Settings",
      description: "Lorem Ipsum is simply"
    }
  ];

  shareDetail(event) {
    this.name = event.currentTarget.dataset.name;
    console.log("Name in vertical: " + this.name);
    this.label = event.currentTarget.dataset.label;
    console.log("label in vertical: " + this.label);
    this.Id = event.currentTarget.dataset.id;
    console.log("Id in vertical: " + this.Id);
    this.description = event.currentTarget.dataset.description;
    console.log("description in vertical: " + this.description);

    let menuDetails = {
      name: this.name,
      label: this.label,
      id: this.Id,
      description: this.description
    };

    //on click firing the custom event..
    const selectedEvent = new CustomEvent("custevent", { detail: menuDetails });
    this.dispatchEvent(selectedEvent);
    console.log("event.target.localName " + event.target.localName);

    if (event.target.checked === true) {
      this.box = "slds-nav-vertical__item slds-is-active";
    }
  }
}