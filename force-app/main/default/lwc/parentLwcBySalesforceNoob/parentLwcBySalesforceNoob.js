import { LightningElement } from "lwc";

export default class ParentLwcBySalesforceNoob extends LightningElement {
  countValue = 0;

  handleDecrement(event) {
    this.countValue -= 1;
    //you can also use this.countValue--;
  }
  handleIncrement(event) {
    this.countValue += 1;
    //you can also use this.countValue++;
  }

  handleMultiply(event) {
    const multiplyingNumber = event.detail;
    alert("Multipying Number " + multiplyingNumber);

    this.countValue *= multiplyingNumber; //this.countValue = this.countValue * multiplyingNumber;
  }
}