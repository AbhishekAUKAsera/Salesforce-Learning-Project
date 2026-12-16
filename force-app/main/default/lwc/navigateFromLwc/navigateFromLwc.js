import { LightningElement } from "lwc";
import { NavigationMixin } from "lightning/navigation";

export default class NavigateFromLwc extends NavigationMixin(LightningElement) {
  navigateWithAura() {
    this[NavigationMixin.Navigate]({
      type: "standard__component",
      attributes: {
        componentName: "c__navigateToLWCAura"
      }
    });
  }
  navigateWithoutAura() {
    let cmpDef = {
      componentDef: "c:navigateToLWC"
    };

    let encodedDef = btoa(JSON.stringify(cmpDef));
    this[NavigationMixin.Navigate]({
      type: "standard__webPage",
      attributes: {
        url: "/one/one.app#" + encodedDef
      }
    });
  }
}