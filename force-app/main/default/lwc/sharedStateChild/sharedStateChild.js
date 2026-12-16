import { LightningElement, api } from "lwc";

export default class SharedStateChild extends LightningElement {
  @api message;

  changeMessage() {
    const event = new CustomEvent("change", {
      detail: { newMessage: "Updated by Child" }
    });
    this.dispatchEvent(event);
  }
}