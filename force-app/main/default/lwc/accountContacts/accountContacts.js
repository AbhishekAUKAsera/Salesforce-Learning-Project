import { LightningElement, api, wire } from "lwc";
import { getRelatedListRecords } from "lightning/uiRelatedListApi";

export default class AccountContacts extends LightningElement {
  @api recordId; //received from PArent
  error;
  records;

  columns = [
    { label: "Name", fieldName: "Name" },
    { label: "Email", fieldName: "Email" }
  ];

 /* @wire(getRelatedListRecords, {
    parentRecordId: "$recordId",
    relatedListId: "Contacts",
    fields: ["Contact.Name", "Contact.Email"]
  })
  contacts;*/
  @wire(getRelatedListRecords, {
    parentRecordId: "$recordId",
    relatedListId: 'Contacts',
    fields: ['Contact.Name', 'Contact.Email']
  })
  listInfo({ error, data }) {
    if (data) {
      this.records = data.records.map((rec) => ({
        Id: rec.id,
        Name: rec.fields.Name?.value,
        Email: rec.fields.Email?.value
      }));
      this.error = undefined;
    } else if (error) {
      this.error = error;
      this.records = undefined;
    }
  }

}