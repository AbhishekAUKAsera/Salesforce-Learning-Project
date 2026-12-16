import { LightningElement } from "lwc";

export default class ChildLwcBySalesforceNoob extends LightningElement {
  handleSubstract() {
    this.dispatchEvent(new CustomEvent("substract"));
  }

  handleAddition() {
    this.dispatchEvent(new CustomEvent("add"));
  }

  handleMultiply(event) {
    const valueForMultiply = event.target.value;
    console.log('valueForMultiply ' + valueForMultiply);
    this.dispatchEvent(new CustomEvent('multiply', {
        detail : valueForMultiply
    }));
  }
}