import { LightningElement } from "lwc";
import { ShowToastEvent } from "lightning/platformShowToastEvent";

import PLAYER_OBJECT from "@salesforce/schema/Player__c";
import PLAYER_NAME from "@salesforce/schema/Player__c.Name";
import PLAYER_FOOTBALL_CLUB from "@salesforce/schema/Player__c.Football_club__c";
import PLAYER_GOALS from "@salesforce/schema/Player__c.Goals__c";
import PLAYER_IMAGE from "@salesforce/schema/Player__c.Player_Image__c";
import PLAYER_EMAIL from "@salesforce/schema/Player__c.Email__c";

export default class RecordEditFormBySalesforceNoob extends LightningElement {
    playerId = 'Created Player Id Will be displayed here';
  playerObj = PLAYER_OBJECT;
  nameField = PLAYER_NAME;
  footballclubIdField = PLAYER_FOOTBALL_CLUB;
  goalField = PLAYER_GOALS;
  emailField = PLAYER_EMAIL;
  imageField = PLAYER_IMAGE;

  handleSuccess() {
    this.playerId = event.detail.Id;
    const event = new ShowToastEvent({
      title: "Successfull",
      message: "A Player record created under the Player object",
      variant: "success"
    });
    this.dispatchEvent(event);
  }
}