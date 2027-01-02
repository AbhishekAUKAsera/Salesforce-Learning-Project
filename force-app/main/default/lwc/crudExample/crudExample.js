import { LightningElement, wire, track, api } from "lwc";
import createContactRecords from "@salesforce/apex/ContactHandler.createContactRecords";
import { ShowToastEvent } from "lightning/platformShowToastEvent";

export default class CrudExample extends LightningElement {
  @api recordId;
  @api objectApiName;

  contactRecords;
  inputForm = {};

  /*The below syntax dynamically created the JSON Object.
     Sample JSON that gets created
       inputForm = {
           "firstName" : "elon",
           "lastName"  : "grey",
           "email"     : "sampleemail.gmail.com"
       }
    */

  handleChange(event) {
    this.inputForm[event.target.name] = event.target.value;
    console.log("Preparing Input Form " + JSON.stringify(this.inputForm));
  }
  submitForm(event) {
    //Populating another JSON. We could have used inputForm directly here.
    let contactSubmitForm = {
      firstName: this.inputForm.firstName,
      lastName: this.inputForm.lastName,
      email: this.inputForm.email,
      accountId: this.recordId
    };
    //Converting the whole JSON into string and passing as a parameter
    let contactString = JSON.stringify(contactSubmitForm);
    console.log("CONTACT STRING " + JSON.stringify(contactString));//CONTACT STRING "{\"firstName\":\"Vivian\",\"lastName\":\"Dsena\",\"email\":\"viv@gmail.com\",\"accountId\":\"0015g00000xWz28AAC\"}"

    createContactRecords({ contactJSON: contactString }).then((contact) => {
      console.log("CONTACT FROM Apex " + JSON.stringify(contact));//CONTACT FROM Apex {"FirstName":"Vivian","LastName":"Dsena","Email":"viv@gmail.com","AccountId":"0015g00000xWz28AAC","Id":"003dM00002aye9hQAA"}
    }).catch((error) => {
        console.log('error : ',error);
        this.dispatchEvent(
            new ShowToastEvent({
                title: "Error",
                message: error.body.message,
                variant: "error"
            })
        );
    });
  }
}