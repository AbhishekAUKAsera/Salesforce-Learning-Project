import { LightningElement, api, track } from "lwc";

export default class ParentLWC extends LightningElement {
  startCounter = 0;
  @api recordId;

  handleStartChange(event) {
    this.startCounter = parseInt(event.target.value); //Here it is appearing or coming as string
  }

  handleMaximizeCounter() {
    //const updateCounter = this.template.querySelector('c-child-lwc'); //Accessing the Child component
    //updateCounter.maximizeCounter();
    this.template.querySelector("c-child-lwc").maximizeCounter();
  }
}