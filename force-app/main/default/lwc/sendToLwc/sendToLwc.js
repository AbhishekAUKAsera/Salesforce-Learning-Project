import { LightningElement } from 'lwc';

export default class SendToLwc extends LightningElement {
    messageFromVF;
  connectedCallback() {
    var VfOrigin = "https://ksolvesindialtd9-dev-ed--c.vf.force.com/";
    window.addEventListener("message", (message) => {
      if (message.origin !== VfOrigin) {
        //Not the expected origin
        return;
      }

      //handle the message
      if (message.data.name === "SampleVFToLWCMessage") {
        this.messageFromVF = message.data.payload;
      }
    });
  }
}