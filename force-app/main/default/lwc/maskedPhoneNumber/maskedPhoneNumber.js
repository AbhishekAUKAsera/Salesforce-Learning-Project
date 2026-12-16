import { LightningElement, track } from "lwc";

export default class MaskedPhoneNumber extends LightningElement {
  indiaFormat = "12345 67890";
  USFormat = "(000) 123-4567";
  placeHolder = this.USFormat;
  @track formatLen = this.placeHolder.length;
  @track phoneNumberEntered = "";

  handlePhoneChange(event) {
    let getIndexOfSpecialChar = [];
    let getactualSpecialChar = [];

    for (let i = 0; i < this.placeHolder.length; i++) {
      if (
        this.placeHolder[i] == " " ||
        this.placeHolder[i] == "(" ||
        this.placeHolder[i] == ")" ||
        this.placeHolder[i] == "-"
      ) {
        getIndexOfSpecialChar.push(i);
        getactualSpecialChar.push(this.placeHolder[i]);
      }
    }
    console.log("getIndexOfSpecialChar " + getIndexOfSpecialChar);
    console.log("getactualSpecialChar " + getactualSpecialChar);
    let len = event.target.value.length;
    console.log("LEN " + JSON.stringify(len));
    let backspace = event.keyCode;
    console.log("backspace " + backspace);
    if (backspace == 8) {
      len = len - 1;
    } else {
      len = event.target.value.length;
    }
    let eventTargetValue = event.target.value;
    console.log('EVENT.TARGET.VALUE ' + event.target.value);
    for (let i = 0; i < this.placeHolder.length; i++) {
      if (len == getIndexOfSpecialChar[i]) {
        this.phoneNumberEntered = eventTargetValue + getactualSpecialChar[i];
        console.log('phoneNumberEntered at 41 ' + this.phoneNumberEntered);
        if (this.phoneNumberEntered.length == getIndexOfSpecialChar[i + 1]) {
          this.phoneNumberEntered = this.phoneNumberEntered + getactualSpecialChar[i + 1];
          console.log('phoneNumberEntered at 44 ' + this.phoneNumberEntered);
        }
      }
    }
  }
}