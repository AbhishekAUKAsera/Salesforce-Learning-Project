import { LightningElement, track, wire } from "lwc";
import { subscribe, MessageContext } from "lightning/messageService";
import CHANNEL from "@salesforce/messageChannel/broadcasterChannel__c";

export default class Listener extends LightningElement {
  @track receivedText = "";

  @wire(MessageContext)
  msgContext;

  connectedCallback() {
    subscribe(this.msgContext, CHANNEL, (msg) => {
      this.receivedText = msg.payload;
    });
  }
}