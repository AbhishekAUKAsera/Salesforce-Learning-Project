import { LightningElement, api } from "lwc";

export default class TestNavigation extends LightningElement {
  @api menus = [];

    connectedCallback() {
        this.menus.push(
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
        );
        console.log("menus in testNavigation " + JSON.stringify(this.menus));
    }

    shareDetail(event) {
        let index = event.currentTarget.dataset.index;
        console.log("Index " + index);
        console.log(' this.menus[index] ' + JSON.stringify(this.menus[index]));

        let menuDetails = {
            name: this.name,
            label: this.label,
            id: this.Id,
            description: this.description
        };

        //on click firing the custom event..
        const selectedEvent = new CustomEvent("select", { detail: menuDetails });
        this.dispatchEvent(selectedEvent);
    }
}