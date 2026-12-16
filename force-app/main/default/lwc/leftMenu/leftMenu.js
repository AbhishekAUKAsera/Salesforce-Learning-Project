import { LightningElement, api } from 'lwc';

export default class LeftMenu extends LightningElement 
{
    @api menus = [];

    connectedCallback() {
        this.menus.push(
            {
            label: "SMS Provider Settings",
            name: "SMS_Provider_Settings",
            description: "Lorem Ipsum is simply"
            },
            {
            label: "Object Mapping",
            name: "Object_Mapping",
            description: "Lorem Ipsum is simply"
            },
            {
            label: "User Phone Number Mapping",
            name: "User_Phone_Number_Mapping",
            description: "Lorem Ipsum is simply"
            },
            {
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

        //on click firing the custom event..
        const selectedEvent = new CustomEvent("select", { detail: this.menus[index] });
        this.dispatchEvent(selectedEvent);
    }

}