import { LightningElement } from "lwc";
import LightningPrompt from "lightning/prompt";
import LightningAlert from "lightning/alert";

export default class LightningPromptDemo extends LightningElement {
  //to get the data from the promise or method that return promise using async await keyword..or then /catch approach

  //1.USING ASYNC AWAIT APPROACH
  /*async promptHandler() {
    const result = await LightningPrompt.open({
      message: "Please Enter your Age"
    });
    console.log("RESULT " + JSON.stringify(result));
  }*/

  //USING THEN APPROACH
  promptHandler() {
    LightningPrompt.open({
      message: "Please Enter Your Age",
      label: "Check your Voting Eligibility",
      theme: "success", //success, warning, error, info
      defaultValue: 30
    }).then((result) => {
      console.log("Result with Promise " + JSON.stringify(result));
      if (result && Number(result) > 18) {
        this.alertHandler("Hurray You are Eligible !!", "Success!!", "success");
        //console.log("HURRAY YOU ARE ELIGIBLE");
      } else {
        console.log("SORRY YOU ARE NOT ELIGIBLE");
        this.alertHandler("SORRY YOU ARE NOT ELIGIBLE", "Error!!", "error");
      }
    });
  }

  handlePromptClick() {
    LightningPrompt.open({
      message: "this is the Prompt message",
      label: "Please Respond",
      defaultValue: "Initial Input Value"
    }).then((value) => {
      if (value) {
        this.handleSuccessAlertClick(value);
      } else {
        this.handleErrorAlertClick();
      }
    });
  }

  async handleSuccessAlertClick(value) {
    await LightningAlert.open({
      message: "You entered " + value,
      theme: "success",
      label: "Success!"
    });
  }
  async handleErrorAlertClick() {
    await LightningAlert.open({
      message: "You entered nothing!",
      theme: "error",
      label: "Error!"
    });
  }

  alertHandler(message, label, theme) {
    LightningAlert.open({
      message: message,
      label: label,
      theme: theme
    });
  }
}