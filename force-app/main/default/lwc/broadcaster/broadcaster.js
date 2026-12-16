import { LightningElement, track, wire } from "lwc";
import { publish, MessageContext } from "lightning/messageService";
import CHANNEL from "@salesforce/messageChannel/broadcasterChannel__c";

export default class Broadcaster extends LightningElement {
  @track text = "";

  @wire(MessageContext)
  msgContext;

  updateText(evt) {
    this.text = evt.target.value;
  }

  sendMessage() {
    publish(this.msgContext, CHANNEL, { payload: this.text });
  }
}