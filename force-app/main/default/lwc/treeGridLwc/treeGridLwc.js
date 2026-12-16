import { LightningElement, wire } from "lwc";
import GetAllAccountsWithContacts from "@salesforce/apex/AccountContactController.GetAllAccountsWithContacts";
export default class TreeGridLwc extends LightningElement {
  //https://youtu.be/SBhKpdanNvs?list=PLSWzWO4OqYAoXiLpNOYcctXdoAwcxJynH

  gridData = [];
  gridColumns = [
    { label: "Name", fieldName: "Name", type: "text" },
    { label: "Phone", fieldName: "Phone", type: "text" },
    {
      label: "Account Website",
      fieldName: "Website",
      type: "url",
      typeAttributes: { target: "_blank" }
    }
  ];
  dummyData = [
    {
      Name: "Salesforce",
      Email: "salesforce@gmail.com",
      website: "salesforcetroop.com"
    },
    {
      Name: "Troop",
      Email: "troop@gmail.com",
      website: "salesforcetroop.com"
    }
  ];

  @wire(GetAllAccountsWithContacts)
  accountsWithContactResult({ data, error }) {
    if (data) {
      console.log("DATA " + JSON.stringify(data));
      this.gridData = data;
      console.log("GRID DATA " + JSON.stringify(this.gridData));
      this.formatGridData(data);
    }
    if (error) {
      console.error("Error " + JSON.stringify(error));
    }
  }

  formatGridData(result) {
    //Always write "_children" in quotes
    this.gridData = result.map(item => {
      //below logic called object restructuring..
      const { Contacts = [], ...accounts } = item; //here contacts will be stored seperately and rest of the property will be stored as accounts from item..
      //suppose if we want to map some dummy data below the contact then
      const updatedContact = Contacts.map(cont => {
        return { ...cont, '_children' : this.dummyData }; //now under the contact we map dummy data as children with this line
      });
      // return { ...accounts, _children: Contacts }; //return all the accounts as it is and add the new property _children and map whatever is inside the Contacts to _children property..
      return { ...accounts, '_children' : updatedContact }; //and under account we map contact as children with this line
    });
    console.log("GRID DATA " + JSON.stringify(this.gridData));
  }

  
}