import { LightningElement } from "lwc";

export default class StopWatch extends LightningElement {
  //StateManagement: When we move from 1 tab to another the counter reset to 0 so need to handle that so that even if we change the screen counter continuously move
  counter = 0;
  timer = "0";
  timerRef;
  storedTime = window.localStorage.getItem("startTimer"); //when the component loads store the time.
  actionHandler(event) {
    const { label } = event.target;
    if (label === "Start") {
      this.setTimer();
    }
    if (label === "Stop") {
      window.clearInterval(this.timerRef);
    }
    if (label === "Reset") {
      this.counter = 0;
      this.timer = "0";
      window.clearInterval(this.timerRef);
      window.localStorage.removeItem("startTimer");
    }
  }
  StartTimeHandler() {
    const startTime = new Date();
    window.localStorage.setItem("startTimer", startTime);
    return startTime;
  }
  setTimer() {
    const startTime = new Date(this.storedTime || this.StartTimeHandler());
    //In the below logic there is a demerit if we changes the screen or refresh it will reset it to 0.
    this.timerRef = window.setInterval(() => {
      //call this after every second
      //this.counter = this.counter + 1; //if we dont add every time it will show 1 second
      //this.timer = this.secondToHms(this.counter);
      const secsDiff = new Date().getTime() - startTime.getTime();
      this.timer = this.secondToHms(Math.floor(secsDiff / 1000));
    }, 1000);
  }

  secondToHms(d) {
    d = Number(d);
    const h = Math.floor(d / 3600);
    const m = Math.floor((d % 3600) / 60);
    const s = Math.floor((d % 3600) % 60);
    const hdisplay = h > 0 ? h + (h == 1 ? " hour, " : " hours, ") : "";
    const mdisplay = m > 0 ? m + (m == 1 ? " minute " : " minutes, ") : "";
    const sdisplay = s > 0 ? s + (s == 1 ? " second " : " seconds ") : "";
    return hdisplay + mdisplay + sdisplay;
  }
  connectedCallback() {
    if (this.storedTime) {
      this.setTimer();
    }
  }
}