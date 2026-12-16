import { LightningElement } from "lwc";

export default class CustomButton extends LightningElement {
  name = '';

    handleChange(event) {
        this.name = event.target.value;
    }
  handleClick() {
    alert("Button clicked!");
  }
}