import { LightningElement } from "lwc";

export default class StickyLwcHeader extends LightningElement {
  stickyMargin;
  contentPadding = "padding-top:10px";

  renderedCallback() {
    try {
      window.onscroll = () => {
        let stickysection = this.template.querySelector(".myStickyHeader");
        console.log("stickysection " + JSON.stringify(stickysection));
        //The offsetTop property returns the top position (in pixels) relative to the parent.
        let sticky2 = stickysection.offsetTop;
        console.log("sticky2 " + JSON.stringify(sticky2));

//it returns the number of pixels the document is currently scrolled along the vertical axis 
//(that is, up or down) with a value of 0.0, indicating that the top edge of the Document is currently 
//aligned with the top edge of the window's content area.

        if (window.pageYOffset > sticky2) {
            console.log('window.pageYOffset ' + JSON.stringify(window.pageYOffset));
            stickysection.classList.add("slds-is-fixed");
            this.stickyMargin = "margin-top:90px"; 
            this.contentPadding = "padding-top:102px";
        } else {
            stickysection.classList.remove("slds-is-fixed");
            this.stickyMargin = "";
            this.contentPadding = "padding-top:10px";
        }
      };
    } catch (error) {
      console.log("error =>", error);
    }
  }
}