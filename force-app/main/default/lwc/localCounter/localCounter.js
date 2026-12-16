import { LightningElement } from "lwc";

export default class LocalCounter extends LightningElement {
  count = 0;

  increment() {
    this.count += 1;
  }
}