import { LightningElement } from "lwc";
import { loadStyle } from "lightning/platformResourceLoader";
import Input from "@salesforce/resourceUrl/Input";
export default class InputIcon extends LightningElement {
  showPassword = false;

  get passwordIcon() {
    return this.showPassword ? "utility:hide" : "utility:preview";
  }

  get passwordType() {
    return this.showPassword ? "text" : "password";
  }

  connectedCallback() {
    loadStyle(this, Input)
      .then(() => {
        console.log("Styles Loaded Successfully");
      })
      .catch((error) => {
        console.error(error);
      });
  }

  passwordHandler() {this.showPassword = !this.showPassword;}
}