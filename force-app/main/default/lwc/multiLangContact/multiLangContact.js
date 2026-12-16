import { LightningElement, api, wire } from "lwc";
import { getRecord } from "lightning/uiRecordApi";

//Custom Labels
import GREETING from "@salesforce/label/c.Greeting";
import WELCOME_MESSAGE from "@salesforce/label/c.Welcome_Message";
import CONTACT_BUTTON from "@salesforce/label/c.ContactButton";

const LABELS = {
  GREETING,
  WELCOME_MESSAGE,
  CONTACT_BUTTON
};

const FIELDS = ["Contact.Name"];

export default class MultiLangContact extends LightningElement {
    @api recordId;
    labels = LABELS;
    contactName = "";

    @wire(getRecord, { recordId: "$recordId", fields: FIELDS })
    wiredContact({ error, data }) {
        console.log("DATA IS " + JSON.stringify(data));
        if (data && data.fields && data.fields.Name) {
        this.contactName = data.fields.Name.value;
        } else {
        this.contactName = "";
        }
    }

    // Replace simple {0} placeholder in the label with the contact name (or a fallback)
    get WelcomeText() {
        const name = this.contactName || "Customer";
        const template = this.labels.WELCOME_MESSAGE || "{0}";
        return template.replace("{0}", name);
    }
    handleContact() {
        // we can replace this with real navigation or logic (create case, open modal, etc.)
        console.log('Contact support clicked for:',this.contactName || this.recordId);
    }
}