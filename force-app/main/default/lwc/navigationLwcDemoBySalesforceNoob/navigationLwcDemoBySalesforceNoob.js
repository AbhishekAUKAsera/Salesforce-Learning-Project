import { LightningElement } from "lwc";
import { NavigationMixin } from "lightning/navigation";

export default class NavigationLwcDemoBySalesforceNoob extends NavigationMixin(
  LightningElement
) {
  handleClickNavigation() {
    //TO COMMENT IN ONE GO Select the lines and PRESS (Shift + Alt + A) OR (Ctrl + /)

    //Naviagate to Tab
    /*this[NavigationMixin.Navigate]({
      type: "standard__navItemPage",
      attributes: {
        apiName: "Salesforce_Mobile_App_Notification"
      }
    });*/

    //Navigate to object Home Page
    /*this[NavigationMixin.Navigate]({
      type: "standard__objectPage",
      attributes: {
        objectApiName: "Account",
        actionName: "home"
      }
    });*/

    //Navigate to Account Recent Filter
    /*this[NavigationMixin.Navigate]({
      type: "standard__objectPage",
      attributes: {
        objectApiName: "Account",
        actionName: "list"
      },
      state: {
        filterName: "AllAccounts"
      }
    });*/

    //now we are going to Navigate to the create new Account screen
    /* this[NavigationMixin.Navigate]({
      type: "standard__objectPage",
      attributes: {
        objectApiName: "Account",
        actionName: "new"
      }
    }); */

    //VIEW CUSTOM OBJECT RECORD
    /* this[NavigationMixin.Navigate]({
      type: "standard__recordPage",
      attributes: {
        recordId: "001dM00003fFYeXQAW",
        objectApiName: "Account",
        actionName: "view"
      }
    }); */

    //OPEN THE OBJECT RECORD IN EDIT MODE
    /* this[NavigationMixin.Navigate]({
      type: "standard__recordPage",
      attributes: {
        recordId: "001dM00003fFYeXQAW",
        objectApiName: "Account",
        actionName: "edit"
      }
    }); */

    //NAVIGATE TO URL OUTSIDE SALESFORCE
    /* this[NavigationMixin.Navigate]({
      type: "standard__webPage",
      attributes: { url: "https://www.youtube.com/watch?v=YsZRZ94rAtg" }
    }); */

    //OPEN ONE OR MORE FILE RECORD
    this[NavigationMixin.Navigate]({
      type: "standard__namedPage",
      attributes: { pageName: "filePreview" },
      state: { recordIds: "069J100000BzHwrIAF, 069J1000007mB4YIAU, 069J100000Bz8srIAB", selectedRecordId : '069J100000BzHwrIAF'}
    });
  }
}