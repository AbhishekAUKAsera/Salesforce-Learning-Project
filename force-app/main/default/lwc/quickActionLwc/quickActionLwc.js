import { LightningElement } from 'lwc';
import modal from "@salesforce/resourceUrl/custommodalcss";
import { CloseActionScreenEvent } from "lightning/actions";
import { loadStyle } from "lightning/platformResourceLoader";

export default class QuickActionLwc extends LightningElement {
    connectedCallback() {
        loadStyle(this, modal);
      }
      closeAction() {
        this.dispatchEvent(new CloseActionScreenEvent());
      }
}