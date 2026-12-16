import { LightningElement } from "lwc";

export default class MethodCaller extends LightningElement {
  //video = "https://www.w3schools.com/tags/movie.mp4";
  video = "https://www.youtube.com/watch?v=45LnJLpGkQo";

  handlePlay() {
    this.template.querySelector("c-video-player").play();
  }

  handlePause() {
    this.template.querySelector("c-video-player").pause();
  }
}