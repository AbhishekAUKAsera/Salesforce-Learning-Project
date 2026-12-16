import { LightningElement, api } from "lwc";
import getAccountByRating from "@salesforce/apex/RefreshController.getAccountByRating";
import { registerRefreshHandler } from "lightning/refresh";

export default class RefreshCustomView extends LightningElement {
  @api recordId;
  refreshHandlerId;
  ratingValue;
  connectedCallback() {
    //there may be chances that there are multiple refresh handler on multiple component so we will store it in refreshHandlerId
    this.refreshHandlerId = registerRefreshHandler(this, this.refreshHandler.bind(this)); //(contextElement, providerMethod)
    this.fetchRating();
  }
  refreshHandler() {
    console.log("Something has changed!!");
    //this method will return us the promise
    return new Promise((resolve) => {
      this.fetchRating();
      resolve(true);
    })
  }
  fetchRating() {
    getAccountByRating({ accountId: this.recordId })
      .then((response) => {
        console.log("RESPONSE " + JSON.stringify(response)); //[{"Id":"001J100000YEOxRIAX","Rating":"Cold"}]
        this.ratingValue = response[0].Rating;
        console.log("ratingValue " + JSON.stringify(this.ratingValue));
      })
      .catch((error) => {
        console.error(error);
      });
  }
}