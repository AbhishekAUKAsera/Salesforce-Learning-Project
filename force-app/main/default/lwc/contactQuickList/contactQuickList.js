import { LightningElement, track } from "lwc";
import getRecentContacts from "@salesforce/apex/ContactController.getRecentContacts";
import { NavigationMixin } from "lightning/navigation";
export default class ContactQuickList extends NavigationMixin(
  LightningElement
) {
  @track contacts = [];
  @track loading = true;

  connectedCallback() {
    getRecentContacts()
      .then((result) => {
        this.contacts = result;
        console.log("CONTACTS " + JSON.stringify(this.contacts));
        /*
[{"Id":"003dM00001sGQQLQA4","Name":"Atul Mohan","CreatedDate":"2026-04-09T10:30:17.000Z"},{"Id":"003dM00001rnjcuQAA","Name":"Ritesh genelia","CreatedDate":"2026-04-07T11:07:02.000Z"},{"Id":"003dM00001rntacQAA","Name":"Central Lead","CreatedDate":"2026-04-07T10:26:03.000Z"},{"Id":"003dM00001rnqL0QAI","Name":"Clarette Dacre","CreatedDate":"2026-04-07T10:08:03.000Z"},{"Id":"003dM00001qJa69QAC","Name":"Person Account Contact","CreatedDate":"2026-03-31T08:22:51.000Z"},{"Id":"003dM00001oyw5SQAQ","Name":"Quantum Computing Contact","CreatedDate":"2026-03-25T07:32:03.000Z"},{"Id":"003dM00001ozrTVQAY","Name":"Indu Valniye Mega Aucjer","CreatedDate":"2026-03-25T07:25:54.000Z"},{"Id":"003dM00001owtlCQAQ","Name":"Denny Gabriel","CreatedDate":"2026-03-25T05:39:51.000Z"},{"Id":"003dM00001om1MJQAY","Name":"World War 70","CreatedDate":"2026-03-24T08:07:23.000Z"},{"Id":"003dM00001nlNndQAE","Name":"Acc Cont Gundo","CreatedDate":"2026-03-17T12:48:28.000Z"}]
            */
        this.loading = false;
      })
      .catch(() => {
        this.contacts = [];
        this.loading = false;
      });
  }

  handleClick(event) {
    const id = event.currentTarget.dataset.id;
    this.dispatchEvent(new CustomEvent("contactselect", { detail: id }));
    this[NavigationMixin.Navigate]({
        type: 'standard__recordPage',
        attributes: { recordId: id, objectApiName: 'Contact', actionName: 'view' }
      });
  }
}