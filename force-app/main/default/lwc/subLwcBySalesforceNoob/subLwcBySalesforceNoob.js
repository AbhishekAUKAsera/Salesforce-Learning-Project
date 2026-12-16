import { LightningElement, wire } from "lwc";
import { subscribe, MessageContext } from "lightning/messageService";
import COUNTING_UPDATED_CHANNEL from "@salesforce/messageChannel/Counting_Update__c";

export default class SubLwcBySalesforceNoob extends LightningElement {
  counter = 0;
  subscription = null;

  @wire(MessageContext)
  messageContext;

  connectedCallback() {
    this.subscribeToMessageChannel();
  }

  subscribeToMessageChannel() {
    this.subscription = subscribe(
      this.messageContext,
      COUNTING_UPDATED_CHANNEL,
      (message) => this.handleMessage(message)
    );
  }

  handleMessage(message) {
   /* window.alert(
      "Message from Publisher in the subscriber Component " +
        JSON.stringify(message)
    );*/
    if(message.operator == 'Addition'){
        this.counter += message.constant;
    }
    else if(message.operator == 'Substraction'){
        this.counter -= message.constant;
    }
    if(message.operator == 'Multiplication'){
        this.counter *= message.constant;
    }
  }
}