import { LightningElement, track } from "lwc";

export default class SharedStateParent extends LightningElement {
  @track parentMessage = "Hello from Parent";

  handleChildChange(event) {
    this.parentMessage = event.detail.newMessage;
  }
}