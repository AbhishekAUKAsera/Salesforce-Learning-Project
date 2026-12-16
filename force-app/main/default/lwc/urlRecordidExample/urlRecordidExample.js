import { LightningElement } from "lwc";

export default class UrlRecordidExample extends LightningElement {
  recordId;

  connectedCallback() {
    const url = window.location.href;
    console.log('URL:' + JSON.stringify(url));
    const parts = url.split("/");
    console.log('parts from URL:' + JSON.stringify(parts));
    this.recordId = parts[6];
    console.log('Record Id from URL:', this.recordId);
  }
}