import { LightningElement, wire } from "lwc";
import { publish, MessageContext } from "lightning/messageService";
import COUNTING_UPDATED_CHANNEL from "@salesforce/messageChannel/Counting_Update__c";
export default class PubLwcBySalesforceNoob extends LightningElement {
  @wire(MessageContext)
  messageContext;

  handleIncrement() {
    const Payload = { operator: "Addition", constant: 1 };
    publish(this.messageContext, COUNTING_UPDATED_CHANNEL, Payload);
  }
  handleDecrement() {
    const Payload = { operator: "Substraction", constant: 1 };
    publish(this.messageContext, COUNTING_UPDATED_CHANNEL, Payload);
  }
  handleMultiply() {
    const Payload = { operator: "Multiplication", constant: 2 };
    publish(this.messageContext, COUNTING_UPDATED_CHANNEL, Payload);
  }
}